# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-30 17:57 MST on **imac.local**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4767/4936**
Output reuse at or above 2.0× NumPy: **825/1372**
Median nvarray vs NumPy: **2.94× faster** · Average nvarray vs NumPy: **4.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,679.2 | 65,088.6 | 2.75× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,225.0 | 31,933.4 | 2.24× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,191.8 | 31,758.2 | 2.24× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,407.8 | 34,028.4 | 2.21× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,166.6 | 35,075.0 | 2.04× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,158.4 | 34,983.2 | 2.04× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 273.3 | 493.2 | 1.80× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,741.6 | 31,691.8 | 1.79× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,741.6 | 31,666.6 | 1.78× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 10,933.4 | 19,508.4 | 1.78× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 10,933.4 | 19,450.0 | 1.78× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 287.5 | 504.2 | 1.75× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,125.0 | 19,416.6 | 1.75× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,150.0 | 19,350.0 | 1.74× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,500.0 | 34,800.0 | 1.70× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,525.0 | 34,825.0 | 1.70× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,400.0 | 20,075.0 | 1.62× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,416.8 | 20,008.2 | 1.61× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,525.0 | 19,950.0 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,533.2 | 19,950.0 | 1.59× slower |
| interp **NumPy wins** | 1,024 elements | 4,953.8 | 7,654.4 | 1.55× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,058.2 | 22,491.6 | 1.49× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,100.0 | 22,475.0 | 1.49× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,622.0 | 2,408.3 | 1.48× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,512.6 | 8,002.9 | 1.45× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,983.4 | 25,583.4 | 1.42× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,991.8 | 25,450.0 | 1.41× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,291.6 | 22,291.6 | 1.37× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,283.4 | 22,266.8 | 1.37× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,525.0 | 19,466.6 | 1.34× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,516.6 | 19,416.8 | 1.34× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,650.0 | 19,241.6 | 1.31× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,675.0 | 19,183.2 | 1.31× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,471.4 | 3,206.6 | 1.30× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,800.0 | 22,791.8 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,791.8 | 22,741.8 | 1.28× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,397.9 | 3,047.9 | 1.27× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,291.8 | 22,991.6 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,300.0 | 22,958.4 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,975.0 | 19,841.6 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,958.4 | 19,800.0 | 1.24× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,675.0 | 24,408.4 | 1.24× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,691.6 | 24,366.6 | 1.24× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,091.6 | 19,733.4 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,091.6 | 19,725.0 | 1.23× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 10,891.8 | 13,183.2 | 1.21× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 10,908.2 | 13,183.4 | 1.21× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,635.4 | 3,177.0 | 1.21× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,983.4 | 25,266.8 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,975.0 | 25,208.4 | 1.20× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,008.4 | 13,158.4 | 1.20× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,016.8 | 13,166.6 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,541.6 | 22,116.8 | 1.19× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,591.6 | 22,125.0 | 1.19× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 48,972.4 | 57,972.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,097.3 | 58,014.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,055.6 | 57,930.4 | 1.18× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,222.3 | 57,972.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,125.0 | 57,264.0 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,319.4 | 57,444.4 | 1.16× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,194.3 | 57,194.3 | 1.16× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,194.7 | 57,083.3 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,805.7 | 19,416.7 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,833.3 | 19,430.6 | 1.15× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,333.9 | 6,083.2 | 1.14× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,657.1 | 14,399.4 | 1.14× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,847.4 | 18,875.0 | 1.12× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,816.6 | 22,166.8 | 1.12× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,816.6 | 22,108.4 | 1.12× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,944.3 | 18,875.0 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,847.3 | 18,764.0 | 1.11× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 394.0 | 438.5 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,069.7 | 19,000.0 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 393.3 | 437.7 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 393.1 | 437.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 16,986.0 | 18,888.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 48,846.9 | 54,222.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 16,916.7 | 18,777.7 | 1.11× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 394.2 | 437.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 48,972.4 | 54,305.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,000.1 | 18,777.7 | 1.10× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,083.3 | 18,819.3 | 1.10× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 5,994.7 | 6,567.6 | 1.10× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,000.0 | 6,567.6 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,013.9 | 18,611.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,097.1 | 18,666.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,111.0 | 18,652.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,222.3 | 18,750.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,027.7 | 18,527.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,055.7 | 18,541.7 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,125.0 | 18,527.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,208.4 | 18,583.3 | 1.08× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,555.3 | 43,555.6 | 1.07× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,555.6 | 43,555.6 | 1.07× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 395.0 | 423.5 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,389.0 | 43,277.6 | 1.07× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,402.6 | 43,277.7 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,350.0 | 13,225.0 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,350.0 | 13,216.8 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,444.7 | 43,278.0 | 1.07× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,736.4 | 43,569.3 | 1.07× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,541.7 | 43,277.7 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 44,069.3 | 46,986.0 | 1.07× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,408.4 | 13,216.6 | 1.07× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,450.0 | 13,250.0 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,391.6 | 13,183.4 | 1.06× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,666.7 | 43,264.0 | 1.06× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,441.6 | 13,233.2 | 1.06× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 46.9 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 16,889.0 | 17,916.7 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 16,902.7 | 17,930.4 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 394.8 | 418.5 | 1.06× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 52,725.0 | 55,883.4 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.0 | 418.5 | 1.06× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 52,775.0 | 55,900.0 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.2 | 418.1 | 1.06× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,316.6 | 22,525.0 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,300.0 | 22,483.2 | 1.06× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.1 | 46.6 | 1.06× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,516.6 | 13,183.4 | 1.05× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,525.0 | 13,191.8 | 1.05× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,058.4 | 24,283.4 | 1.05× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 395.2 | 414.6 | 1.05× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 396.5 | 415.4 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 395.4 | 414.2 | 1.05× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 395.2 | 413.8 | 1.05× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,666.6 | 22,675.0 | 1.05× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,716.6 | 22,700.0 | 1.05× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,166.6 | 24,208.2 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.2 | 412.9 | 1.04× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 395.8 | 413.5 | 1.04× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 479.2 | 500.0 | 1.04× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,819.3 | 109,347.4 | 1.04× slower |
| determinant **NumPy wins** | 32 × 32 | 4,748.6 | 4,951.2 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.6 | 411.0 | 1.04× slower |
| linalg.det **NumPy wins** | 32 × 32 | 4,753.6 | 4,949.0 | 1.04× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 468.7 | 487.9 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.1 | 60.4 | 1.04× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,805.4 | 108,750.0 | 1.04× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,106.0 | 112,016.7 | 1.04× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,227.7 | 112,043.8 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 397.7 | 410.4 | 1.03× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,130.1 | 6,323.0 | 1.03× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,375.0 | 109,014.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 58.6 | 60.1 | 1.02× slower |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,177.1 | 6,323.0 | 1.02× slower |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,213.6 | 6,328.1 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 77,683.3 | 79,100.0 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 107,097.0 | 109,027.7 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 106,639.0 | 108,514.0 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 106,750.1 | 108,597.3 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 40,180.4 | 40,652.7 | 1.01× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 77,615.0 | 78,510.0 | 1.01× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 3,707.9 | 3,750.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.0 | 1.01× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,870.8 | 14,017.7 | 1.01× slower |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,307.3 | 6,369.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 58.9 | 1.01× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,616.6 | 18,775.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 78,967.5 | 79,625.8 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,625.0 | 18,766.6 | 1.01× slower |
| ravel multi index **NumPy wins** | 3 elements | 621.3 | 625.7 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,671.3 | 7,718.1 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,152.7 | 40,333.3 | 1.00× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,013.7 | 14,055.8 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,029.7 | 7,035.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.0 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,916.0 | 12,917.0 | 1.00× slower |
| in-place power | 1,024 elements | 666.8 | 666.8 | same speed |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,032.5 | 1,032.5 | 1.00× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 76,354.2 | 76,350.0 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 131,077.1 | 131,014.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | 1.00× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 76,528.3 | 76,485.0 | 1.00× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 76,546.7 | 76,428.3 | 1.00× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 76,595.8 | 76,435.8 | 1.00× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 76,585.8 | 76,328.3 | 1.00× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,253.3 | 1,248.3 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 32,350.0 | 32,216.6 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,011.9 | 6,976.1 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 32,375.0 | 32,208.4 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 32,383.4 | 32,208.4 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 32,375.0 | 32,200.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,089.3 | 7,047.6 | 1.01× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 76,873.3 | 76,386.7 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 50,825.0 | 50,483.4 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,583.1 | 11,500.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 77,017.5 | 76,428.3 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,291.6 | 48,900.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,250.0 | 50,841.8 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 77,075.8 | 76,460.8 | 1.01× faster |
| pow | 1,024 elements | 7,669.5 | 7,607.6 | 1.01× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 76,541.7 | 75,920.0 | 1.01× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 330.2 | 327.3 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,595.6 | 27,340.0 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,500.0 | 49,025.0 | 1.01× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 76,900.8 | 76,146.7 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,184.6 | 7,113.1 | 1.01× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,496.8 | 9,400.2 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,934.6 | 6,863.0 | 1.01× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 76,792.5 | 75,975.8 | 1.01× faster |
| Contour: read-only buffer | 100 × 2, float64 | 330.2 | 326.7 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,878.3 | 76,021.7 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,408.4 | 48,850.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,625.1 | 21,375.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,125.0 | 7,041.6 | 1.01× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,042.5 | 1,030.0 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,133.4 | 50,508.4 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,027.5 | 76,070.0 | 1.01× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,778.3 | 8,668.3 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,108.4 | 50,466.6 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,042.0 | 12,875.1 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,208.4 | 48,575.0 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 8,785.0 | 8,670.8 | 1.01× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 928.9 | 916.5 | 1.01× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,109.4 | 6,026.0 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,842.5 | 8,721.7 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,700.0 | 49,016.6 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,000.1 | 11,833.5 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,830.8 | 8,706.7 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,857.5 | 8,731.7 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,742.9 | 27,341.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,275.0 | 50,525.0 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,233.4 | 50,483.4 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,555.9 | 10,401.3 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,690.7 | 6,592.3 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,775.8 | 8,644.2 | 1.02× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 80,625.8 | 79,411.7 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,071.4 | 6,964.3 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,565.6 | 10,402.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,475.0 | 48,691.6 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,141.6 | 14,900.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,666.8 | 50,841.6 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,772.5 | 8,630.8 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 6,970.2 | 6,857.2 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,855.8 | 8,710.0 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,158.2 | 14,908.2 | 1.02× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,383.1 | 9,228.1 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 49,533.4 | 48,700.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,591.9 | 10,412.6 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,391.8 | 50,508.4 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,878.3 | 8,724.2 | 1.02× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,640.4 | 8,485.1 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,533.2 | 26,050.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,266.8 | 28,733.4 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,075.0 | 14,800.0 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,840.8 | 8,679.2 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,842.5 | 8,680.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,408.4 | 48,500.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 439.6 | 431.5 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,525.0 | 26,033.4 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,858.3 | 8,691.7 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,775.0 | 20,383.4 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,766.8 | 20,375.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,809.2 | 9,620.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,091.8 | 14,800.0 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,869.2 | 8,697.5 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,133.2 | 14,833.2 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,854.2 | 8,675.8 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,862.5 | 8,681.7 | 1.02× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 78,023.3 | 76,430.8 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,241.6 | 31,575.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,591.6 | 26,041.6 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,508.2 | 25,958.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,022.0 | 11,771.4 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,119.0 | 6,970.3 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,133.2 | 14,816.6 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,833.0 | 21,374.9 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,500.0 | 25,941.6 | 1.02× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,161.5 | 6,031.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,258.4 | 31,575.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 440.6 | 431.3 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,504.6 | 8,323.5 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 26,508.4 | 25,941.6 | 1.02× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,517.6 | 5,399.4 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,843.3 | 8,653.3 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,524.0 | 8,340.7 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,519.4 | 8,335.5 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,275.0 | 31,575.0 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,532.8 | 8,345.6 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,821.7 | 9,605.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,258.4 | 31,541.6 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,520.5 | 8,330.4 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,516.1 | 8,324.9 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,508.7 | 8,317.4 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,852.5 | 9,630.0 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,526.4 | 8,333.5 | 1.02× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,391.8 | 28,725.0 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,882.5 | 8,680.0 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,515.7 | 8,321.4 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,529.5 | 8,333.2 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,535.2 | 8,338.6 | 1.02× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,842.5 | 8,638.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 9,895.5 | 9,667.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,616.6 | 26,000.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,196.4 | 7,029.7 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,583.4 | 25,966.6 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,540.3 | 8,341.9 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,554.9 | 8,354.1 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 78,226.7 | 76,375.8 | 1.02× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,055.0 | 1,030.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,597.4 | 6,437.0 | 1.02× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,400.0 | 28,683.2 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,625.0 | 25,975.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,591.6 | 25,941.6 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,555.7 | 8,346.1 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,483.4 | 28,758.2 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,475.0 | 28,741.6 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,258.2 | 14,875.0 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,719.0 | 8,499.5 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,616.6 | 25,941.6 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,600.0 | 25,925.0 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 20,925.0 | 20,391.6 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 20,925.0 | 20,383.4 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,658.4 | 25,966.6 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 441.3 | 429.8 | 1.03× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,066.6 | 17,591.8 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,183.4 | 14,783.4 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,869.2 | 9,607.5 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,283.4 | 14,875.0 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,058.4 | 17,575.0 | 1.03× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,225.0 | 14,816.6 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 26,616.6 | 25,900.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,686.1 | 8,451.8 | 1.03× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,961.2 | 5,799.5 | 1.03× faster |
| arcsinh | 1,024 elements | 7,126.1 | 6,930.3 | 1.03× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,906.5 | 5,743.0 | 1.03× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,229.3 | 8,973.9 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 26,691.6 | 25,950.0 | 1.03× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,233.4 | 14,808.4 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,200.0 | 14,775.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,947.8 | 9,669.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,291.0 | 12,916.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,649.6 | 7,432.5 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,558.4 | 28,716.6 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,167.0 | 12,791.9 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,875.8 | 9,593.3 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,178.1 | 6,000.4 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,983.2 | 20,375.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,575.0 | 28,708.2 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,120.3 | 18,553.8 | 1.03× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,810.1 | 5,637.5 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,983.4 | 20,358.4 | 1.03× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,414.8 | 6,222.1 | 1.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,203.1 | 6,015.6 | 1.03× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,880.0 | 9,580.8 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 442.7 | 429.2 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,125.0 | 17,558.4 | 1.03× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,276.1 | 6,078.1 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,833.0 | 11,458.5 | 1.03× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,817.9 | 5,630.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,916.9 | 8,625.0 | 1.03× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,824.4 | 5,633.6 | 1.03× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,822.8 | 5,630.6 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,942.5 | 9,612.5 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,075.0 | 20,375.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,458.1 | 12,042.0 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,819.0 | 5,624.4 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 78,074.2 | 75,460.8 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,150.0 | 17,541.6 | 1.03× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,265.6 | 8,953.1 | 1.03× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 44,916.7 | 43,388.7 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,075.0 | 20,350.0 | 1.04× faster |
| Array method: reshape | 1,024 elements | 141.1 | 136.2 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,775.0 | 28,741.6 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,819.8 | 5,617.5 | 1.04× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 45,000.0 | 43,416.6 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,983.3 | 9,629.2 | 1.04× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,346.8 | 1,299.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 16,416.7 | 15,833.3 | 1.04× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 50,707.9 | 48,899.4 | 1.04× faster |
| arcsin | 1,024 elements | 4,441.1 | 4,281.2 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,292.0 | 9,916.0 | 1.04× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 10,001.7 | 9,634.2 | 1.04× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,218.8 | 8,875.0 | 1.04× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 81,591.7 | 78,529.2 | 1.04× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,417.0 | 4,250.1 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,641.3 | 9,276.7 | 1.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,265.6 | 8,911.4 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,412.7 | 5,203.0 | 1.04× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,244.7 | 8,885.4 | 1.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,244.9 | 8,885.4 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,599.2 | 9,213.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,125.0 | 9,709.0 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,255.3 | 8,875.0 | 1.04× faster |
| arccos | 1,024 elements | 4,144.2 | 3,972.9 | 1.04× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,878.9 | 5,635.3 | 1.04× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,286.5 | 8,901.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,415.9 | 9,020.6 | 1.04× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,880.5 | 5,628.9 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,959.1 | 1.05× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 45,861.4 | 43,819.3 | 1.05× faster |
| log1p | 1,024 elements | 4,510.8 | 4,306.9 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,166.1 | 8,750.0 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 45,958.3 | 43,861.0 | 1.05× faster |
| arctan2 | 1,024 elements | 7,021.6 | 6,692.6 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,687.4 | 9,229.5 | 1.05× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 45,944.3 | 43,750.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 209.5 | 199.3 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,810.6 | 7,431.5 | 1.05× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 46,152.6 | 43,833.3 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,458.5 | 7,082.9 | 1.05× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 46,139.0 | 43,764.0 | 1.05× faster |
| Contour: read-only buffer | 36 × 2, float64 | 327.7 | 310.8 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,861.0 | 44,416.6 | 1.06× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 46,027.7 | 43,625.0 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 45,916.7 | 43,513.7 | 1.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,763.6 | 43,347.0 | 1.06× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,771.4 | 5,466.5 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,819.7 | 43,375.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 80.7 | 76.3 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 45,903.0 | 43,389.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,250.0 | 7,791.4 | 1.06× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 785.4 | 741.6 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,040.9 | 7,583.1 | 1.06× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 17,124.9 | 16,138.7 | 1.06× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 6,962.1 | 6,556.8 | 1.06× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 84,085.0 | 79,175.0 | 1.06× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 84,384.2 | 79,400.8 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,167.0 | 8,625.1 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,538.6 | 2,387.9 | 1.06× faster |
| squared length | 16,384 values, stepped bool | 5,610.5 | 5,276.2 | 1.06× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 84,217.5 | 79,195.0 | 1.06× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,621.0 | 6,222.9 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,274.2 | 8,710.0 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,766.6 | 17,616.8 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,750.0 | 17,600.0 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 440.8 | 413.8 | 1.07× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 6,996.2 | 6,560.6 | 1.07× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,003.7 | 6,564.5 | 1.07× faster |
| Contour: read-only buffer | 12 × 2, float64 | 330.8 | 310.0 | 1.07× faster |
| fmin | 1,024 elements | 517.7 | 484.9 | 1.07× faster |
| fmin.different | 1,024 elements | 497.4 | 465.4 | 1.07× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,125.1 | 4,792.1 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,858.4 | 17,591.6 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,208.0 | 8,584.0 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,858.4 | 17,566.6 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,564.1 | 2,383.1 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.3 | 411.0 | 1.08× faster |
| arctan | 1,024 elements | 3,909.2 | 3,632.1 | 1.08× faster |
| sinh | 1,024 elements | 3,430.7 | 3,185.7 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,350.8 | 8,678.3 | 1.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,771.9 | 2,571.4 | 1.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,773.8 | 2,571.4 | 1.08× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,332.5 | 8,650.0 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 442.7 | 410.0 | 1.08× faster |
| tan | 1,024 elements | 3,567.9 | 3,303.5 | 1.08× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,465.5 | 4,134.2 | 1.08× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 50,556.9 | 46,778.1 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,138.5 | 4,753.5 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,392.5 | 9,611.7 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 440.6 | 407.5 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,397.5 | 9,615.8 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,209.1 | 6,667.0 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 409.8 | 1.08× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 81,304.2 | 75,107.5 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,405.8 | 9,606.7 | 1.08× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,418.3 | 9,617.5 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,424.2 | 9,615.8 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,430.8 | 9,613.3 | 1.09× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 78,479.2 | 72,287.5 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.7 | 407.7 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 441.0 | 405.6 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.1 | 407.5 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,690.8 | 4,307.4 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.8 | 408.1 | 1.09× faster |
| searchsorted | 1,024 elements | 7,970.0 | 7,312.4 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,650.1 | 4,266.0 | 1.09× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,908.3 | 3,585.4 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 441.9 | 405.2 | 1.09× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,145.9 | 8,380.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,416.5 | 8,625.0 | 1.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,417.0 | 4,958.9 | 1.09× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,675.6 | 2,448.5 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,515.0 | 9,618.3 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 28,425.0 | 25,991.6 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 443.8 | 405.6 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,537.5 | 9,628.3 | 1.09× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,977.3 | 6,375.0 | 1.09× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 6,973.5 | 6,371.2 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 405.4 | 1.10× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,515.0 | 8,674.2 | 1.10× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,651.4 | 4,236.0 | 1.10× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 10,521.7 | 9,581.7 | 1.10× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,950.8 | 6,325.7 | 1.10× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 10,550.0 | 9,600.8 | 1.10× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,549.2 | 9,599.2 | 1.10× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,537.5 | 9,586.7 | 1.10× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 6,962.1 | 6,333.4 | 1.10× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,547.5 | 9,592.5 | 1.10× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,965.9 | 6,333.3 | 1.10× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,208.4 | 8,369.8 | 1.10× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,973.6 | 6,333.4 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,565.0 | 9,595.0 | 1.10× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,608.3 | 9,634.2 | 1.10× faster |
| log10 | 1,024 elements | 3,510.5 | 3,185.6 | 1.10× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,556.7 | 9,572.5 | 1.10× faster |
| Array method: tolist | 3 elements | 108.4 | 98.1 | 1.10× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,130.3 | 48,910.5 | 1.11× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,622.5 | 9,595.0 | 1.11× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 10,625.8 | 9,591.7 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,766.3 | 10,615.0 | 1.11× faster |
| log2 | 1,024 elements | 3,241.2 | 2,921.6 | 1.11× faster |
| log | 1,024 elements | 3,187.6 | 2,866.1 | 1.11× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 708.2 | 636.8 | 1.11× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,680.0 | 8,680.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 15,764.0 | 14,125.1 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,984.5 | 8,042.3 | 1.12× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,760.8 | 8,727.5 | 1.12× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,735.8 | 8,695.8 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,709.4 | 3,309.0 | 1.12× faster |
| exp | 1,024 elements | 2,699.6 | 2,405.4 | 1.12× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,472.0 | 15,555.6 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,948.4 | 58,714.8 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,938.2 | 7,952.5 | 1.12× faster |
| Contour: minimum identical | 16,384 elements | 3,357.7 | 2,982.7 | 1.13× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 9,417.1 | 1.13× faster |
| Arguments: interp boundaries | 512 elements | 1,816.7 | 1,612.5 | 1.13× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 3,903.0 | 3,458.3 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,500.0 | 12,841.6 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,508.4 | 12,841.8 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,293.3 | 46,279.9 | 1.13× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 416.0 | 367.7 | 1.13× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 15,168.1 | 13,396.7 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 305,345.3 | 269,250.3 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,557.4 | 267,860.3 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 91.6 | 1.14× faster |
| Contour: minimum identical | 10,000 elements | 1,975.0 | 1,733.4 | 1.14× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,235.2 | 13,370.4 | 1.14× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,616.6 | 12,825.0 | 1.14× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,616.6 | 12,825.0 | 1.14× faster |
| Array method: totuples | 1,024 × 3 float64 | 58,245.8 | 51,099.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,637.5 | 52,312.8 | 1.14× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 153,856.1 | 134,789.1 | 1.14× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 153,832.8 | 134,573.9 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 416.0 | 363.8 | 1.14× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,780.8 | 2,431.2 | 1.14× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,214.0 | 134,806.3 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 200.9 | 175.5 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 416.7 | 363.8 | 1.15× faster |
| sin | 1,024 elements | 2,766.0 | 2,413.3 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 308,120.9 | 268,822.8 | 1.15× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,297.8 | 134,593.0 | 1.15× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,917.5 | 8,641.7 | 1.15× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 417.3 | 363.5 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 308,608.1 | 267,721.0 | 1.15× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,778.0 | 43,180.6 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,374.9 | 6,395.5 | 1.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,861.0 | 43,166.6 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,744.1 | 2,375.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.2 | 541.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,740.1 | 2,371.0 | 1.16× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,708.5 | 3,208.9 | 1.16× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,090.0 | 8,728.3 | 1.16× faster |
| expm1 | 1,024 elements | 3,271.9 | 2,827.2 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.9 | 791.9 | 1.16× faster |
| cos | 1,024 elements | 2,849.8 | 2,455.9 | 1.16× faster |
| Array method: transpose | 1,024 elements | 151.7 | 130.6 | 1.16× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,273.3 | 1,095.0 | 1.16× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 52,250.0 | 44,888.7 | 1.16× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,350.0 | 14,891.6 | 1.17× faster |
| sin out **Below 2.0×** | 512 elements | 1,733.3 | 1,487.5 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 52,291.7 | 44,874.9 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 659,858.4 | 566,241.8 | 1.17× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,358.4 | 14,891.8 | 1.17× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 84,324.2 | 72,295.0 | 1.17× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 18,791.6 | 16,097.4 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,708.6 | 38,180.1 | 1.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 150,058.3 | 128,029.2 | 1.17× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,458.2 | 14,883.4 | 1.17× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,408.2 | 14,825.0 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,400.0 | 14,816.6 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,275.0 | 1,085.0 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 6,905.3 | 5,875.0 | 1.18× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,466.8 | 14,858.2 | 1.18× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,875.0 | 5,844.7 | 1.18× faster |
| Arguments: tobytes order | 512 × 3, float64 | 873.0 | 741.7 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,226.3 | 1,041.9 | 1.18× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 761,358.2 | 646,008.2 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 52,402.6 | 44,444.3 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,277.5 | 1,083.3 | 1.18× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,753.8 | 6,571.9 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 98.1 | 83.1 | 1.18× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,343.8 | 8,755.2 | 1.18× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,525.0 | 14,833.2 | 1.18× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,753.4 | 3,176.7 | 1.18× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 663,266.6 | 560,200.0 | 1.18× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,068.0 | 900.7 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,541.6 | 14,791.6 | 1.19× faster |
| hypot | 1,024 elements | 2,278.3 | 1,918.4 | 1.19× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 667,533.4 | 561,908.2 | 1.19× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 773,358.2 | 650,850.0 | 1.19× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,078.8 | 907.4 | 1.19× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,302.1 | 8,661.5 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,584.0 | 6,374.9 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,056.6 | 887.6 | 1.19× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,084.4 | 910.8 | 1.19× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,981.3 | 12,575.9 | 1.19× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 769,766.6 | 645,866.8 | 1.19× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 3,324.6 | 2,787.3 | 1.19× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 665,258.2 | 557,691.6 | 1.19× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,395.9 | 8,713.6 | 1.19× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,658.4 | 14,800.0 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,658.4 | 14,800.0 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 2,202.7 | 1,845.5 | 1.19× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,072.5 | 897.5 | 1.19× faster |
| Contour: isfinite all | 16,384 elements | 2,819.4 | 2,357.7 | 1.20× faster |
| operator.divmod | 1,024 elements | 2,204.7 | 1,842.8 | 1.20× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,427.0 | 8,713.5 | 1.20× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,328.1 | 8,630.1 | 1.20× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,442.6 | 8,708.2 | 1.20× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,799.3 | 6,503.8 | 1.20× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,406.2 | 8,677.0 | 1.20× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,780.3 | 6,477.3 | 1.20× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 768,566.8 | 639,483.4 | 1.20× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 154,774.2 | 128,567.4 | 1.20× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,808.4 | 14,791.6 | 1.20× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 154,686.8 | 128,474.7 | 1.20× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,093.5 | 908.2 | 1.20× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 17,791.6 | 14,775.0 | 1.20× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,810.6 | 6,481.1 | 1.21× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,803.0 | 6,473.5 | 1.21× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,489.5 | 8,698.0 | 1.21× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,829.5 | 6,488.6 | 1.21× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,152.1 | 127,691.5 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,712.4 | 3,073.2 | 1.21× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,196.3 | 127,628.8 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 99.6 | 82.3 | 1.21× faster |
| Array method: transpose | 3 elements | 155.7 | 128.4 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,496.3 | 2,058.6 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,584.5 | 7,896.3 | 1.21× faster |
| Array method: reshape | 3 elements | 140.7 | 115.9 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,870.6 | 7,304.9 | 1.21× faster |
| Arguments: tobytes order | 8 × 3, float64 | 239.4 | 196.4 | 1.22× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,345.2 | 12,537.5 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 459.1 | 374.9 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,753.1 | 1,429.8 | 1.23× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,983.4 | 13,008.4 | 1.23× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 153,757.5 | 124,903.7 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,955.0 | 4,025.0 | 1.23× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,875.0 | 3,957.9 | 1.23× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,900.0 | 12,908.4 | 1.23× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,900.0 | 12,900.0 | 1.23× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 153,744.2 | 124,636.2 | 1.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,267.1 | 124,952.3 | 1.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 154,068.8 | 124,651.3 | 1.24× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,189.7 | 124,747.5 | 1.24× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,571.4 | 124,955.0 | 1.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 154,072.0 | 124,508.9 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,965.6 | 4,009.6 | 1.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 154,589.9 | 124,743.1 | 1.24× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,607.0 | 12,585.2 | 1.24× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,200.6 | 24,341.5 | 1.24× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,033.2 | 12,908.4 | 1.24× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,991.8 | 12,875.0 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,006.3 | 4,028.6 | 1.24× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 18,458.3 | 14,847.0 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,458.5 | 3,582.7 | 1.24× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 358.3 | 287.5 | 1.25× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,999.3 | 4,011.2 | 1.25× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,738.6 | 6,208.3 | 1.25× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,209.1 | 3,375.1 | 1.25× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,521.0 | 4,422.2 | 1.25× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,075.0 | 12,875.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,685.5 | 6,151.6 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,765.2 | 6,208.4 | 1.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,757.6 | 6,200.7 | 1.25× faster |
| integer mod | 1,024 elements, int64 | 1,808.2 | 1,443.6 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,582.5 | 1,263.4 | 1.25× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,108.2 | 12,850.0 | 1.25× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 526,341.6 | 419,683.4 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,430.6 | 63,333.3 | 1.25× faster |
| integer remainder | 1,024 elements, int64 | 1,810.3 | 1,443.2 | 1.25× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,486.0 | 63,305.6 | 1.26× faster |
| operator.floordiv | 1,024 elements | 1,574.8 | 1,254.2 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,528.0 | 63,333.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,611.3 | 63,388.7 | 1.26× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,861.1 | 2,277.8 | 1.26× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 190.0 | 151.3 | 1.26× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,158.4 | 12,858.4 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,815.5 | 2,240.1 | 1.26× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 526,950.0 | 419,258.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 79,486.0 | 63,097.3 | 1.26× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,867.1 | 2,275.8 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 79,514.0 | 63,097.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 79,625.0 | 63,139.0 | 1.26× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,817.8 | 1,440.7 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,837.3 | 2,248.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,169.6 | 4,887.9 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 79,861.0 | 63,264.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,604.0 | 5,221.5 | 1.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,930.5 | 2,315.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,027.7 | 21,347.3 | 1.27× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,818.2 | 3,015.2 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 459.1 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,083.3 | 7,939.8 | 1.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,936.5 | 2,311.5 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,085.2 | 7,933.5 | 1.27× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,837.1 | 6,162.9 | 1.27× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,822.0 | 3,003.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,014.0 | 21,208.4 | 1.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 527,066.6 | 413,791.8 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,125.0 | 62,097.3 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 79,139.0 | 62,083.3 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,125.0 | 21,277.6 | 1.27× faster |
| fmax | 1,024 elements | 517.5 | 405.9 | 1.27× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,024.3 | 3,156.3 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.9 | 458.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,166.7 | 21,291.7 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,277.6 | 62,111.3 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,111.0 | 21,236.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,277.7 | 62,097.0 | 1.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,956.4 | 2,315.5 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,083.3 | 21,208.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 79,236.3 | 62,041.6 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 79,430.6 | 62,097.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,416.7 | 62,083.4 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,472.4 | 62,125.0 | 1.28× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,817.6 | 9,234.4 | 1.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,024.3 | 3,144.1 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,277.7 | 21,305.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,222.3 | 21,250.0 | 1.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,966.2 | 2,315.5 | 1.28× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,027.8 | 3,140.6 | 1.28× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,043.4 | 3,152.8 | 1.28× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 462.1 | 360.2 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,833.4 | 9,224.0 | 1.28× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 527,975.0 | 411,466.6 | 1.28× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,007.0 | 3,119.8 | 1.28× faster |
| squared length | 16,384 values, packed bool | 758.5 | 590.3 | 1.28× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,015.6 | 3,125.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,884.9 | 2,244.1 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,022.6 | 3,128.5 | 1.29× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,017.4 | 3,123.3 | 1.29× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 463.3 | 359.8 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,013.9 | 20,972.3 | 1.29× faster |
| count nonzero | 16,384 values, packed bool | 755.3 | 586.3 | 1.29× faster |
| Contour: minimum identical | 4,096 elements | 973.1 | 755.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,027.7 | 20,972.4 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,902.8 | 2,252.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,055.7 | 20,986.0 | 1.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,041.7 | 2,359.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,069.4 | 20,986.3 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.4 | 131.1 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,125.0 | 20,986.0 | 1.29× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,711.0 | 40,776.5 | 1.29× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 465.4 | 360.0 | 1.29× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 465.6 | 360.0 | 1.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,039.7 | 2,349.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,138.7 | 20,972.4 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,263.6 | 21,013.7 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,264.0 | 21,013.7 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 129.9 | 100.1 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,912.7 | 2,244.0 | 1.30× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,974.0 | 9,223.9 | 1.30× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,360.4 | 16,452.1 | 1.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,270.7 | 8,677.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,926.6 | 2,251.9 | 1.30× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 11,968.7 | 9,208.4 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.1 | 416.1 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,642.9 | 8,172.6 | 1.30× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,392.8 | 12,582.3 | 1.30× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,952.1 | 16,077.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,636.9 | 8,154.7 | 1.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,296.9 | 8,656.2 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,690.6 | 8,184.6 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,476.7 | 1,893.3 | 1.31× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,343.7 | 8,666.6 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,684.6 | 8,154.9 | 1.31× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,364.6 | 8,671.9 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,984.1 | 2,275.8 | 1.31× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,408.3 | 1,073.3 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,666.7 | 8,119.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,666.7 | 8,119.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,726.1 | 8,160.7 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,002.0 | 2,283.7 | 1.31× faster |
| Contour: isfinite all | 10,000 elements | 1,566.6 | 1,191.7 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,761.9 | 8,178.6 | 1.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,492.1 | 1,892.6 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 10,738.1 | 8,154.7 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 106.5 | 80.8 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 563,408.4 | 427,691.6 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 364,056.1 | 276,238.9 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,827.4 | 8,214.3 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 10,809.6 | 8,190.5 | 1.32× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 562,950.0 | 426,416.8 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,732.1 | 8,113.2 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 363,316.9 | 274,562.5 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,762.0 | 8,119.0 | 1.33× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 820.4 | 617.9 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,779.7 | 8,107.2 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.1 | 375.1 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.1 | 375.1 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,869.0 | 8,148.9 | 1.33× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 311,650.0 | 233,158.4 | 1.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 10,892.8 | 8,148.9 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 724.0 | 540.9 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,352.3 | 6,223.5 | 1.34× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,697.1 | 38,510.5 | 1.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,840.9 | 6,575.8 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 371,693.9 | 276,001.7 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,435.6 | 6,257.5 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 372,532.6 | 275,977.9 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,856.1 | 6,560.6 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 833.1 | 1.35× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,663.8 | 7,892.1 | 1.35× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,672.7 | 7,884.4 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,946.9 | 6,598.4 | 1.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 324.6 | 239.2 | 1.36× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,145.8 | 3,053.9 | 1.36× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 14,937.0 | 11,002.4 | 1.36× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,149.4 | 3,053.1 | 1.36× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,962.1 | 6,590.9 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,446.9 | 6,208.3 | 1.36× faster |
| Array method: ravel | 3 elements | 95.5 | 70.1 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,446.1 | 1,061.5 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,517.9 | 1,846.4 | 1.36× faster |
| Array method: ravel | 1,024 elements | 95.8 | 70.1 | 1.37× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 26,516.6 | 19,400.0 | 1.37× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 3,991.3 | 2,920.1 | 1.37× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 26,533.4 | 19,408.4 | 1.37× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,994.8 | 2,920.1 | 1.37× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 642,933.2 | 469,100.0 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,599.4 | 6,989.2 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 332.9 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 63,347.3 | 46,027.7 | 1.38× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,976.5 | 374,388.9 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 332.9 | 1.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 163,480.0 | 118,308.3 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 63,722.3 | 46,027.7 | 1.38× faster |
| zeros | 1,024 elements | 234.6 | 169.4 | 1.39× faster |
| Arguments: ravel multi index modes | 8 elements | 621.4 | 448.0 | 1.39× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 163,627.5 | 117,964.2 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.1 | 1.39× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,844.6 | 2,770.2 | 1.39× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,369.9 | 1,707.0 | 1.39× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,508.0 | 371,271.5 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,458.4 | 45,597.3 | 1.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,500.0 | 45,625.0 | 1.39× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 901.3 | 646.9 | 1.39× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,513.6 | 3,954.5 | 1.39× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,055.7 | 41,500.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.1 | 61.6 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,275.4 | 368,190.3 | 1.40× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,262.1 | 6,614.6 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 61,778.0 | 44,083.3 | 1.40× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 58,208.4 | 41,528.0 | 1.40× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,483.5 | 1,771.2 | 1.40× faster |
| float64 | scalar 3 | 86.4 | 61.6 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,639.0 | 43,944.7 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,097.4 | 41,416.7 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 58,180.7 | 41,458.4 | 1.40× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 362.5 | 258.3 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 61,833.3 | 44,041.7 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,520.2 | 1,792.0 | 1.41× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,157.4 | 7,220.9 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,108.7 | 2,209.5 | 1.41× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,492.1 | 1,770.5 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,892.2 | 4,182.8 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,115.1 | 2,210.9 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,869.1 | 4,162.3 | 1.41× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,833.4 | 43,833.3 | 1.41× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,606.3 | 1,846.0 | 1.41× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,212.5 | 858.3 | 1.41× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,610.1 | 1,846.9 | 1.41× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,353.4 | 1,662.8 | 1.42× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 524,313.2 | 370,357.5 | 1.42× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,355.1 | 1,662.6 | 1.42× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,352.9 | 1,660.7 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,902.5 | 4,162.2 | 1.42× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,269.0 | 6,532.3 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,937.0 | 4,177.9 | 1.42× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,214.2 | 854.2 | 1.42× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,222.5 | 857.5 | 1.43× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,022,308.2 | 2,820,783.4 | 1.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,363.2 | 1,655.2 | 1.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,012,616.6 | 1,409,016.8 | 1.43× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 770.8 | 539.0 | 1.43× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 394.8 | 275.8 | 1.43× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 394.4 | 275.4 | 1.43× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,177.1 | 2,916.7 | 1.43× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 394.8 | 275.6 | 1.43× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,177.1 | 2,913.2 | 1.43× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 394.4 | 275.0 | 1.43× faster |
| integer pow | 1,024 elements, int64 | 1,785.7 | 1,244.8 | 1.43× faster |
| integer power | 1,024 elements, int64 | 1,782.7 | 1,242.1 | 1.44× faster |
| integer operator.power | 1,024 elements, int64 | 1,795.4 | 1,250.9 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 394.8 | 275.0 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 395.0 | 275.0 | 1.44× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 395.6 | 275.4 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 394.6 | 274.6 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 395.0 | 274.8 | 1.44× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,225.8 | 852.5 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 395.2 | 274.8 | 1.44× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 927.7 | 644.8 | 1.44× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,189.2 | 2,909.7 | 1.44× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,192.7 | 2,911.5 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 396.0 | 275.0 | 1.44× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 396.5 | 275.2 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,009.9 | 2,781.8 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 396.9 | 275.2 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.1 | 1.44× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 303,892.6 | 210,609.3 | 1.44× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,027.5 | 6,949.0 | 1.44× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,816.7 | 7,491.9 | 1.44× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 396.9 | 274.8 | 1.44× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 397.7 | 275.0 | 1.45× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 396.9 | 274.4 | 1.45× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 397.5 | 274.8 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,031.8 | 2,785.7 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 397.5 | 274.6 | 1.45× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 397.5 | 274.4 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 398.1 | 274.8 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 397.9 | 274.6 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 397.9 | 274.4 | 1.45× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,250.0 | 2,921.9 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 399.6 | 274.6 | 1.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,287.5 | 45,525.8 | 1.46× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 400.4 | 274.8 | 1.46× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,263.9 | 2,921.9 | 1.46× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.3 | 250.0 | 1.46× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 46,111.3 | 31,541.6 | 1.46× faster |
| where | 1,024 elements | 1,022.0 | 698.9 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,081.3 | 2,787.7 | 1.46× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 405.2 | 276.7 | 1.46× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,239.6 | 2,892.3 | 1.47× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 46,139.0 | 31,458.3 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.9 | 624.9 | 1.47× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,153.0 | 31,444.4 | 1.47× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,139.0 | 31,416.6 | 1.47× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,246.5 | 2,888.9 | 1.47× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,265.6 | 2,901.0 | 1.47× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 406.2 | 276.3 | 1.47× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,253.5 | 2,888.9 | 1.47× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 4,739.6 | 3,218.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,105.1 | 2,787.7 | 1.47× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,295.2 | 2,916.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,113.1 | 2,791.7 | 1.47× faster |
| Contour: bound column add | 1,000 × 2, float64 | 541.5 | 367.1 | 1.48× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 388.2 | 263.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,129.0 | 2,795.7 | 1.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,593.7 | 3,109.4 | 1.48× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,626.8 | 3,130.2 | 1.48× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 136,877.5 | 92,602.5 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,337.2 | 904.5 | 1.48× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,329.8 | 2,927.1 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,339.7 | 904.5 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,186.5 | 2,823.4 | 1.48× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,713.5 | 3,177.1 | 1.48× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,599.0 | 3,099.0 | 1.48× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 966.0 | 649.2 | 1.49× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,257.7 | 5,544.8 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,212.3 | 2,823.4 | 1.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,778.0 | 2,528.0 | 1.49× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 966.0 | 646.0 | 1.50× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 631,474.6 | 421,576.8 | 1.50× faster |
| in-place power | 3 elements | 250.1 | 166.9 | 1.50× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 634,560.2 | 423,195.3 | 1.50× faster |
| Arguments: empty dtype | 8 × 3, int64 | 184.8 | 122.9 | 1.50× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 414.6 | 275.6 | 1.50× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 415.2 | 276.0 | 1.50× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,333.3 | 5,529.2 | 1.51× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,804.0 | 6,499.4 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,019.9 | 2,660.7 | 1.51× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,822.3 | 6,500.0 | 1.51× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,449.0 | 1,619.0 | 1.51× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,708.4 | 3,109.4 | 1.51× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,658.3 | 22,879.2 | 1.51× faster |
| nvarray | 1,024 elements | 241.0 | 159.0 | 1.52× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,626.1 | 1,732.6 | 1.52× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 633,712.4 | 418,019.9 | 1.52× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 368.5 | 242.7 | 1.52× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 316.4 | 208.3 | 1.52× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,380.0 | 907.9 | 1.52× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,619.1 | 1,721.7 | 1.52× faster |
| divmod | 1,024 elements | 5,245.2 | 3,447.5 | 1.52× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 3,888.7 | 2,555.7 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,041.7 | 2,652.8 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,276.5 | 6,738.6 | 1.53× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,299.3 | 6,731.1 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,397.7 | 6,784.1 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,091.3 | 2,668.6 | 1.53× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,760.4 | 3,104.1 | 1.53× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 959.0 | 625.2 | 1.53× faster |
| sqrt | 1,024 elements | 595.1 | 387.7 | 1.53× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 772,416.6 | 503,208.4 | 1.53× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,481.3 | 1,614.8 | 1.54× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 8,041.0 | 5,232.4 | 1.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,487.8 | 1,618.4 | 1.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 772,500.0 | 502,283.2 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 542.0 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,500.0 | 34,763.6 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.1 | 541.1 | 1.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,487.5 | 1,615.3 | 1.54× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 954.3 | 619.5 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,393.9 | 6,742.5 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,111.1 | 2,666.7 | 1.54× faster |
| Contour: minimum identical | 2,048 elements | 640.5 | 415.4 | 1.54× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 53,653.0 | 34,791.7 | 1.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 133,829.2 | 86,775.0 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,420.5 | 6,106.1 | 1.54× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,439.5 | 6,117.4 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,111.1 | 2,662.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,895.5 | 1,875.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,942.4 | 1,257.2 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 322.9 | 209.0 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 53,611.0 | 34,652.7 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 323.6 | 209.0 | 1.55× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,704.1 | 1,100.0 | 1.55× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,397.7 | 6,064.4 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,431.8 | 6,083.4 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,136.9 | 2,666.7 | 1.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 113,212.5 | 72,909.2 | 1.55× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 651,469.5 | 419,159.4 | 1.55× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,533.3 | 5,482.8 | 1.56× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,535.8 | 5,482.8 | 1.56× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 720,225.0 | 462,483.4 | 1.56× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 698.4 | 448.3 | 1.56× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,497.1 | 6,096.2 | 1.56× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,542.0 | 5,479.4 | 1.56× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,875.0 | 34,555.3 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,198.4 | 2,692.5 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 429.2 | 275.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,208.3 | 2,692.5 | 1.56× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,121.5 | 3,276.1 | 1.56× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,124.9 | 719.2 | 1.56× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,996.5 | 3,192.7 | 1.56× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,014.0 | 647.5 | 1.57× faster |
| dot | 1,024 elements | 504.6 | 322.2 | 1.57× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,121.5 | 7,737.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 1,834.0 | 1.57× faster |
| prod | 1,024 elements | 2,136.4 | 1,362.7 | 1.57× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,536.8 | 6,075.4 | 1.57× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,563.9 | 5,447.0 | 1.57× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,072.0 | 6,401.5 | 1.57× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,583.5 | 3,541.1 | 1.58× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 215.0 | 136.2 | 1.58× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,015.2 | 643.1 | 1.58× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,057.3 | 3,201.4 | 1.58× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,360.6 | 1,493.8 | 1.58× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,756.3 | 3,009.1 | 1.58× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,499.7 | 6,002.6 | 1.58× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,465,191.8 | 2,819,941.6 | 1.58× faster |
| arange: integer step float dtype | 10,000 elements | 3,454.7 | 2,181.4 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 792.1 | 500.0 | 1.58× faster |
| Contour: column slice add | 1,000 × 2, float64 | 774.0 | 488.5 | 1.58× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,016.7 | 641.7 | 1.58× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,016.9 | 641.7 | 1.58× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,551.6 | 6,026.9 | 1.58× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 200.0 | 126.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,984.8 | 6,284.1 | 1.59× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,088.5 | 3,199.6 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,949.5 | 1,225.3 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 297.6 | 186.8 | 1.59× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 724.7 | 454.8 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,090.9 | 6,325.7 | 1.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,546.9 | 6,609.4 | 1.60× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,567.7 | 6,619.9 | 1.60× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 435,591.6 | 272,858.4 | 1.60× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 820.9 | 512.5 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,041.7 | 6,265.1 | 1.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,815.4 | 5,494.6 | 1.60× faster |
| where(condition): 1d | 8 elements | 254.2 | 158.3 | 1.61× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,645.9 | 6,625.0 | 1.61× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,671.9 | 6,640.6 | 1.61× faster |
| Array method: totuples | 3 × 3 float64 | 241.0 | 149.9 | 1.61× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 861,116.6 | 534,750.0 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,340.4 | 832.1 | 1.61× faster |
| arange: float stop | 10,000 elements | 3,460.9 | 2,146.6 | 1.61× faster |
| vecdot | 1,024 elements | 630.4 | 390.9 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,470.0 | 45,523.1 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,868.1 | 5,487.9 | 1.62× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 415.8 | 257.1 | 1.62× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 415.8 | 257.1 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,347.4 | 832.7 | 1.62× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 415.8 | 256.9 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 416.2 | 257.1 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 416.0 | 256.9 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 417.1 | 257.5 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 416.5 | 257.1 | 1.62× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 416.5 | 257.1 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 709.0 | 437.5 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 416.9 | 257.1 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 416.7 | 256.9 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 417.1 | 257.1 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 417.3 | 256.9 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 812.5 | 500.1 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,961.1 | 1,207.0 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 417.9 | 256.9 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 418.5 | 257.1 | 1.63× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 418.5 | 257.1 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 419.0 | 257.1 | 1.63× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,552.0 | 952.1 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 419.6 | 257.1 | 1.63× faster |
| unravel index | 1,024 elements | 1,885.9 | 1,155.0 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 419.6 | 256.9 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.0 | 270.0 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 420.2 | 257.1 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 441.0 | 269.8 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 441.9 | 270.2 | 1.64× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,719.7 | 5,943.2 | 1.64× faster |
| iterable | 3 elements | 93.5 | 57.2 | 1.64× faster |
| iterable | 1,024 elements | 93.5 | 57.2 | 1.64× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 441.7 | 270.0 | 1.64× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 420.2 | 256.9 | 1.64× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.9 | 270.0 | 1.64× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 125,537.5 | 76,695.0 | 1.64× faster |
| in-place true divide | 1,024 elements | 749.9 | 458.0 | 1.64× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.1 | 269.8 | 1.64× faster |
| arange: fractional step | 10,000 elements | 3,507.4 | 2,140.2 | 1.64× faster |
| sqrt out **Below 2.0×** | 512 elements | 416.7 | 254.2 | 1.64× faster |
| arange: descending float | 10,000 elements | 3,506.9 | 2,139.2 | 1.64× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,456.6 | 11,851.7 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 270.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,916.7 | 1,166.5 | 1.64× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 422.1 | 256.9 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.8 | 270.0 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 443.5 | 269.8 | 1.64× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.3 | 269.6 | 1.64× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.8 | 269.8 | 1.64× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,494.8 | 908.7 | 1.64× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 269.6 | 1.65× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 423.1 | 257.1 | 1.65× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 439,950.0 | 267,183.4 | 1.65× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 435,708.4 | 264,558.2 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 444.4 | 269.8 | 1.65× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,776.5 | 5,935.6 | 1.65× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 269.4 | 1.65× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,795.5 | 5,943.2 | 1.65× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.4 | 269.6 | 1.65× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,784.1 | 5,935.6 | 1.65× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 444.6 | 269.6 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 444.8 | 269.6 | 1.65× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 445.0 | 269.6 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.6 | 269.6 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 269.6 | 1.65× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.2 | 176.6 | 1.65× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.1 | 465.3 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 445.8 | 269.4 | 1.66× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,036.5 | 7,272.5 | 1.66× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,547.5 | 1,538.0 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 446.7 | 269.6 | 1.66× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,563.5 | 3,357.1 | 1.66× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 241.6 | 145.8 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 446.9 | 269.6 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 447.1 | 269.6 | 1.66× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 426.5 | 256.9 | 1.66× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 426.9 | 256.9 | 1.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,066.0 | 22,900.8 | 1.66× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,587.3 | 3,361.1 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 451.3 | 271.3 | 1.66× faster |
| arange: integer step float dtype | 576 elements | 477.2 | 286.8 | 1.66× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,390.6 | 16,458.3 | 1.66× faster |
| arange: float dtype | 10,000 elements | 3,456.0 | 2,076.4 | 1.66× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,581.3 | 3,353.2 | 1.66× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,595.2 | 3,361.1 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 451.0 | 270.8 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,349.0 | 16,421.9 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.0 | 624.9 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,364.5 | 16,416.7 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,395.8 | 16,421.9 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 718.8 | 430.5 | 1.67× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 452.1 | 270.6 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,923.7 | 1,149.7 | 1.67× faster |
| squared length | 1,024 elements | 521.5 | 311.2 | 1.68× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 454.6 | 271.0 | 1.68× faster |
| empty | 1,024 elements | 145.3 | 86.4 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,933.8 | 1,149.1 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 1,708.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 1,708.0 | 1.68× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.8 | 177.3 | 1.69× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 549.6 | 325.7 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,410.9 | 835.2 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,921.9 | 1,136.7 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,624.9 | 1.69× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,581.9 | 1,524.9 | 1.69× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 437.1 | 258.1 | 1.69× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,448.2 | 3,216.1 | 1.69× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 437.3 | 258.1 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,417.3 | 834.6 | 1.70× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 440.0 | 259.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 416.5 | 1.70× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,753.8 | 5,140.2 | 1.70× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 441.5 | 259.2 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,678.0 | 2,159.1 | 1.70× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,374.9 | 5,500.0 | 1.70× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,374.9 | 5,499.9 | 1.70× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,007.6 | 4,693.2 | 1.71× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,693.8 | 6,266.3 | 1.71× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,931.8 | 4,647.7 | 1.71× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,931.8 | 4,647.7 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,940.6 | 1,137.0 | 1.71× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,011.4 | 4,693.2 | 1.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.9 | 1,708.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 712.8 | 417.2 | 1.71× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,769.0 | 5,132.6 | 1.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,838.1 | 1,075.2 | 1.71× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,693.2 | 2,159.1 | 1.71× faster |
| Contour: isfinite all | 4,096 elements | 1,015.6 | 592.9 | 1.71× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,003.4 | 585.4 | 1.71× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,787.9 | 2,208.4 | 1.72× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 146,415.0 | 85,356.7 | 1.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,753.8 | 5,102.3 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,435.9 | 835.3 | 1.72× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,479.2 | 860.4 | 1.72× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,553.9 | 2,065.5 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 718.8 | 417.6 | 1.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,853.1 | 1,076.0 | 1.72× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 709.3 | 411.7 | 1.72× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,806.8 | 5,109.8 | 1.72× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 275.6 | 159.9 | 1.72× faster |
| count nonzero | 3 elements | 162.8 | 94.2 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,956.5 | 1,131.2 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,444.9 | 835.2 | 1.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,957.9 | 1,709.0 | 1.73× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,810.6 | 2,200.7 | 1.73× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 382.6 | 220.7 | 1.73× faster |
| arcsin | 3 elements | 242.0 | 139.3 | 1.74× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 382.8 | 220.2 | 1.74× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 284.7 | 163.8 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,055.6 | 1,179.7 | 1.74× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 369.2 | 211.7 | 1.74× faster |
| nvarray | 3 elements | 129.0 | 73.9 | 1.74× faster |
| square | 1,024 elements | 407.2 | 233.4 | 1.74× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,562.6 | 2,041.9 | 1.74× faster |
| Array method: flatten | 1,024 elements | 333.3 | 191.0 | 1.74× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 147,779.2 | 84,683.3 | 1.75× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 370.8 | 212.5 | 1.75× faster |
| arcsinh | 3 elements | 251.7 | 144.2 | 1.75× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,517.3 | 7,166.0 | 1.75× faster |
| interp.periodic | 1,024 elements | 21,651.7 | 12,385.4 | 1.75× faster |
| empty | 3 elements | 118.9 | 68.0 | 1.75× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 118,160.0 | 67,556.7 | 1.75× faster |
| Arguments: unravel index order | 8 coordinates, F order | 640.2 | 365.9 | 1.75× faster |
| Array method: copy | 1,024 elements | 326.1 | 186.3 | 1.75× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 117,322.5 | 67,020.0 | 1.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,172,216.6 | 1,240,541.6 | 1.75× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,343,908.4 | 2,480,316.8 | 1.75× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,312.0 | 6,458.6 | 1.75× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 33,419.5 | 19,079.0 | 1.75× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,893.8 | 1,652.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.6 | 416.1 | 1.75× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 764.2 | 435.4 | 1.76× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,084.7 | 9,716.0 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,585.5 | 1,470.0 | 1.76× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 281.8 | 160.1 | 1.76× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,588.4 | 1,470.8 | 1.76× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,390.7 | 6,472.2 | 1.76× faster |
| concatenate | 1,024 elements | 677.3 | 384.8 | 1.76× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,095.3 | 9,709.1 | 1.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,523.1 | 864.8 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,341.7 | 8,708.4 | 1.76× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 365.9 | 207.7 | 1.76× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,406.5 | 6,474.5 | 1.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,707.9 | 5,500.2 | 1.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,708.6 | 5,499.9 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 729.4 | 412.9 | 1.77× faster |
| frombuffer.writable | 3 elements | 143.5 | 81.2 | 1.77× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,318.2 | 9,227.3 | 1.77× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,584.1 | 1,460.5 | 1.77× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,512.1 | 7,070.8 | 1.77× faster |
| Arguments: empty dtype | 512 × 3, int64 | 229.1 | 129.2 | 1.77× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,433.7 | 6,447.5 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 144.7 | 81.6 | 1.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,532.7 | 862.8 | 1.78× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,519.8 | 6,481.0 | 1.78× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 373.3 | 210.0 | 1.78× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,409.1 | 6,416.5 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,667.1 | 1,499.9 | 1.78× faster |
| left shift | 1,024 elements | 464.1 | 261.0 | 1.78× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,527.2 | 6,481.7 | 1.78× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,313.6 | 6,355.0 | 1.78× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,539.9 | 6,481.6 | 1.78× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,576.0 | 1,445.9 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,571.6 | 1,443.0 | 1.78× faster |
| arange: integer step | 10,000 elements | 1,707.0 | 957.7 | 1.78× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,551.0 | 6,479.7 | 1.78× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,565.9 | 6,482.5 | 1.78× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,303.0 | 9,136.4 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 1,891.6 | 1,059.9 | 1.78× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,575.3 | 1,442.2 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 572.9 | 320.8 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,514.6 | 1,407.9 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,584.8 | 1,446.6 | 1.79× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 396.9 | 221.9 | 1.79× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,383.5 | 6,362.2 | 1.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 60,383.2 | 33,741.6 | 1.79× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,586.3 | 1,443.7 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,070.8 | 8,387.5 | 1.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 749.9 | 417.0 | 1.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 749.9 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,534,708.4 | 1,409,325.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.2 | 417.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,999.4 | 2,216.1 | 1.80× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 407.3 | 225.3 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,141.7 | 8,368.7 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,616.7 | 40,126.7 | 1.81× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 448.5 | 247.4 | 1.81× faster |
| isinf | 1,024 elements | 390.7 | 215.4 | 1.81× faster |
| zeros | 3 elements | 127.4 | 70.2 | 1.81× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 143,302.5 | 78,863.3 | 1.82× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 527.1 | 290.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 484.8 | 266.6 | 1.82× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 264.5 | 145.4 | 1.82× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 818.7 | 450.0 | 1.82× faster |
| sinh | 3 elements | 241.6 | 132.7 | 1.82× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 142,636.7 | 78,350.0 | 1.82× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,600.1 | 1,427.6 | 1.82× faster |
| arange: bool | 1 elements | 186.8 | 102.5 | 1.82× faster |
| sin out **Below 2.0×** | 8 elements | 258.4 | 141.7 | 1.82× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,604.5 | 1,426.9 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 499.1 | 273.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.1 | 1,458.0 | 1.83× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,771.9 | 3,702.1 | 1.83× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 461.3 | 252.1 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,500.0 | 1,365.5 | 1.83× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 461.7 | 252.1 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 687.4 | 375.1 | 1.83× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 461.9 | 251.9 | 1.83× faster |
| arctan | 3 elements | 242.8 | 132.4 | 1.83× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 275.9 | 150.4 | 1.83× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 462.5 | 252.1 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,001.0 | 2,180.7 | 1.83× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 462.9 | 252.3 | 1.83× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 871.7 | 475.0 | 1.84× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,640.8 | 1,439.0 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 462.7 | 252.1 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,004.2 | 2,180.7 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 462.9 | 252.1 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,914.4 | 1,042.3 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 861.8 | 469.2 | 1.84× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 464.2 | 252.1 | 1.84× faster |
| integer power | 3 elements, int64 | 255.7 | 138.7 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 464.8 | 252.1 | 1.84× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 464.6 | 251.9 | 1.84× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 1,083.9 | 1.85× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 464.8 | 251.9 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 464.8 | 251.9 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 465.2 | 252.1 | 1.85× faster |
| isfinite | 1,024 elements | 372.9 | 202.0 | 1.85× faster |
| Array method: astype | 3 elements | 209.5 | 113.5 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 465.8 | 252.1 | 1.85× faster |
| integer pow | 3 elements, int64 | 256.3 | 138.7 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 465.6 | 251.9 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 466.0 | 252.1 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 466.7 | 252.3 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 466.5 | 252.1 | 1.85× faster |
| column stack | 1,024 elements | 1,814.7 | 979.9 | 1.85× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 324.9 | 175.3 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 467.3 | 252.1 | 1.85× faster |
| squared length | 128 values, stepped bool | 203.8 | 109.9 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 869.5 | 468.6 | 1.86× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 267.7 | 144.2 | 1.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,108.2 | 11,366.8 | 1.86× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,624.9 | 875.0 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 468.5 | 252.3 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 468.1 | 251.9 | 1.86× faster |
| arange: float stop | 576 elements | 480.2 | 258.1 | 1.86× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,936.5 | 1,040.6 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 469.2 | 252.1 | 1.86× faster |
| operator.left shift | 1,024 elements | 465.1 | 249.8 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 781.7 | 419.8 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 469.6 | 252.1 | 1.86× faster |
| right shift | 1,024 elements | 490.2 | 263.1 | 1.86× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,611.3 | 21,764.0 | 1.87× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 472.9 | 253.1 | 1.87× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 471.0 | 252.1 | 1.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,714.0 | 20,179.0 | 1.87× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.0 | 143.9 | 1.87× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 40,722.3 | 21,777.7 | 1.87× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,322.0 | 8,727.3 | 1.87× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.0 | 143.7 | 1.87× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 40,819.3 | 21,805.4 | 1.87× faster |
| inner | 1,024 elements | 631.9 | 337.5 | 1.87× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,722.3 | 21,736.4 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 291.8 | 155.4 | 1.88× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 475.4 | 253.1 | 1.88× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,314.4 | 8,685.6 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 392.6 | 209.0 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 132,500.8 | 70,504.2 | 1.88× faster |
| maximum | 1,024 elements | 497.5 | 264.4 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 393.2 | 209.0 | 1.88× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 140,693.3 | 74,769.2 | 1.88× faster |
| pow | 3 elements | 273.6 | 145.4 | 1.88× faster |
| power | 3 elements | 273.6 | 145.3 | 1.88× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 132,480.8 | 70,350.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,374.9 | 1,792.1 | 1.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,375.0 | 1,792.0 | 1.88× faster |
| minimum | 1,024 elements | 497.9 | 264.2 | 1.88× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,893.5 | 15,326.7 | 1.89× faster |
| true divide | 1,024 elements | 486.7 | 258.1 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 707.8 | 374.9 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 507.4 | 268.6 | 1.89× faster |
| in-place multiply | 1,024 elements | 708.0 | 374.9 | 1.89× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 286.9 | 151.8 | 1.89× faster |
| log10 | 3 elements | 239.8 | 126.8 | 1.89× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,041.0 | 51,816.0 | 1.89× faster |
| divide | 1,024 elements | 488.7 | 258.3 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 290.3 | 153.2 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,395.5 | 1,792.1 | 1.89× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 261.6 | 138.0 | 1.90× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,606.7 | 1,375.0 | 1.90× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 270.5 | 142.4 | 1.90× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,427.4 | 51,788.6 | 1.90× faster |
| log | 3 elements | 239.7 | 125.9 | 1.90× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,598.7 | 1,364.8 | 1.90× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 137,683.4 | 72,291.6 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 641.1 | 336.6 | 1.90× faster |
| integer operator.power | 3 elements, int64 | 264.2 | 138.7 | 1.91× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 137,641.6 | 72,241.6 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,416.1 | 1,791.9 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,622.8 | 1,375.0 | 1.91× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 285.4 | 149.5 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 296.5 | 155.2 | 1.91× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,611.1 | 1,367.0 | 1.91× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,780.0 | 8,260.8 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 285.9 | 149.7 | 1.91× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 772.3 | 404.3 | 1.91× faster |
| log2 | 3 elements | 239.5 | 125.3 | 1.91× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,531.8 | 801.5 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 377.9 | 197.7 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 1,416.1 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 259.5 | 135.5 | 1.91× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 486.7 | 254.2 | 1.91× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 257.5 | 134.5 | 1.91× faster |
| log1p | 3 elements | 243.4 | 127.0 | 1.92× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,644.7 | 1,379.4 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 959.0 | 500.1 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.8 | 153.1 | 1.92× faster |
| arange: bool | 2 elements | 196.7 | 102.5 | 1.92× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 382.9 | 199.5 | 1.92× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 349.0 | 181.7 | 1.92× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 293,025.0 | 152,441.6 | 1.92× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,601.6 | 1,353.1 | 1.92× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,651.3 | 1,378.7 | 1.92× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 293,133.4 | 152,408.4 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 300.9 | 156.5 | 1.92× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 286.6 | 149.0 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 292.0 | 151.8 | 1.92× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,597.9 | 1,348.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 79,708.3 | 41,347.4 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 79,805.3 | 41,375.0 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 390.0 | 202.2 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 671.9 | 348.3 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 729.8 | 378.3 | 1.93× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,606.0 | 1,350.1 | 1.93× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 293.0 | 151.7 | 1.93× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 289.1 | 149.6 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,083.3 | 14,013.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 79,722.4 | 41,250.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 79,736.3 | 41,250.1 | 1.93× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 483.3 | 250.0 | 1.93× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.6 | 152.9 | 1.93× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,609.7 | 1,349.4 | 1.93× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 8,004.1 | 4,137.5 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 732.3 | 378.3 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 701.2 | 362.1 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,934.5 | 2,031.8 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,938.5 | 2,033.7 | 1.94× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 491.9 | 254.0 | 1.94× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,255.8 | 2,712.7 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,565.6 | 5,452.3 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,111.0 | 13,986.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,938.5 | 2,031.8 | 1.94× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 200,239.5 | 103,283.7 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,097.4 | 13,972.3 | 1.94× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 200,230.7 | 103,208.7 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,938.5 | 2,029.8 | 1.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,560.4 | 6,470.6 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,125.0 | 13,972.3 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,577.3 | 5,446.4 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,684.9 | 2,927.1 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 535.7 | 275.8 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,583.3 | 5,446.4 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 703.8 | 362.1 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,577.4 | 5,440.4 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 263.7 | 135.6 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 536.4 | 275.7 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.0 | 150.4 | 1.95× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,636.7 | 1,350.9 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 669.4 | 342.9 | 1.95× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 246,390.8 | 125,983.0 | 1.96× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.0 | 150.8 | 1.96× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 389.6 | 199.2 | 1.96× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,641.1 | 1,350.2 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 553.9 | 283.1 | 1.96× faster |
| operator.right shift | 1,024 elements | 497.6 | 254.2 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 199,672.8 | 101,964.7 | 1.96× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 199,548.1 | 101,881.7 | 1.96× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 489.3 | 249.8 | 1.96× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,332.7 | 3,741.9 | 1.96× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 377.5 | 192.5 | 1.96× faster |
| squared distance | 1,024 elements | 977.4 | 498.2 | 1.96× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,358.5 | 3,749.6 | 1.96× faster |
| expm1 | 3 elements | 240.0 | 122.3 | 1.96× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 389.7 | 198.5 | 1.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,250.2 | 125,456.5 | 1.96× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 384.5 | 195.8 | 1.96× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 376.7 | 191.7 | 1.97× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,722.3 | 24,264.0 | 1.97× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 147,210.8 | 74,809.2 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 541.7 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,833.0 | 1,437.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,875.0 | 1,458.0 | 1.97× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,741.4 | 6,456.1 | 1.97× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,536.2 | 119,829.5 | 1.97× faster |
| Contour: same column | 10,000 × 2, float64 | 156.3 | 79.2 | 1.97× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.6 | 149.2 | 1.97× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,557.4 | 119,735.9 | 1.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.7 | 288.8 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 262.2 | 132.5 | 1.98× faster |
| ndim | 3 elements | 117.8 | 59.5 | 1.98× faster |
| exp | 3 elements | 238.9 | 120.5 | 1.98× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 155,170.8 | 78,170.8 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,143.4 | 1,079.8 | 1.99× faster |
| ndim | 1,024 elements | 117.9 | 59.4 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 684.9 | 344.7 | 1.99× faster |
| Contour: same column | 1,000 × 2, float64 | 148.3 | 74.6 | 1.99× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 264.8 | 133.1 | 1.99× faster |
| Contour: same column | 40 × 2, float64 | 149.0 | 74.8 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 535.5 | 268.6 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,172.0 | 1,089.5 | 1.99× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 251,084.4 | 125,911.6 | 1.99× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.1 | 334.1 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 685.7 | 343.1 | 2.00× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 380.0 | 190.0 | 2.00× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 156,469.2 | 78,207.5 | 2.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,945.5 | 125,416.6 | 2.00× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,265.6 | 47,098.0 | 2.00× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 308,891.6 | 154,225.0 | 2.00× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,275.4 | 47,064.7 | 2.00× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 468.0 | 233.5 | 2.00× faster |
| arange: integer step | 576 elements | 403.7 | 201.5 | 2.00× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 308,683.4 | 153,925.0 | 2.01× faster |
| Output reuse: negative | 512 × 3, float64 | 385.5 | 192.2 | 2.01× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 658,700.0 | 327,916.6 | 2.01× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 277,217.7 | 137,821.1 | 2.01× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,395.6 | 46,915.6 | 2.01× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,342.3 | 46,881.0 | 2.01× faster |
| reshape | 1,024 elements | 401.4 | 199.4 | 2.01× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 309,908.4 | 153,900.0 | 2.01× faster |
| Array method: flatten | 3 elements | 168.9 | 83.9 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,852.3 | 1,912.0 | 2.01× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 309,208.2 | 153,458.4 | 2.01× faster |
| Output reuse: assign bool to float | 576 elements | 334.5 | 165.9 | 2.02× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 47,722.1 | 23,653.0 | 2.02× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 231.7 | 114.8 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 284.6 | 140.9 | 2.02× faster |
| squared length | 128 values, packed bool | 155.5 | 77.0 | 2.02× faster |
| bitwise xor | 1,024 elements | 448.9 | 221.8 | 2.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,328,550.0 | 655,275.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 150.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 1,437.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 1,417.0 | 2.03× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,479.1 | 4,671.9 | 2.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 368.7 | 181.7 | 2.03× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,421.9 | 4,640.6 | 2.03× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,489.6 | 4,671.9 | 2.03× faster |
| Arguments: ravel multi index modes | 512 elements | 2,116.7 | 1,041.7 | 2.03× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,119.7 | 2,027.3 | 2.03× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,416.6 | 4,630.3 | 2.03× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 398.3 | 195.8 | 2.03× faster |
| size | 1,024 elements | 147.1 | 72.3 | 2.03× faster |
| bitwise and | 1,024 elements | 451.0 | 221.6 | 2.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 827.7 | 406.7 | 2.04× faster |
| integer subtract | 1,024 elements, int64 | 444.1 | 218.1 | 2.04× faster |
| bitwise or | 1,024 elements | 451.9 | 221.6 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 724.4 | 355.0 | 2.04× faster |
| integer add | 1,024 elements, int64 | 445.4 | 218.1 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 104,708.3 | 51,263.6 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 104,708.3 | 51,236.0 | 2.04× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,798.9 | 2,836.9 | 2.04× faster |
| size | 3 elements | 148.0 | 72.3 | 2.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,663.4 | 117,241.7 | 2.05× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 153,616.7 | 74,750.8 | 2.06× faster |
| Array method: copy | 3 elements | 165.8 | 80.5 | 2.06× faster |
| rint | 1,024 elements | 403.3 | 195.7 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 631.4 | 306.4 | 2.06× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 74,220.8 | 35,990.8 | 2.06× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,689.1 | 116,686.9 | 2.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 239,762.5 | 116,183.5 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 603.4 | 292.3 | 2.06× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,075.0 | 1,004.2 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 233.7 | 112.9 | 2.07× faster |
| subtract | 1,024 elements | 458.5 | 221.4 | 2.07× faster |
| frombuffer | 1,024 elements | 160.5 | 77.5 | 2.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,075.0 | 1,000.0 | 2.07× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,874.0 | 1,865.2 | 2.08× faster |
| arange: fractional step | 576 elements | 521.0 | 250.8 | 2.08× faster |
| arange: descending float | 576 elements | 521.3 | 250.7 | 2.08× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 350.0 | 168.3 | 2.08× faster |
| add | 1,024 elements | 460.9 | 221.5 | 2.08× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 162,837.5 | 78,242.5 | 2.08× faster |
| multiply | 1,024 elements | 461.4 | 221.5 | 2.08× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 162,984.2 | 78,223.3 | 2.08× faster |
| bitwise not | 1,024 elements | 403.8 | 193.8 | 2.08× faster |
| arctan2 | 3 elements | 269.3 | 129.0 | 2.09× faster |
| signbit | 1,024 elements | 355.6 | 170.3 | 2.09× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,853.8 | 5,675.9 | 2.09× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,847.6 | 115,769.9 | 2.09× faster |
| frombuffer | 3 elements | 161.0 | 77.1 | 2.09× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 260,819.2 | 124,815.8 | 2.09× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 260,676.7 | 124,727.5 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 260,665.8 | 124,717.5 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 700.0 | 334.8 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 1,374.9 | 2.09× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,897.0 | 5,680.1 | 2.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 245,838.0 | 117,298.6 | 2.10× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 107,196.7 | 51,145.0 | 2.10× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 579.6 | 276.5 | 2.10× faster |
| matmul | 1,024 elements | 662.4 | 315.9 | 2.10× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,008.0 | 5,725.9 | 2.10× faster |
| floor | 1,024 elements | 405.2 | 193.2 | 2.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,484.6 | 117,024.8 | 2.10× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 445.8 | 212.5 | 2.10× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 417.0 | 2.10× faster |
| invert | 1,024 elements | 406.4 | 193.7 | 2.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,217.0 | 1,055.4 | 2.10× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 446.7 | 212.5 | 2.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,162.0 | 552.7 | 2.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,136.0 | 1,967.3 | 2.10× faster |
| Output reuse: assign float to float | 576 elements | 323.1 | 153.6 | 2.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,355.4 | 116,609.6 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,032.4 | 1,439.8 | 2.11× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,290.1 | 1,561.9 | 2.11× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 245,751.5 | 116,557.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 574.2 | 272.3 | 2.11× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 338.3 | 160.4 | 2.11× faster |
| trunc | 1,024 elements | 410.5 | 194.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 574.6 | 272.1 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,590.0 | 752.4 | 2.11× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 260,620.0 | 123,310.8 | 2.11× faster |
| unravel index | 3 elements | 471.9 | 223.1 | 2.11× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,708.3 | 22,541.7 | 2.12× faster |
| arccos | 3 elements | 236.6 | 111.8 | 2.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 251,390.8 | 118,740.8 | 2.12× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 47,666.6 | 22,500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.1 | 1,375.1 | 2.12× faster |
| count nonzero | 128 values, packed bool | 154.5 | 72.8 | 2.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.0 | 249.3 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,364.1 | 44,458.6 | 2.12× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,165.6 | 118,780.1 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,039.9 | 1,431.2 | 2.12× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,679.4 | 2,672.9 | 2.12× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 166,299.2 | 78,225.0 | 2.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,179.4 | 1,964.8 | 2.13× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 251,360.8 | 118,167.8 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.2 | 1,192.7 | 2.13× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 94,708.4 | 44,472.4 | 2.13× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 94,722.3 | 44,472.4 | 2.13× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 94,075.0 | 44,150.8 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,605.0 | 753.1 | 2.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,301.7 | 1,547.9 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.9 | 1,189.8 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,307.0 | 44,196.9 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,421.9 | 44,210.5 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 310.2 | 145.2 | 2.14× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 93,944.3 | 43,971.9 | 2.14× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,494.4 | 118,155.7 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,079.8 | 1,440.9 | 2.14× faster |
| Output reuse: assign int to float | 576 elements | 349.6 | 163.5 | 2.14× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,102.0 | 37,925.0 | 2.14× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 449.2 | 210.0 | 2.14× faster |
| operator.matmul | 1,024 elements | 665.7 | 310.9 | 2.14× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 625.2 | 292.0 | 2.14× faster |
| Arguments: sort axis | 8 × 3, float64 | 785.8 | 367.0 | 2.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,975.4 | 43,870.6 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,436.1 | 44,057.1 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 318.3 | 148.3 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,421.7 | 43,966.1 | 2.15× faster |
| count nonzero | 1,024 elements | 501.5 | 233.4 | 2.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,255.6 | 43,853.8 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 94,639.1 | 44,028.0 | 2.15× faster |
| Output reuse: assign float to int | 576 elements | 337.3 | 156.9 | 2.15× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 461.0 | 214.2 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,346.7 | 43,847.5 | 2.15× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,012.5 | 1,400.0 | 2.15× faster |
| operator.xor | 1,024 elements | 456.1 | 212.0 | 2.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,164.6 | 43,742.5 | 2.15× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,279.6 | 1,523.3 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 94,819.7 | 44,041.7 | 2.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 93,930.3 | 43,625.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,572.8 | 1,194.0 | 2.15× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 270.5 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,087.2 | 1,432.5 | 2.16× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 94,069.3 | 43,638.6 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.5 | 213.1 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,306.4 | 43,723.7 | 2.16× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 94,069.7 | 43,611.3 | 2.16× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 458.5 | 212.4 | 2.16× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,408.4 | 43,727.3 | 2.16× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,490.2 | 43,764.8 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 460.4 | 213.2 | 2.16× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,161.0 | 10,723.1 | 2.16× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 339.7 | 157.2 | 2.16× faster |
| bitwise invert | 1,024 elements | 404.2 | 187.0 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,307.4 | 1,528.3 | 2.16× faster |
| ceil | 1,024 elements | 411.5 | 190.1 | 2.16× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,333.4 | 11,236.1 | 2.17× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,291.7 | 11,215.2 | 2.17× faster |
| empty like | 3 elements | 180.9 | 83.4 | 2.17× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 259.8 | 119.8 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 200.3 | 92.3 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 377.3 | 173.8 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,051.0 | 1,405.6 | 2.17× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,340.6 | 2,459.8 | 2.17× faster |
| Arguments: bincount minlength | 8 elements | 310.2 | 142.8 | 2.17× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 257.1 | 118.3 | 2.17× faster |
| Output reuse: assign bool to int | 576 elements | 357.1 | 164.1 | 2.18× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 74,310.0 | 34,095.0 | 2.18× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,366.3 | 2,462.1 | 2.18× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,148.3 | 4,196.7 | 2.18× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 262.4 | 120.2 | 2.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,677.4 | 1,224.9 | 2.19× faster |
| negative | 1,024 elements | 415.5 | 190.0 | 2.19× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 74,685.8 | 34,087.5 | 2.19× faster |
| tan | 3 elements | 230.5 | 105.1 | 2.19× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,076.5 | 10,520.8 | 2.19× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,208.3 | 1,918.5 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 156,575.8 | 71,320.0 | 2.20× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 255.9 | 116.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,595.9 | 725.9 | 2.20× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,239.9 | 2,838.2 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,598.8 | 1,182.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 127.6 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,599.8 | 1,182.0 | 2.20× faster |
| isnan | 1,024 elements | 389.1 | 176.9 | 2.20× faster |
| absolute | 1,024 elements | 416.8 | 189.4 | 2.20× faster |
| Output reuse: assign int to int | 576 elements | 342.6 | 155.6 | 2.20× faster |
| Arguments: argsort axis | 8 × 3, float64 | 884.2 | 401.6 | 2.20× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,395.8 | 10,625.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 511.4 | 232.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 380.5 | 172.5 | 2.21× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 609.1 | 276.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 381.2 | 172.5 | 2.21× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 137.5 | 2.21× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,361.0 | 41,736.3 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,760.4 | 1,247.1 | 2.21× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,250.1 | 1,919.1 | 2.21× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 426.7 | 192.5 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,361.4 | 41,666.7 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 92,444.3 | 41,680.3 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 92,402.6 | 41,638.7 | 2.22× faster |
| shape | 1,024 elements | 131.8 | 59.4 | 2.22× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 95,777.7 | 43,138.7 | 2.22× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 95,930.6 | 43,180.7 | 2.22× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 263.9 | 118.7 | 2.22× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 262.1 | 117.9 | 2.22× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 375.1 | 2.22× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 375.1 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.4 | 1,167.6 | 2.22× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 614.9 | 276.5 | 2.22× faster |
| square | 3 elements | 238.2 | 107.1 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 95,694.7 | 43,000.0 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,402.7 | 20,847.3 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,402.7 | 20,847.0 | 2.23× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 835,361.0 | 375,278.1 | 2.23× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,381.8 | 10,500.0 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 46,458.3 | 20,861.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 516.1 | 231.7 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,444.4 | 20,833.3 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,402.7 | 10,493.2 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.6 | 263.3 | 2.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 95,889.0 | 42,972.4 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,621.3 | 726.4 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.8 | 1,139.0 | 2.23× faster |
| abs | 1,024 elements | 418.2 | 187.2 | 2.23× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,090.9 | 7,200.7 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,087.1 | 7,197.0 | 2.24× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.4 | 263.2 | 2.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 885.5 | 395.9 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.5 | 1,138.0 | 2.24× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 838,680.7 | 374,347.4 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,549.3 | 1,137.5 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,652.7 | 1,182.6 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,130.4 | 1,841.2 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 606.1 | 270.2 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 397.5 | 177.2 | 2.24× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,553.6 | 3,364.0 | 2.25× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 841.9 | 374.9 | 2.25× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 334.3 | 148.9 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,655.9 | 1,182.6 | 2.25× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,368.0 | 10,847.2 | 2.25× faster |
| Contour: isfinite all | 2,048 elements | 856.5 | 381.0 | 2.25× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 263.2 | 117.1 | 2.25× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,402.7 | 10,847.3 | 2.25× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,704.5 | 757.5 | 2.25× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 602.0 | 267.5 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,598.3 | 2,485.8 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.9 | 1,151.7 | 2.25× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,492.5 | 6,431.8 | 2.25× faster |
| array | 3 elements | 225.0 | 99.8 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.1 | 1,152.7 | 2.25× faster |
| Arguments: unique equal nan | 512 elements | 7,404.2 | 3,283.3 | 2.26× faster |
| around.decimals | 1,024 elements | 1,941.0 | 860.6 | 2.26× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 270,121.7 | 119,757.4 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,157.3 | 1,843.0 | 2.26× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 270,379.4 | 119,857.8 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 330.4 | 146.5 | 2.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.7 | 1,150.7 | 2.26× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 264.6 | 117.2 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 689.0 | 304.7 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.8 | 258.1 | 2.26× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 610.4 | 269.9 | 2.26× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,515.1 | 6,412.8 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 352.2 | 155.6 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.6 | 161.5 | 2.26× faster |
| round.decimals | 1,024 elements | 1,935.0 | 854.1 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 352.5 | 155.6 | 2.27× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,511.4 | 6,394.0 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 186,694.7 | 82,250.0 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 186,666.7 | 82,222.0 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 186,680.7 | 82,222.4 | 2.27× faster |
| reshape | 3 elements | 401.0 | 176.6 | 2.27× faster |
| shape | 3 elements | 131.9 | 58.0 | 2.27× faster |
| Output reuse: sign | 512 × 3, float64 | 984.7 | 432.9 | 2.27× faster |
| integer equal | 1,024 elements, int64 | 426.4 | 187.5 | 2.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,734.8 | 6,477.3 | 2.27× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 854.0 | 375.1 | 2.28× faster |
| sin | 3 elements | 233.9 | 102.7 | 2.28× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 375.1 | 2.28× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 9,884.8 | 4,339.1 | 2.28× faster |
| integer minimum | 1,024 elements, int64 | 501.7 | 220.1 | 2.28× faster |
| integer maximum | 1,024 elements, int64 | 501.5 | 220.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,990.9 | 1,311.2 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 530.8 | 232.7 | 2.28× faster |
| sqrt out | 8 elements | 237.5 | 104.1 | 2.28× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 376,375.0 | 164,930.6 | 2.28× faster |
| integer less | 1,024 elements, int64 | 427.4 | 187.2 | 2.28× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,500.0 | 6,348.5 | 2.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,761.4 | 6,462.1 | 2.28× faster |
| minimum | 512 × 1, float64 | 417.0 | 182.5 | 2.28× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 378,569.7 | 165,680.7 | 2.28× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 14,901.5 | 6,515.2 | 2.29× faster |
| integer negative | 1,024 elements, int64 | 399.0 | 174.5 | 2.29× faster |
| concatenate | 3 elements | 379.6 | 165.9 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 428.4 | 187.3 | 2.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 856,027.6 | 374,069.4 | 2.29× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 300,150.0 | 131,091.8 | 2.29× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 377,875.0 | 165,027.6 | 2.29× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 356.1 | 155.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,104.6 | 1,792.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.7 | 1,135.4 | 2.29× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,848.5 | 6,481.1 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,485.5 | 2,393.6 | 2.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 379,639.0 | 165,639.0 | 2.29× faster |
| Output reuse: assign float to bool | 576 elements | 287.6 | 125.3 | 2.30× faster |
| cos | 3 elements | 237.8 | 103.5 | 2.30× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 404.2 | 175.8 | 2.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 416.6 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.9 | 1,130.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 531.6 | 231.0 | 2.30× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 858,402.7 | 373,069.7 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 400.7 | 174.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,124.8 | 1,791.9 | 2.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 3,979.4 | 1,726.7 | 2.30× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 95,315.8 | 41,332.5 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 432.7 | 187.6 | 2.31× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 374.2 | 162.2 | 2.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,523.4 | 2,393.9 | 2.31× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 95,551.7 | 41,408.3 | 2.31× faster |
| integer greater | 1,024 elements, int64 | 432.0 | 187.2 | 2.31× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 279.1 | 120.9 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 348.0 | 150.7 | 2.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,828.0 | 791.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 158.3 | 68.5 | 2.31× faster |
| atleast 1d | 3 elements | 158.2 | 68.4 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,861.7 | 1,237.6 | 2.31× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 366.2 | 158.3 | 2.31× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,291.6 | 82,264.0 | 2.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.1 | 791.1 | 2.31× faster |
| ravel multi index | 1,024 elements | 3,636.8 | 1,572.1 | 2.31× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,592.1 | 5,439.6 | 2.31× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 302,408.4 | 130,591.6 | 2.32× faster |
| Arguments: bincount minlength | 512 elements | 956.2 | 412.5 | 2.32× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 303,091.6 | 130,741.8 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,636.1 | 1,135.6 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,633.0 | 1,134.1 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 404.4 | 174.1 | 2.32× faster |
| Output reuse: assign bool to bool | 576 elements | 287.7 | 123.9 | 2.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,440.1 | 1,911.4 | 2.32× faster |
| integer not equal | 1,024 elements, int64 | 435.4 | 187.4 | 2.32× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,009.1 | 1,724.8 | 2.32× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 107,972.0 | 46,444.7 | 2.32× faster |
| fabs | 3 elements | 236.9 | 101.9 | 2.33× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,027.7 | 46,430.7 | 2.33× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 108,000.0 | 46,375.0 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 108,055.4 | 46,389.0 | 2.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,987.3 | 1,711.4 | 2.33× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,287.1 | 2,268.8 | 2.33× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 270,488.3 | 115,967.5 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.1 | 2.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,021.9 | 1,724.1 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,022.9 | 1,295.4 | 2.33× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 875.0 | 374.9 | 2.33× faster |
| Output reuse: assign int to bool | 576 elements | 292.1 | 125.1 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.9 | 250.1 | 2.34× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 305,350.0 | 130,750.0 | 2.34× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,110.6 | 8,180.2 | 2.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,206.6 | 944.4 | 2.34× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,481.7 | 2,345.8 | 2.34× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 270,842.5 | 115,903.3 | 2.34× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,297.5 | 2,266.9 | 2.34× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,564.6 | 5,800.0 | 2.34× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,204.8 | 942.7 | 2.34× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 110,367.5 | 47,175.8 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,582.8 | 1,958.1 | 2.34× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,213.5 | 944.4 | 2.34× faster |
| fromiter | 3 elements | 358.1 | 152.7 | 2.35× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 348.3 | 148.3 | 2.35× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,217.0 | 1,795.5 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,604.5 | 1,958.9 | 2.35× faster |
| nonzero | 3 elements | 333.0 | 141.7 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,667.0 | 1,133.1 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,664.4 | 1,131.3 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,663.1 | 1,130.2 | 2.36× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,213.5 | 939.2 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 925.8 | 392.6 | 2.36× faster |
| Arguments: fromiter count | 8 Python integers | 417.9 | 177.2 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 270,398.3 | 114,628.3 | 2.36× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,338.9 | 2,263.1 | 2.36× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,243.3 | 1,797.7 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,057.8 | 1,294.6 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 533.2 | 225.7 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 110,175.0 | 46,620.0 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 271,031.7 | 114,638.3 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,085.6 | 1,303.4 | 2.37× faster |
| integer operator.less | 1,024 elements, int64 | 440.0 | 185.8 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 104,097.3 | 43,930.7 | 2.37× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 363.2 | 153.2 | 2.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 924.1 | 389.7 | 2.37× faster |
| integer operator.equal | 1,024 elements, int64 | 441.3 | 186.0 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,093.3 | 1,303.7 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 104,250.0 | 43,902.7 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 104,305.6 | 43,902.7 | 2.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 104,277.7 | 43,875.0 | 2.38× faster |
| remainder | 3 elements | 270.1 | 113.6 | 2.38× faster |
| random.rand | 1,024 elements | 3,771.7 | 1,586.5 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,282.1 | 2,220.4 | 2.38× faster |
| integer operator.invert | 1,024 elements, int64 | 411.7 | 173.0 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 284,139.1 | 119,353.0 | 2.38× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 284,386.5 | 119,451.5 | 2.38× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,786.5 | 750.0 | 2.38× faster |
| mod | 3 elements | 270.6 | 113.6 | 2.38× faster |
| Array protocol: pickle | 3 int64 elements | 2,813.9 | 1,180.8 | 2.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.3 | 186.4 | 2.38× faster |
| copy | 1,024 elements | 436.6 | 183.0 | 2.39× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,286.5 | 958.3 | 2.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.3 | 186.0 | 2.39× faster |
| floor divide | 3 elements | 272.7 | 114.1 | 2.39× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,461.4 | 1,864.5 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,786.3 | 1,164.4 | 2.39× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,284.8 | 953.1 | 2.40× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,816.4 | 757.7 | 2.40× faster |
| signbit | 3 elements | 232.6 | 97.0 | 2.40× faster |
| rint | 3 elements | 236.7 | 98.6 | 2.40× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,279.5 | 949.7 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,636.4 | 1,098.0 | 2.40× faster |
| integer operator.greater | 1,024 elements, int64 | 448.5 | 186.8 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 412.2 | 171.6 | 2.40× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,267.5 | 527.4 | 2.40× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,419.9 | 6,411.4 | 2.41× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,615.8 | 2,334.2 | 2.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,112.1 | 2,124.4 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 411.7 | 170.9 | 2.41× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 14,848.5 | 6,162.8 | 2.41× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,947.0 | 6,200.7 | 2.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 558.2 | 231.6 | 2.41× faster |
| copysign | 3 elements | 266.9 | 110.6 | 2.41× faster |
| arange: float dtype | 576 elements | 465.0 | 192.7 | 2.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 14,882.5 | 6,166.6 | 2.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,345.8 | 557.6 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 449.9 | 186.4 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 595.9 | 246.7 | 2.41× faster |
| arange | 1,024 elements | 422.7 | 174.9 | 2.42× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,066.8 | 1,682.3 | 2.42× faster |
| Output reuse: add | 512 × 3, float64 | 558.7 | 231.0 | 2.42× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 14,958.4 | 6,181.8 | 2.42× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,595.0 | 2,310.8 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 597.0 | 246.4 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,670.6 | 1,101.6 | 2.42× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,319.5 | 956.6 | 2.42× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,569.3 | 25,805.6 | 2.42× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 292.0 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,652.9 | 25,833.3 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.2 | 171.2 | 2.43× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 631.1 | 260.1 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 292.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 420.3 | 173.2 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,708.4 | 25,833.3 | 2.43× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,037.9 | 4,134.7 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.0 | 1,084.6 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,611.3 | 25,778.0 | 2.43× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,550.3 | 1,873.2 | 2.43× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,852.9 | 2,409.0 | 2.43× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,782,725.0 | 1,554,908.2 | 2.43× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,482.7 | 1,842.0 | 2.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,067.9 | 1,670.7 | 2.43× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,895,175.0 | 778,333.4 | 2.43× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,830.0 | 4,858.4 | 2.43× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,065.7 | 4,132.9 | 2.44× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,953.1 | 2,033.0 | 2.44× faster |
| isfinite | 3 elements | 240.1 | 98.5 | 2.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,092.1 | 1,679.2 | 2.44× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,642.3 | 1,904.8 | 2.44× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,871.5 | 2,408.8 | 2.44× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 477.5 | 195.8 | 2.44× faster |
| trunc | 3 elements | 238.2 | 97.7 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,635.1 | 1,079.4 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.2 | 1,077.8 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.4 | 96.4 | 2.44× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,821.2 | 744.8 | 2.45× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,253.8 | 2,965.9 | 2.45× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 439,266.6 | 179,550.0 | 2.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,318,891.6 | 538,891.8 | 2.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 559.9 | 228.7 | 2.45× faster |
| Array method: readonly_view | 1,024 elements | 154.8 | 63.2 | 2.45× faster |
| bincount | 1,024 elements | 1,533.8 | 626.4 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,453.5 | 3,452.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,041.5 | 833.1 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.2 | 833.1 | 2.45× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 425.0 | 173.3 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,521.5 | 3,473.1 | 2.45× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,564.2 | 1,859.4 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 591.5 | 240.9 | 2.46× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,489.6 | 1,828.1 | 2.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 15,871.2 | 6,458.4 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,719.7 | 1,106.4 | 2.46× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,253.8 | 2,950.7 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 255.0 | 103.7 | 2.46× faster |
| isnan | 3 elements | 245.3 | 99.7 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,730.5 | 6,392.3 | 2.46× faster |
| fmax | 3 elements | 278.3 | 113.0 | 2.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 15,924.2 | 6,458.4 | 2.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,170.5 | 6,556.8 | 2.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 15,928.1 | 6,458.3 | 2.47× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,162.9 | 6,553.1 | 2.47× faster |
| transpose | 1 × 3 | 238.0 | 96.5 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,672.4 | 1,082.4 | 2.47× faster |
| integer mod | 3 elements, int64 | 255.1 | 103.3 | 2.47× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 62,544.2 | 25,319.2 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.6 | 1,100.3 | 2.47× faster |
| integer remainder | 3 elements, int64 | 255.2 | 103.2 | 2.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,145.0 | 1,676.5 | 2.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,140.2 | 2,886.4 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.8 | 1,099.9 | 2.48× faster |
| transpose | 16 × 64 | 238.0 | 96.1 | 2.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 691.7 | 279.2 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,671.9 | 1,078.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,676.3 | 1,079.6 | 2.48× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,166.7 | 2,890.1 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 659.5 | 266.0 | 2.48× faster |
| rad2deg | 3 elements | 228.3 | 92.1 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,038.9 | 1,224.6 | 2.48× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,260.4 | 6,546.9 | 2.48× faster |
| radians | 3 elements | 228.8 | 92.1 | 2.48× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,307.3 | 6,562.5 | 2.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 15,833.4 | 6,371.2 | 2.49× faster |
| distance | 1,024 elements | 1,298.0 | 522.0 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 940.8 | 378.3 | 2.49× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,946.2 | 1,987.8 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 665.9 | 267.6 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.1 | 1,091.1 | 2.49× faster |
| fmin | 3 elements | 277.4 | 111.4 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 225.8 | 2.49× faster |
| Contour: readonly view | 12 × 2, float64 | 160.6 | 64.4 | 2.50× faster |
| empty like | 1,024 elements | 205.7 | 82.3 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.8 | 226.2 | 2.50× faster |
| hypot | 3 elements | 259.6 | 103.7 | 2.50× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 421.7 | 168.3 | 2.50× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 428.6 | 171.0 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,132.3 | 1,249.5 | 2.51× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,670.3 | 1,861.4 | 2.51× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.9 | 729.6 | 2.51× faster |
| degrees | 3 elements | 230.5 | 91.8 | 2.51× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,831.5 | 729.7 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,138.0 | 1,249.0 | 2.51× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,298.4 | 2,107.7 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,083.5 | 1,225.7 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 667.3 | 265.1 | 2.52× faster |
| isinf | 3 elements | 244.9 | 97.3 | 2.52× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,774.5 | 704.9 | 2.52× faster |
| deg2rad | 3 elements | 231.3 | 91.8 | 2.52× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,767.3 | 701.6 | 2.52× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,768.6 | 700.8 | 2.52× faster |
| isscalar | 3 elements | 470.5 | 186.2 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.1 | 224.4 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.1 | 701.1 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 225.3 | 2.53× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,202.9 | 12,729.8 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,712.9 | 3,444.0 | 2.53× faster |
| where(condition): 2d | 512 × 2 | 4,345.8 | 1,716.6 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,792.2 | 3,470.1 | 2.53× faster |
| Array method: readonly_view | 3 elements | 154.7 | 61.0 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,721.5 | 3,439.6 | 2.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.7 | 223.8 | 2.54× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,880.8 | 2,710.2 | 2.54× faster |
| isscalar | 1,024 elements | 469.2 | 184.8 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.2 | 221.7 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.4 | 223.6 | 2.54× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,885.4 | 2,707.5 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.3 | 224.9 | 2.54× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 28,941.8 | 11,375.0 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.6 | 221.4 | 2.55× faster |
| atleast 2d | 1,024 elements | 301.2 | 118.2 | 2.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,840.0 | 3,468.9 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.5 | 221.0 | 2.55× faster |
| Contour: readonly view | 36 × 2, float64 | 164.2 | 64.4 | 2.55× faster |
| Contour: readonly view | 100 × 2, float64 | 164.2 | 64.4 | 2.55× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,263.4 | 2,846.7 | 2.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 600.2 | 234.9 | 2.56× faster |
| Contour: readonly view | 1,000 × 2, float64 | 164.6 | 64.4 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,102.4 | 1,212.4 | 2.56× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 435,908.4 | 170,316.6 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.0 | 221.8 | 2.56× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 435,225.0 | 169,491.8 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,559.2 | 607.1 | 2.57× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,713.3 | 90,938.6 | 2.57× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,726.5 | 2,227.1 | 2.57× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,811.2 | 23,649.8 | 2.57× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,592.0 | 90,842.3 | 2.57× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 306.9 | 119.3 | 2.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,716.4 | 91,166.2 | 2.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,596.6 | 91,054.3 | 2.58× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 434,258.4 | 168,516.6 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 599.7 | 232.7 | 2.58× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,267.3 | 3,593.7 | 2.58× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 830.9 | 322.1 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 266,916.8 | 103,458.4 | 2.58× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,727.5 | 2,218.1 | 2.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 266,991.8 | 103,391.8 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 267,308.4 | 103,500.0 | 2.58× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 497.5 | 192.5 | 2.58× faster |
| Contour: fill rows | 40 × 2, float64 | 503.5 | 194.8 | 2.59× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 394,141.8 | 152,433.2 | 2.59× faster |
| bincount | 3 elements | 242.9 | 93.9 | 2.59× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 267,758.2 | 103,425.0 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.1 | 221.4 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 595.9 | 230.1 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.7 | 219.7 | 2.59× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,341.6 | 152,458.4 | 2.59× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,208.4 | 152,400.0 | 2.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 594.0 | 228.9 | 2.60× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 395,633.2 | 152,400.0 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 699.5 | 268.4 | 2.61× faster |
| atleast 2d | 3 elements | 304.4 | 116.7 | 2.61× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,817.3 | 696.1 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 595.2 | 227.7 | 2.61× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,275.2 | 487.7 | 2.61× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,369,733.4 | 523,858.4 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 451.2 | 172.5 | 2.62× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 305.5 | 116.8 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.3 | 175.8 | 2.62× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 714.9 | 272.7 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 700.2 | 267.1 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.9 | 221.2 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 704.8 | 268.7 | 2.62× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 327.3 | 124.8 | 2.62× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,773.4 | 676.2 | 2.62× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 339.4 | 129.4 | 2.62× faster |
| result type | 3 elements | 134.4 | 51.2 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 687.8 | 262.0 | 2.62× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,371,008.4 | 522,033.2 | 2.63× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,780.0 | 677.6 | 2.63× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 332.9 | 2.63× faster |
| result type | 1,024 elements | 134.7 | 51.2 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 697.8 | 265.3 | 2.63× faster |
| Arguments: full array fill | 8 × 3, float64 | 484.2 | 184.0 | 2.63× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 646.9 | 245.5 | 2.63× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,286.0 | 487.7 | 2.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,207.0 | 3,480.8 | 2.65× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,277.7 | 3,500.0 | 2.65× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 239,333.4 | 90,116.6 | 2.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,875.0 | 1,458.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.3 | 593.1 | 2.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,099.8 | 1,165.4 | 2.66× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 336.7 | 126.6 | 2.66× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 342.1 | 128.5 | 2.66× faster |
| integer operator.remainder | 3 elements, int64 | 264.4 | 99.3 | 2.66× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,753.5 | 3,659.7 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.1 | 312.6 | 2.67× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 335.4 | 125.8 | 2.67× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,274.3 | 3,479.2 | 2.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 922.1 | 345.5 | 2.67× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 333.1 | 124.8 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 718,916.6 | 269,083.4 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 358.7 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 715.5 | 267.6 | 2.67× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,822.6 | 681.6 | 2.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 924.6 | 345.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,792.0 | 1,417.0 | 2.68× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 334.6 | 125.0 | 2.68× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 330.4 | 123.4 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 721,033.2 | 269,325.0 | 2.68× faster |
| nonzero | 1,024 elements | 2,348.8 | 876.6 | 2.68× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 341.7 | 127.5 | 2.68× faster |
| arange | 3 elements | 258.9 | 96.2 | 2.69× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 335.6 | 124.7 | 2.69× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,882.0 | 1,440.4 | 2.70× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 338.0 | 125.4 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 746.6 | 276.7 | 2.70× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,036.0 | 2,607.3 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 184.6 | 68.4 | 2.70× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 331.5 | 122.7 | 2.70× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,744.7 | 645.9 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 715.8 | 265.0 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 719.1 | 266.0 | 2.70× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,281.2 | 6,020.9 | 2.70× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,458,616.6 | 539,183.4 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 735.5 | 271.8 | 2.71× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,060.0 | 2,608.7 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 664.2 | 245.3 | 2.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,458,366.8 | 538,358.4 | 2.71× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,296.9 | 6,015.6 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 675.1 | 248.9 | 2.71× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,909.9 | 1,440.8 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,920.7 | 2,180.7 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,921.1 | 2,180.7 | 2.72× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 205.4 | 75.5 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,335.4 | 1,225.3 | 2.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 224,919.3 | 82,580.9 | 2.72× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 205.7 | 75.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 690.1 | 253.3 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 719.4 | 263.8 | 2.73× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,281.3 | 2,669.8 | 2.73× faster |
| operator.floordiv | 3 elements | 269.1 | 98.7 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 679.0 | 248.7 | 2.73× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,651.7 | 604.8 | 2.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.4 | 75.2 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 680.3 | 249.0 | 2.73× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 96,555,840.4 | 35,341,263.8 | 2.73× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,296.5 | 2,669.8 | 2.73× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,739.6 | 3,559.0 | 2.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,465.0 | 3,457.8 | 2.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,467.3 | 3,457.5 | 2.74× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,322.9 | 9,974.0 | 2.74× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,755.1 | 640.6 | 2.74× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,343.7 | 9,979.1 | 2.74× faster |
| sqrt | 3 elements | 225.6 | 82.3 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,271.0 | 1,192.1 | 2.74× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,959.2 | 82,267.1 | 2.75× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 274,825.0 | 99,991.8 | 2.75× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,968.8 | 1,807.3 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 207.7 | 75.5 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.8 | 69.0 | 2.75× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,437.5 | 9,974.0 | 2.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,958.3 | 1,802.1 | 2.75× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,871.5 | 1,043.4 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.4 | 1,191.7 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 572.6 | 208.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 736.7 | 267.6 | 2.75× faster |
| integer positive | 3 elements, int64 | 226.9 | 82.4 | 2.75× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,427.1 | 9,958.3 | 2.75× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,752.5 | 636.2 | 2.75× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 274,525.0 | 99,658.4 | 2.75× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,770.9 | 642.5 | 2.76× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.4 | 643.6 | 2.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,994.8 | 8,340.2 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 232,030.7 | 84,091.1 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.4 | 220.7 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.4 | 220.7 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 683.1 | 247.4 | 2.76× faster |
| flip | 3 elements | 261.4 | 94.6 | 2.76× faster |
| take | 1,024 elements | 2,897.5 | 1,047.4 | 2.77× faster |
| flip | 1,024 elements | 261.7 | 94.6 | 2.77× faster |
| true divide | 3 elements | 250.6 | 90.6 | 2.77× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,945.5 | 83,811.9 | 2.77× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,302.1 | 3,361.1 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 565.8 | 204.3 | 2.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,642.1 | 82,180.5 | 2.77× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,773.5 | 640.0 | 2.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,822.8 | 82,188.5 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 565.1 | 203.8 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 223.3 | 2.77× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.4 | 640.3 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 719.2 | 259.1 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 576.5 | 207.7 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 575.7 | 207.4 | 2.78× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 26,993,888.8 | 9,720,486.2 | 2.78× faster |
| positive | 3 elements | 233.2 | 84.0 | 2.78× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,749.2 | 629.6 | 2.78× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 799.9 | 287.7 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 701.5 | 252.3 | 2.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,885.7 | 1,396.8 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 207.0 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 568.5 | 203.9 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 695.5 | 249.3 | 2.79× faster |
| Output reuse: square | 8 × 3, float64 | 207.5 | 74.4 | 2.79× faster |
| fmin.different | 3 elements | 256.4 | 91.9 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,604.2 | 4,875.0 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,604.2 | 4,875.0 | 2.79× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,604.3 | 4,875.0 | 2.79× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,567.6 | 4,859.4 | 2.79× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,614.6 | 4,875.0 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 591.0 | 211.6 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 705.9 | 252.6 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.8 | 221.0 | 2.80× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,572.9 | 4,854.1 | 2.80× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,161.7 | 81,950.9 | 2.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,682,700.0 | 601,233.2 | 2.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,570.3 | 81,946.1 | 2.80× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,604.1 | 4,854.1 | 2.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,437.5 | 1,583.0 | 2.80× faster |
| integer maximum | 3 elements, int64 | 251.8 | 89.8 | 2.80× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 841,533.2 | 300,016.8 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.3 | 224.0 | 2.81× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,604.1 | 4,849.0 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,682,175.0 | 599,550.0 | 2.81× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,915.9 | 1,395.6 | 2.81× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,759.6 | 627.1 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 726.4 | 258.6 | 2.81× faster |
| ix | 1,024 elements | 1,290.6 | 459.5 | 2.81× faster |
| integer minimum | 3 elements, int64 | 252.5 | 89.9 | 2.81× faster |
| diagonal | 32 × 32 | 392.0 | 139.5 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 576.8 | 205.2 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 576.5 | 205.1 | 2.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,760.0 | 625.8 | 2.81× faster |
| right shift | 3 elements | 253.4 | 90.1 | 2.81× faster |
| bitwise not | 3 elements | 229.9 | 81.7 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 971.4 | 345.0 | 2.82× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 1,969.2 | 699.2 | 2.82× faster |
| divide | 3 elements | 255.5 | 90.7 | 2.82× faster |
| subtract | 3 elements | 256.4 | 91.0 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,975.6 | 83,407.2 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 710.3 | 252.0 | 2.82× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,962.3 | 2,468.1 | 2.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,765.8 | 625.4 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 596.8 | 211.3 | 2.83× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 951.5 | 336.8 | 2.83× faster |
| diagonal | 1 × 3 | 390.7 | 138.2 | 2.83× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,241.3 | 83,210.9 | 2.83× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,752.9 | 620.0 | 2.83× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 231,715.0 | 81,918.4 | 2.83× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,767.9 | 625.0 | 2.83× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,985.8 | 2,469.0 | 2.83× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,754.6 | 619.6 | 2.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,895.2 | 8,786.9 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 719.9 | 253.9 | 2.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 588.9 | 207.7 | 2.84× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 849,241.6 | 299,458.4 | 2.84× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 231,995.4 | 81,805.6 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,476.9 | 1,225.9 | 2.84× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,758.7 | 620.0 | 2.84× faster |
| squeeze | 1 × 3 | 194.2 | 68.4 | 2.84× faster |
| Arguments: eye dtype | 512 × 3, int64 | 875.0 | 308.4 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 236.4 | 83.2 | 2.84× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,762.5 | 620.4 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,944.2 | 8,777.1 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 707.8 | 249.0 | 2.84× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 443,900.0 | 155,958.4 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 583.8 | 205.1 | 2.85× faster |
| invert | 3 elements | 232.8 | 81.7 | 2.85× faster |
| bitwise and | 3 elements | 255.4 | 89.7 | 2.85× faster |
| integer negative | 3 elements, int64 | 226.6 | 79.5 | 2.85× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,842.1 | 6,609.3 | 2.85× faster |
| logical or | 3 elements | 260.1 | 91.1 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,493.8 | 1,223.6 | 2.86× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 446,483.2 | 156,316.6 | 2.86× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 456,500.0 | 159,800.0 | 2.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 248.0 | 2.86× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,242.0 | 434.2 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 747.4 | 261.1 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,501.3 | 1,222.8 | 2.86× faster |
| minimum | 3 elements | 261.9 | 91.5 | 2.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 384.5 | 134.3 | 2.86× faster |
| bitwise invert | 3 elements | 234.2 | 81.8 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 710.0 | 247.7 | 2.87× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,317.4 | 808.5 | 2.87× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,231.2 | 4,266.7 | 2.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 714.2 | 249.0 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 228.5 | 79.6 | 2.87× faster |
| floor | 3 elements | 234.5 | 81.7 | 2.87× faster |
| maximum | 3 elements | 262.5 | 91.5 | 2.87× faster |
| left shift | 3 elements | 258.1 | 89.9 | 2.87× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 444,816.8 | 154,941.8 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,342.6 | 1,164.2 | 2.87× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 445,858.4 | 155,225.0 | 2.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 762.0 | 265.3 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 587.2 | 204.4 | 2.87× faster |
| Array method: prod | 3 elements | 459.8 | 160.0 | 2.87× faster |
| Output reuse: take | 512 × 3, float64 | 3,909.0 | 1,359.8 | 2.87× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 456,950.0 | 158,950.0 | 2.87× faster |
| logical not | 3 elements | 234.2 | 81.4 | 2.88× faster |
| sign | 3 elements | 235.9 | 82.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 715.5 | 248.7 | 2.88× faster |
| integer subtract | 3 elements, int64 | 252.3 | 87.7 | 2.88× faster |
| negative | 3 elements | 234.5 | 81.5 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,104.2 | 730.5 | 2.88× faster |
| integer multiply | 3 elements, int64 | 253.1 | 87.8 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,343.1 | 1,159.5 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,856.1 | 1,337.4 | 2.88× faster |
| integer add | 3 elements, int64 | 252.7 | 87.6 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 754.1 | 261.4 | 2.88× faster |
| bitwise or | 3 elements | 258.0 | 89.4 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,285.8 | 1,138.4 | 2.89× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,395.4 | 7,757.3 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,284.5 | 1,137.0 | 2.89× faster |
| logical xor | 3 elements | 260.9 | 90.3 | 2.89× faster |
| ceil | 3 elements | 236.1 | 81.7 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 715.0 | 247.4 | 2.89× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,419.2 | 7,753.5 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,968.9 | 41,133.1 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,291.3 | 1,137.0 | 2.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,871.1 | 1,337.2 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,362.0 | 470.2 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 740.4 | 255.5 | 2.90× faster |
| normalize | 1,024 elements | 1,462.1 | 504.5 | 2.90× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,103.1 | 41,047.9 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 717.4 | 247.2 | 2.90× faster |
| integer absolute | 3 elements, int64 | 228.5 | 78.7 | 2.90× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 385.2 | 132.7 | 2.90× faster |
| bitwise xor | 3 elements | 259.7 | 89.5 | 2.90× faster |
| diag | 32 elements | 912.9 | 314.4 | 2.90× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,876.7 | 990.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.1 | 196.9 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 767.9 | 264.3 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.9 | 225.4 | 2.91× faster |
| add | 3 elements | 261.2 | 89.9 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 768.6 | 264.3 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.1 | 225.6 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 228.9 | 78.7 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.9 | 225.1 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.2 | 193.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,362.7 | 467.6 | 2.91× faster |
| absolute | 3 elements | 236.6 | 81.1 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 257.2 | 2.92× faster |
| logical and | 3 elements | 265.8 | 91.1 | 2.92× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,664.3 | 19,426.7 | 2.92× faster |
| abs | 3 elements | 236.7 | 81.1 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,573.7 | 1,224.9 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 127,402.7 | 43,653.0 | 2.92× faster |
| integer abs | 3 elements, int64 | 229.8 | 78.7 | 2.92× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,281.3 | 9,338.5 | 2.92× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,296.9 | 9,343.8 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 196.9 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,135.3 | 730.1 | 2.92× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 127,361.0 | 43,541.7 | 2.93× faster |
| flatnonzero | 1,024 elements | 2,580.8 | 882.1 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,284.7 | 1,122.4 | 2.93× faster |
| Array method: min | 1,024 elements | 456.0 | 155.8 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 601.6 | 205.4 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.3 | 1,143.9 | 2.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,607.3 | 9,764.4 | 2.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,581.9 | 9,753.7 | 2.93× faster |
| multiply | 3 elements | 262.5 | 89.6 | 2.93× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 904.1 | 308.4 | 2.93× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,288.2 | 3,166.7 | 2.93× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,288.2 | 3,166.7 | 2.93× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,288.2 | 3,166.7 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.3 | 197.1 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.9 | 192.9 | 2.93× faster |
| Array method: astype | 1,024 elements | 640.6 | 218.3 | 2.93× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,277.8 | 3,159.7 | 2.94× faster |
| floor divide | 1,024 elements | 5,056.0 | 1,721.5 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 756.8 | 257.7 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,593.4 | 1,223.3 | 2.94× faster |
| Array method: max | 1,024 elements | 455.7 | 155.1 | 2.94× faster |
| ix | 3 elements | 1,290.3 | 438.9 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 703.8 | 239.3 | 2.94× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,782.1 | 605.4 | 2.94× faster |
| fliplr | 1,024 elements | 230.0 | 78.1 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 658.7 | 223.6 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.6 | 194.0 | 2.95× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,781.7 | 604.6 | 2.95× faster |
| sign | 1,024 elements | 975.3 | 330.9 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.0 | 192.7 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.6 | 196.6 | 2.95× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,767.9 | 599.6 | 2.95× faster |
| bool | scalar 1,024 | 165.6 | 56.1 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.5 | 193.4 | 2.95× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,400.0 | 813.5 | 2.95× faster |
| bool | scalar 3 | 166.4 | 56.4 | 2.95× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,787.5 | 605.4 | 2.95× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,765.8 | 597.9 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.1 | 193.0 | 2.95× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 600.9 | 203.5 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.0 | 192.9 | 2.96× faster |
| fliplr | 3 elements | 230.9 | 78.1 | 2.96× faster |
| Arguments: full dtype | 512 × 3, int64 | 837.5 | 283.3 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.0 | 221.2 | 2.96× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 264,400.0 | 89,416.6 | 2.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,556.7 | 4,245.8 | 2.96× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,788.3 | 604.6 | 2.96× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,775.0 | 600.0 | 2.96× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.0 | 223.6 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.6 | 220.7 | 2.96× faster |
| Output reuse: radians | 8 × 3, float64 | 223.7 | 75.5 | 2.96× faster |
| divmod | 3 elements | 610.8 | 206.1 | 2.96× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,781.7 | 600.8 | 2.97× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,777.1 | 599.2 | 2.97× faster |
| copysign | 1,024 elements | 711.2 | 239.6 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 695.2 | 234.1 | 2.97× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,781.2 | 599.6 | 2.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,395.6 | 1,479.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.6 | 192.9 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 612.0 | 205.7 | 2.97× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,774.2 | 595.4 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.8 | 1,123.7 | 2.98× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,786.3 | 598.8 | 2.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,225.8 | 4,431.9 | 2.98× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,463.8 | 36,339.1 | 2.98× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 547.9 | 2.98× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,754.4 | 587.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 714.7 | 239.4 | 2.99× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,457.9 | 36,328.3 | 2.99× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,787.9 | 598.7 | 2.99× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,648.5 | 2,561.0 | 2.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 325.1 | 108.9 | 2.99× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,773.3 | 593.3 | 2.99× faster |
| in-place bitwise and | 1,024 elements | 625.2 | 209.1 | 2.99× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,174.5 | 36,173.3 | 2.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,291.0 | 4,444.4 | 2.99× faster |
| Array method: sum | 1,024 elements | 557.2 | 186.2 | 2.99× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,759.5 | 587.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 719.4 | 240.2 | 2.99× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,367.5 | 36,162.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.6 | 225.1 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.2 | 208.5 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.5 | 225.3 | 3.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,874.1 | 1,291.7 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.9 | 221.7 | 3.00× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,786.7 | 595.4 | 3.00× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,132.6 | 6,375.0 | 3.00× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,753.2 | 16,907.3 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 710.4 | 236.7 | 3.00× faster |
| in-place left shift | 1,024 elements | 624.9 | 208.2 | 3.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,369.9 | 9,114.7 | 3.00× faster |
| in-place add | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| in-place subtract | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,683.8 | 2,557.5 | 3.00× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,453.1 | 9,135.5 | 3.01× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,349.0 | 9,099.0 | 3.01× faster |
| in-place bitwise xor | 1,024 elements | 625.2 | 207.9 | 3.01× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,774.2 | 3,250.0 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,516.4 | 1,168.9 | 3.01× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,121.3 | 6,356.1 | 3.01× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,484.4 | 9,135.4 | 3.01× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 205.4 | 3.01× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,679.2 | 1,887.5 | 3.01× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,770.8 | 3,246.6 | 3.01× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.2 | 74.2 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,392.4 | 2,785.5 | 3.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,327.6 | 1,433.5 | 3.02× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 1,143.7 | 3.02× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,790.0 | 592.5 | 3.02× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,899.5 | 1,290.3 | 3.02× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,363.4 | 1,773.7 | 3.02× faster |
| remainder | 1,024 elements | 5,187.1 | 1,713.5 | 3.03× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,041.7 | 8,932.3 | 3.03× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 618.2 | 204.1 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,441.2 | 1,135.4 | 3.03× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,876.7 | 947.9 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 745.9 | 245.6 | 3.04× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,227.1 | 4,354.1 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.2 | 1,102.9 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 441.8 | 145.3 | 3.04× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,825.0 | 929.2 | 3.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,125.0 | 8,916.6 | 3.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,818.4 | 926.5 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,818.0 | 925.9 | 3.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,093.8 | 8,901.1 | 3.04× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,717.9 | 1,220.8 | 3.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,718.1 | 1,220.8 | 3.05× faster |
| mod | 1,024 elements | 5,212.2 | 1,711.4 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 738.6 | 242.2 | 3.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,719.2 | 1,219.5 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,465.0 | 2,772.1 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 595.8 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 640.0 | 209.3 | 3.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 408.4 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 235.9 | 77.1 | 3.06× faster |
| round.decimals | 3 elements | 1,405.1 | 458.9 | 3.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,958.3 | 3,247.9 | 3.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 640.3 | 208.8 | 3.07× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,986.1 | 1,625.8 | 3.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,748.4 | 1,220.5 | 3.07× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,304.6 | 749.9 | 3.07× faster |
| hstack | 1,024 elements | 1,149.1 | 373.7 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 761.2 | 247.6 | 3.07× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,489.8 | 809.6 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.8 | 224.1 | 3.08× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,733.2 | 562.9 | 3.08× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,876.7 | 934.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 724.1 | 235.0 | 3.08× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,741.2 | 564.3 | 3.09× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,466.5 | 2,419.2 | 3.09× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,991.0 | 1,616.5 | 3.09× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,483.3 | 1,772.6 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,896.0 | 4,166.0 | 3.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 604.1 | 195.0 | 3.10× faster |
| 3D vector negation | pre-existing rows | 239.8 | 77.4 | 3.10× faster |
| vstack | 1,024 elements | 1,445.6 | 466.4 | 3.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 956.2 | 308.4 | 3.10× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,491.0 | 2,414.0 | 3.10× faster |
| broadcast arrays | 1,024 elements | 730.4 | 235.2 | 3.11× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,379.5 | 765.4 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 313.6 | 100.8 | 3.11× faster |
| Arguments: ones dtype | 512 × 3, int64 | 823.0 | 264.6 | 3.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 646.2 | 207.7 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,334.1 | 750.2 | 3.11× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,228.4 | 1,037.4 | 3.11× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,440.4 | 98,131.7 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 773.8 | 248.5 | 3.11× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,811.9 | 4,113.6 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 725.0 | 3.12× faster |
| 3D vector component-wise division | pre-existing rows | 262.2 | 84.1 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.2 | 708.0 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 691.6 | 221.7 | 3.12× faster |
| frombuffer.offset | 3 elements | 314.4 | 100.7 | 3.12× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,981.7 | 1,596.0 | 3.12× faster |
| operator.divmod | 3 elements | 608.9 | 194.9 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 691.1 | 221.2 | 3.12× faster |
| Arguments: repeat counts | 8 × 3, float64 | 557.9 | 178.5 | 3.12× faster |
| 2D vector component-wise division | pre-existing rows | 260.9 | 83.5 | 3.13× faster |
| 2D vector unary plus | pre-existing rows | 237.8 | 76.0 | 3.13× faster |
| random.uniform | 1,024 elements | 5,094.9 | 1,628.7 | 3.13× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 305,099.4 | 97,435.0 | 3.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,685.6 | 2,773.8 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,834.6 | 96,685.4 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 240.2 | 76.7 | 3.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,681.6 | 2,771.2 | 3.13× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 577.6 | 184.2 | 3.14× faster |
| integer operator.positive | 3 elements, int64 | 238.5 | 76.0 | 3.14× faster |
| around.decimals | 3 elements | 1,395.2 | 444.6 | 3.14× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.9 | 595.8 | 3.14× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,527.1 | 1,122.9 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 239.2 | 76.1 | 3.14× faster |
| random.rand | 3 elements | 359.0 | 114.2 | 3.14× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,002.3 | 1,588.9 | 3.15× faster |
| 2D vector negation | pre-existing rows | 240.2 | 76.3 | 3.15× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 780.3 | 247.4 | 3.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,125.0 | 8,597.3 | 3.16× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 429.7 | 136.1 | 3.16× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 780.8 | 247.2 | 3.16× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,720.3 | 1,175.6 | 3.16× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,333.1 | 421.3 | 3.16× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,705.7 | 854.7 | 3.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,041.6 | 8,541.7 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,374.9 | 749.9 | 3.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,650.8 | 1,152.8 | 3.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 202.9 | 64.1 | 3.17× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,943.2 | 2,191.1 | 3.17× faster |
| 2D vector subtraction | pre-existing rows | 265.5 | 83.8 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,562.1 | 4,908.7 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,319.3 | 8,610.9 | 3.17× faster |
| broadcast arrays | 3 elements | 737.7 | 232.5 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,277.7 | 8,597.0 | 3.17× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,564.3 | 807.7 | 3.17× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,630.3 | 41,142.1 | 3.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,660.0 | 1,152.7 | 3.18× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,599.4 | 4,911.0 | 3.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,138.7 | 8,541.6 | 3.18× faster |
| operator.right shift | 3 elements | 266.5 | 83.9 | 3.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,153.0 | 8,541.7 | 3.18× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 307,370.8 | 96,667.1 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,853.9 | 4,042.2 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,630.7 | 41,079.2 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,208.4 | 8,555.7 | 3.18× faster |
| integer operator.absolute | 3 elements, int64 | 240.3 | 75.6 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,916.9 | 916.9 | 3.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 661.8 | 208.0 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 265.7 | 83.4 | 3.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,325.6 | 416.4 | 3.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,109.0 | 662.2 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 667.1 | 3.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,180.6 | 8,527.7 | 3.19× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,867.7 | 585.5 | 3.19× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,677.1 | 3,345.9 | 3.19× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,679.1 | 3,345.9 | 3.19× faster |
| operator.left shift | 3 elements | 266.5 | 83.3 | 3.20× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,873.3 | 585.1 | 3.20× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,693.2 | 1,152.8 | 3.20× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,564.5 | 800.0 | 3.21× faster |
| linalg.norm | 1,024 elements | 821.3 | 256.2 | 3.21× faster |
| integer operator.subtract | 3 elements, int64 | 267.1 | 83.3 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 668.1 | 208.3 | 3.21× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,852.2 | 577.3 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 197.3 | 3.21× faster |
| Output reuse: clip | 512 × 3, float64 | 2,165.9 | 674.4 | 3.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,110.8 | 656.8 | 3.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.5 | 83.5 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.9 | 197.4 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.6 | 197.9 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 79,458.3 | 24,694.3 | 3.22× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 669.4 | 208.0 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 79,666.7 | 24,750.0 | 3.22× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,609.3 | 3,295.2 | 3.22× faster |
| Output reuse: rint | 8 × 3, float64 | 202.6 | 62.9 | 3.22× faster |
| 2D vector addition | pre-existing rows | 271.1 | 84.2 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 79,444.7 | 24,666.7 | 3.22× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,058.3 | 328.5 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 79,638.9 | 24,722.3 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 79,513.7 | 24,680.4 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,514.0 | 24,680.4 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 79,569.3 | 24,694.3 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 79,541.7 | 24,680.7 | 3.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,162.5 | 670.9 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 176.9 | 3.22× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,623.1 | 3,295.3 | 3.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.5 | 193.4 | 3.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,150.0 | 666.7 | 3.22× faster |
| sort | 3 elements, non-monotonic | 522.5 | 162.0 | 3.23× faster |
| integer equal | 3 elements, int64 | 255.3 | 79.1 | 3.23× faster |
| less equal | 3 elements | 262.8 | 81.4 | 3.23× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 542.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,187.5 | 4,084.0 | 3.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.3 | 83.4 | 3.23× faster |
| integer not equal | 3 elements, int64 | 255.4 | 79.1 | 3.23× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.7 | 83.5 | 3.23× faster |
| integer divmod | 3 elements, int64 | 597.2 | 184.8 | 3.23× faster |
| integer less | 3 elements, int64 | 257.4 | 79.7 | 3.23× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 79.5 | 3.23× faster |
| 3D vector addition | pre-existing rows | 271.4 | 84.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,207.9 | 4,084.1 | 3.23× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 20,945.9 | 6,474.2 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 570.8 | 176.4 | 3.24× faster |
| operator.xor | 3 elements | 268.6 | 83.0 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 572.1 | 176.8 | 3.24× faster |
| integer greater | 3 elements, int64 | 257.5 | 79.6 | 3.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 176.1 | 3.24× faster |
| integer operator.multiply | 3 elements, int64 | 270.1 | 83.3 | 3.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 392.1 | 120.8 | 3.24× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 139,458.3 | 42,972.3 | 3.25× faster |
| greater | 3 elements | 266.3 | 82.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 573.9 | 176.8 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 667.1 | 3.25× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,092.4 | 4,339.3 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.6 | 176.6 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 667.1 | 3.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.7 | 62.4 | 3.25× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,384.6 | 734.0 | 3.25× faster |
| greater equal | 3 elements | 266.7 | 82.1 | 3.25× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,386.5 | 734.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 833.0 | 3.25× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.1 | 64.3 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 661.8 | 203.5 | 3.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,319.7 | 43,125.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,167.1 | 666.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 670.6 | 206.1 | 3.25× faster |
| less | 3 elements | 264.9 | 81.4 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.3 | 83.3 | 3.26× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 83.1 | 3.26× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,823.1 | 866.7 | 3.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 663.4 | 203.6 | 3.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,112.4 | 1,261.6 | 3.26× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 139,944.6 | 42,930.6 | 3.26× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,833.1 | 869.0 | 3.26× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 20,851.8 | 6,393.2 | 3.26× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,771.5 | 543.1 | 3.26× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,375.6 | 728.2 | 3.26× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,380.1 | 729.5 | 3.26× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,378.8 | 728.8 | 3.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,334.8 | 1,940.4 | 3.26× faster |
| copy | 3 elements | 277.2 | 84.9 | 3.26× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,125.0 | 42,916.7 | 3.27× faster |
| integer less equal | 3 elements, int64 | 257.7 | 78.9 | 3.27× faster |
| not equal | 3 elements | 266.4 | 81.5 | 3.27× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,399.4 | 733.3 | 3.27× faster |
| Output reuse: round | 512 × 3, float64 | 743.1 | 227.1 | 3.27× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,674.3 | 511.4 | 3.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 579.4 | 176.9 | 3.28× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,403.2 | 733.3 | 3.28× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,458.9 | 749.9 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,208.0 | 3,417.0 | 3.28× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,333.0 | 1,625.2 | 3.28× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,385.2 | 726.3 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 192.9 | 3.28× faster |
| cumprod | 1,024 elements | 4,389.7 | 1,335.7 | 3.29× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,697.9 | 1,125.0 | 3.29× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,379.5 | 723.7 | 3.29× faster |
| equal | 3 elements | 267.6 | 81.4 | 3.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.1 | 709.0 | 3.29× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.9 | 63.8 | 3.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 192.4 | 3.29× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,351.7 | 1,928.8 | 3.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 708.0 | 3.29× faster |
| Output reuse: sign | 8 × 3, float64 | 217.0 | 65.8 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.4 | 180.0 | 3.30× faster |
| positive | 1,024 elements | 630.2 | 191.1 | 3.30× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,850.1 | 561.0 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 584.3 | 177.1 | 3.30× faster |
| Contour: column slice add | 40 × 2, float64 | 574.8 | 174.2 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 832.8 | 3.30× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,478.6 | 750.4 | 3.30× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.4 | 64.0 | 3.30× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,850.1 | 559.7 | 3.31× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 448.1 | 135.5 | 3.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,637.0 | 3,214.3 | 3.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 679.0 | 205.1 | 3.31× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,026.0 | 1,215.3 | 3.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 674.0 | 203.4 | 3.31× faster |
| Arguments: diag offset | 512 × 3, float64 | 593.7 | 179.2 | 3.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,637.0 | 3,208.4 | 3.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,237.1 | 41,077.7 | 3.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 596.0 | 179.7 | 3.32× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,005.2 | 1,206.6 | 3.32× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,246.7 | 41,039.5 | 3.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 678.7 | 204.4 | 3.32× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,375.0 | 6,136.4 | 3.32× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,422.4 | 729.5 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 200.0 | 3.32× faster |
| Output reuse: positive | 8 × 3, float64 | 209.8 | 63.1 | 3.32× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,647.5 | 495.6 | 3.32× faster |
| Output reuse: invert | 8 × 3, int64 | 203.8 | 61.2 | 3.33× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,392.1 | 6,428.2 | 3.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,702.4 | 3,214.3 | 3.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 10,863.1 | 3,261.9 | 3.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,916.9 | 875.0 | 3.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,875.0 | 3,262.0 | 3.33× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,503.8 | 6,147.7 | 3.34× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,702.4 | 3,208.3 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 13,897.9 | 4,165.8 | 3.34× faster |
| array | 1,024 elements | 20,026.3 | 5,998.1 | 3.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,755.8 | 3,220.1 | 3.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,006.5 | 600.6 | 3.34× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,530.4 | 6,144.0 | 3.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 591.8 | 177.1 | 3.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,750.0 | 3,214.3 | 3.34× faster |
| rollaxis | 16 × 64 | 405.9 | 121.4 | 3.35× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 41,958.3 | 12,541.7 | 3.35× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,660.6 | 496.0 | 3.35× faster |
| Output reuse: floor | 8 × 3, float64 | 208.5 | 62.3 | 3.35× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,777.9 | 4,115.4 | 3.35× faster |
| rollaxis | 1 × 3 | 405.3 | 121.0 | 3.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,526.5 | 6,121.3 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,374.9 | 708.0 | 3.35× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,078.1 | 1,215.3 | 3.36× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,297.1 | 1,577.5 | 3.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.5 | 62.1 | 3.36× faster |
| Output reuse: ceil | 8 × 3, float64 | 208.6 | 62.1 | 3.36× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,085.1 | 1,215.2 | 3.36× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.2 | 1,325.0 | 3.36× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 437.2 | 130.0 | 3.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 597.7 | 177.4 | 3.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 693.5 | 205.4 | 3.38× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 354,650.0 | 105,025.0 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,541.5 | 3,416.9 | 3.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.1 | 666.0 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,124.9 | 3,290.9 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 812.5 | 3.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,875.0 | 2,916.4 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 22,911.4 | 6,765.6 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 22,974.0 | 6,781.3 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,093.7 | 6,812.5 | 3.39× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,658.3 | 3,437.5 | 3.39× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,664.6 | 3,437.5 | 3.39× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 21,691.9 | 6,390.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 22,885.4 | 6,739.6 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 22,994.8 | 6,770.9 | 3.40× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,104.1 | 619.5 | 3.40× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,941.0 | 1,159.7 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 22,947.9 | 6,744.8 | 3.40× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,870.7 | 549.8 | 3.40× faster |
| Arguments: diag offset | 8 × 3, float64 | 577.7 | 169.8 | 3.40× faster |
| Output reuse: abs | 8 × 3, float64 | 205.9 | 60.5 | 3.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 446.7 | 131.2 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 709.0 | 3.41× faster |
| Arguments: full like dtype | 512 × 3, int64 | 966.7 | 283.4 | 3.41× faster |
| trace | 32 × 32 | 677.1 | 198.3 | 3.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,171.9 | 6,786.4 | 3.41× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,029.2 | 2,058.3 | 3.42× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,557.1 | 748.4 | 3.42× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 447.6 | 130.9 | 3.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 198.7 | 3.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,130.1 | 6,760.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 67,055.4 | 19,597.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 67,291.7 | 19,653.0 | 3.42× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.0 | 181.6 | 3.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,051.6 | 1,182.5 | 3.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 465.5 | 135.8 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,468.3 | 1,595.2 | 3.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,053.6 | 1,182.5 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 875.0 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,083.3 | 19,541.6 | 3.43× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 41,958.3 | 12,222.0 | 3.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,874.9 | 2,875.0 | 3.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.0 | 197.6 | 3.44× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,462.3 | 1,589.3 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 67,361.3 | 19,597.4 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 3,333.6 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,236.3 | 19,541.6 | 3.44× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 630,697.9 | 183,279.8 | 3.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 197.8 | 3.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 196.9 | 3.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,026.3 | 1,460.5 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,416.7 | 19,583.4 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,278.0 | 19,541.7 | 3.44× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,486.1 | 1,593.2 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 67,152.6 | 19,500.0 | 3.44× faster |
| Output reuse: negative | 8 × 3, float64 | 207.7 | 60.3 | 3.44× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,105.1 | 611.2 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.5 | 197.3 | 3.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,623.3 | 1,920.6 | 3.45× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,476.2 | 1,587.3 | 3.45× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,498.1 | 1,593.2 | 3.45× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,994.2 | 1,446.6 | 3.45× faster |
| trace | 1 × 3 | 679.1 | 196.7 | 3.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,636.5 | 1,921.5 | 3.45× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,504.0 | 1,593.2 | 3.45× faster |
| clip | 1,024 elements | 1,873.4 | 542.2 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,707.5 | 2,807.9 | 3.46× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 654.0 | 189.1 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| integer operator.greater equal | 3 elements, int64 | 270.6 | 78.2 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 770.6 | 3.46× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,651.6 | 477.3 | 3.46× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.0 | 65.3 | 3.46× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,060.7 | 1,462.0 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,093.3 | 1,182.5 | 3.46× faster |
| integer operator.equal | 3 elements, int64 | 268.6 | 77.5 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,119.1 | 1,188.5 | 3.47× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,504.0 | 1,587.3 | 3.47× faster |
| diff | 1,024 elements | 1,316.5 | 379.5 | 3.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 617.0 | 177.7 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 792.1 | 3.47× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 274,591.6 | 79,083.2 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.1 | 319.7 | 3.47× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,506.0 | 1,585.3 | 3.47× faster |
| integer operator.greater | 3 elements, int64 | 271.5 | 78.2 | 3.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,228.2 | 1,216.3 | 3.48× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 274,933.2 | 79,083.4 | 3.48× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.9 | 177.4 | 3.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,121.0 | 1,184.5 | 3.48× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 282,466.6 | 81,150.0 | 3.48× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,012.5 | 3,450.0 | 3.48× faster |
| integer operator.not equal | 3 elements, int64 | 270.0 | 77.5 | 3.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,170.6 | 623.4 | 3.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 176.8 | 3.48× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 178.6 | 3.48× faster |
| Output reuse: floor divide | 8 × 3, float64 | 484.6 | 139.1 | 3.48× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,693.7 | 772.9 | 3.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 177.7 | 3.49× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,361.4 | 6,125.0 | 3.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,249.9 | 2,937.5 | 3.49× faster |
| integer operator.less | 3 elements, int64 | 270.7 | 77.5 | 3.49× faster |
| less | 1,024 elements | 669.0 | 191.5 | 3.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.2 | 194.0 | 3.50× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,232.1 | 1,210.3 | 3.50× faster |
| diag | 3 elements | 651.7 | 186.2 | 3.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 220.9 | 63.1 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 620.0 | 177.1 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,618.9 | 2,461.4 | 3.50× faster |
| integer operator.less equal | 3 elements, int64 | 272.1 | 77.7 | 3.50× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 574,609.3 | 163,969.5 | 3.50× faster |
| less equal | 1,024 elements | 670.0 | 190.9 | 3.51× faster |
| greater | 1,024 elements | 672.8 | 191.7 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 854.5 | 3.51× faster |
| not equal | 1,024 elements | 672.3 | 191.3 | 3.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,158.7 | 1,182.5 | 3.52× faster |
| Output reuse: all | 512 × 3, float64 | 4,436.0 | 1,260.7 | 3.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,665.8 | 1,891.2 | 3.52× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,856.7 | 810.0 | 3.53× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,848.3 | 807.5 | 3.53× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,361.0 | 6,055.7 | 3.53× faster |
| greater equal | 1,024 elements | 674.9 | 191.3 | 3.53× faster |
| Array method: max | 3 elements | 363.2 | 102.8 | 3.53× faster |
| Array method: min | 3 elements | 364.2 | 103.0 | 3.54× faster |
| equal | 1,024 elements | 674.8 | 190.7 | 3.54× faster |
| Arguments: interp boundaries | 8 elements | 909.2 | 256.9 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.9 | 541.4 | 3.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,699.1 | 479.8 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,133,508.4 | 601,708.4 | 3.55× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,876.7 | 810.0 | 3.55× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,844.5 | 519.3 | 3.55× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,768.9 | 2,750.0 | 3.55× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,852.7 | 521.1 | 3.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,131,725.0 | 599,291.8 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 8,994.0 | 2,523.8 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,192.4 | 2,579.3 | 3.56× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,856.1 | 520.6 | 3.57× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,856.1 | 520.6 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,052.0 | 6,463.6 | 3.57× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,784.1 | 2,742.5 | 3.57× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,784.1 | 2,742.4 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 22,973.9 | 6,437.5 | 3.57× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,027.1 | 1,408.6 | 3.57× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,750.0 | 2,731.0 | 3.57× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,690.9 | 2,430.9 | 3.58× faster |
| Arguments: take clip | 8 × 3, float64 | 692.8 | 193.8 | 3.58× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,738.6 | 2,723.4 | 3.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,025.8 | 2,523.8 | 3.58× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,030.7 | 1,406.4 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,063.5 | 2,533.7 | 3.58× faster |
| isclose | 1,024 elements | 9,579.8 | 2,677.9 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 22,947.9 | 6,411.5 | 3.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,292.0 | 2,875.0 | 3.58× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,791.6 | 2,734.9 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,228.2 | 2,575.4 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,104.3 | 6,447.9 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,036.4 | 6,427.1 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 22,963.5 | 6,406.2 | 3.58× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,780.3 | 2,727.3 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 22,979.1 | 6,406.2 | 3.59× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,266.7 | 1,746.7 | 3.59× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,257.3 | 1,744.0 | 3.59× faster |
| Contour: assign row | 40 × 2, float64 | 169.0 | 47.1 | 3.59× faster |
| logical xor | 1,024 elements | 972.9 | 271.1 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.0 | 145.1 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,097.2 | 2,533.7 | 3.59× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,780.3 | 2,723.5 | 3.59× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,557.0 | 712.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,377.9 | 661.1 | 3.60× faster |
| where | 3 elements | 511.7 | 142.1 | 3.60× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,859.1 | 516.3 | 3.60× faster |
| flatnonzero | 3 elements | 572.4 | 159.0 | 3.60× faster |
| repeat | 1,024 elements | 1,230.2 | 341.5 | 3.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 262.5 | 3.60× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,549.7 | 707.6 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 10,071.5 | 2,791.3 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,111.0 | 18,597.3 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,101.2 | 2,521.9 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,123.0 | 2,527.8 | 3.61× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,856.5 | 514.2 | 3.61× faster |
| in-place mod | 1,024 elements | 1,958.0 | 542.0 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,218.7 | 6,427.1 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,398.1 | 940.4 | 3.61× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 964,116.8 | 266,708.2 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,404.5 | 941.7 | 3.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,562.4 | 708.5 | 3.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 10,107.1 | 2,792.0 | 3.62× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,226.9 | 890.8 | 3.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,389.8 | 935.3 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,250.0 | 18,541.6 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,402.7 | 18,583.3 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 67,263.7 | 18,527.7 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 67,125.0 | 18,486.1 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,444.4 | 18,569.3 | 3.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 67,250.0 | 18,500.0 | 3.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,392.3 | 932.7 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 67,264.0 | 18,458.3 | 3.64× faster |
| full | 1,024 elements | 642.6 | 176.1 | 3.65× faster |
| ones | 1,024 elements | 701.8 | 192.1 | 3.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 241.7 | 3.65× faster |
| intp | scalar 3 | 201.1 | 55.0 | 3.66× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,160.4 | 2,775.5 | 3.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,574.4 | 976.3 | 3.66× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,951.5 | 4,895.8 | 3.67× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,930.5 | 4,889.0 | 3.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,822.5 | 9,766.5 | 3.67× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 458.9 | 125.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 458.9 | 125.0 | 3.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,578.8 | 975.0 | 3.67× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,773.7 | 4,296.3 | 3.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,811.0 | 9,752.3 | 3.67× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 459.1 | 125.0 | 3.67× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,851.3 | 776.4 | 3.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.1 | 266.6 | 3.67× faster |
| Array method: sum | 3 elements | 368.1 | 100.2 | 3.67× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 17,916.7 | 4,875.0 | 3.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,470.5 | 944.2 | 3.68× faster |
| int64 | scalar 1,024 | 202.9 | 55.2 | 3.68× faster |
| in-place add | 3 elements | 459.1 | 124.8 | 3.68× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 17,993.2 | 4,888.8 | 3.68× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,000.0 | 4,889.0 | 3.68× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 17,951.5 | 4,875.0 | 3.68× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 17,951.5 | 4,875.0 | 3.68× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 50,304.9 | 13,639.4 | 3.69× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 17,965.2 | 4,868.0 | 3.69× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,565.4 | 966.0 | 3.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,485.3 | 944.2 | 3.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,494.2 | 945.5 | 3.70× faster |
| int64 | scalar 3 | 204.1 | 55.2 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,388.8 | 2,809.7 | 3.70× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| intp | scalar 1,024 | 203.4 | 55.0 | 3.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,460.3 | 934.6 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,624.9 | 709.0 | 3.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,573.1 | 964.7 | 3.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,464.1 | 935.3 | 3.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,495.5 | 943.6 | 3.70× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,056.3 | 1,363.3 | 3.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,833.5 | 3,458.9 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.3 | 133.5 | 3.72× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,056.3 | 1,360.4 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.0 | 143.0 | 3.72× faster |
| eye | 32 × 32 | 972.0 | 261.1 | 3.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,875.0 | 3,458.5 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,792.1 | 749.9 | 3.72× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,887.2 | 1,312.5 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,485.8 | 2,815.6 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.8 | 144.7 | 3.72× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,885.4 | 1,310.8 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 744.7 | 199.7 | 3.73× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,888.9 | 1,310.7 | 3.73× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,927.1 | 1,320.9 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.4 | 709.1 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,489.8 | 935.3 | 3.73× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,747.9 | 1,004.2 | 3.73× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,887.1 | 1,309.0 | 3.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,225.4 | 596.0 | 3.73× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,876.7 | 1,305.5 | 3.74× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,752.1 | 1,004.2 | 3.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,088.5 | 1,361.8 | 3.74× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,085.4 | 290.4 | 3.74× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 901.1 | 241.0 | 3.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,490.4 | 933.3 | 3.74× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 966.7 | 258.3 | 3.74× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,883.7 | 1,303.8 | 3.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,103.1 | 1,361.8 | 3.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 356.5 | 95.1 | 3.75× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,888.9 | 1,303.8 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.1 | 140.9 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,584.1 | 2,818.7 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.4 | 142.2 | 3.76× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.6 | 143.3 | 3.76× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,897.5 | 1,302.1 | 3.76× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 588.3 | 156.2 | 3.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 266.6 | 3.77× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,538.7 | 673.2 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 777.8 | 206.3 | 3.77× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,825.9 | 4,459.6 | 3.77× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,820.8 | 4,456.6 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 802.1 | 212.5 | 3.77× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,097.7 | 290.6 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.1 | 749.9 | 3.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,417.0 | 1,166.9 | 3.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 709.2 | 187.3 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 901.0 | 238.0 | 3.79× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,014.0 | 4,756.8 | 3.79× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,538.0 | 669.6 | 3.79× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,076.5 | 4,764.0 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 17,979.2 | 4,736.2 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.9 | 417.0 | 3.80× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,069.5 | 4,757.0 | 3.80× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,097.1 | 4,763.8 | 3.80× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,020.8 | 4,743.2 | 3.80× faster |
| mean: empty rows | 10,000 elements | 6,292.7 | 1,655.1 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.2 | 416.5 | 3.80× faster |
| unique | 1,024 elements | 13,342.5 | 3,508.1 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.3 | 133.9 | 3.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,166.9 | 3,458.5 | 3.81× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,464.4 | 384.5 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 428.1 | 112.3 | 3.81× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,062.5 | 4,736.2 | 3.81× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,062.5 | 4,736.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.0 | 132.4 | 3.81× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.1 | 93.5 | 3.82× faster |
| Output reuse: take | 8 × 3, float64 | 984.2 | 257.6 | 3.82× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,873.4 | 1,799.0 | 3.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.5 | 180.3 | 3.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,229.6 | 3,458.0 | 3.83× faster |
| Arguments: interp period | 512 elements | 9,391.7 | 2,454.2 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.3 | 140.6 | 3.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.2 | 180.5 | 3.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.7 | 180.3 | 3.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 695.2 | 181.0 | 3.84× faster |
| round | 1,024 elements | 757.9 | 197.3 | 3.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,894.8 | 4,917.3 | 3.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,238.4 | 582.5 | 3.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.2 | 180.7 | 3.85× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 428.4 | 111.3 | 3.85× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 428.4 | 111.3 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 538.4 | 139.8 | 3.85× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 695.1 | 180.3 | 3.85× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,081.0 | 1,577.3 | 3.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,499.9 | 1,166.9 | 3.86× faster |
| 2D vector cross product | pre-existing rows | 294.5 | 76.3 | 3.86× faster |
| logical or | 1,024 elements | 1,052.8 | 272.5 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.7 | 133.2 | 3.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 358.6 | 92.8 | 3.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 427.7 | 110.7 | 3.86× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 427.7 | 110.7 | 3.86× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,991.0 | 4,910.8 | 3.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 669.6 | 172.9 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.6 | 131.5 | 3.87× faster |
| Output reuse: minimum | 8 × 3, float64 | 359.8 | 92.8 | 3.88× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,871.9 | 4,348.4 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 427.1 | 110.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,765.9 | 969.6 | 3.88× faster |
| logical and | 1,024 elements | 1,052.9 | 271.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 519.2 | 133.5 | 3.89× faster |
| Contour: add row in-place | 31 × 3, float64 | 644.0 | 165.4 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,082.9 | 791.9 | 3.89× faster |
| interp | 3 elements | 515.3 | 132.0 | 3.90× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 2,935.3 | 750.3 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 616.2 | 157.5 | 3.91× faster |
| allclose | 1,024 elements | 10,706.7 | 2,735.9 | 3.91× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,141.7 | 1,058.3 | 3.91× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,867.2 | 732.6 | 3.91× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,051.1 | 268.3 | 3.92× faster |
| logical not | 1,024 elements | 635.2 | 162.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.9 | 132.0 | 3.92× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,869.8 | 730.9 | 3.93× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,005.9 | 2,293.6 | 3.93× faster |
| around | 1,024 elements | 779.8 | 198.5 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,182.5 | 2,337.3 | 3.93× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,031.3 | 262.5 | 3.93× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,881.9 | 733.5 | 3.93× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,876.7 | 731.8 | 3.93× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,066.7 | 271.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.3 | 131.2 | 3.94× faster |
| ptp | 1,024 elements | 1,500.6 | 381.0 | 3.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 348.9 | 88.5 | 3.94× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,866.3 | 727.4 | 3.94× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,866.3 | 727.4 | 3.94× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,864.6 | 726.6 | 3.94× faster |
| Array protocol: iter | 3 int64 elements | 421.5 | 106.9 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,124.9 | 791.9 | 3.95× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,871.5 | 727.4 | 3.95× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,779.4 | 1,970.6 | 3.95× faster |
| Arguments: full like array fill | 8 × 3, float64 | 580.2 | 146.9 | 3.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,025.8 | 2,283.8 | 3.95× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,505.2 | 380.2 | 3.96× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 645.8 | 163.0 | 3.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,099.2 | 2,295.7 | 3.96× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,055.8 | 770.9 | 3.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,202.4 | 2,319.4 | 3.97× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,123.0 | 2,297.6 | 3.97× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,329.4 | 334.4 | 3.98× faster |
| Contour: add row in-place | 32 × 3, float64 | 648.7 | 162.9 | 3.98× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,090.4 | 273.7 | 3.98× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,111.5 | 279.0 | 3.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 945.2 | 237.2 | 3.99× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 187,258.2 | 46,958.2 | 3.99× faster |
| Output reuse: divide | 8 × 3, float64 | 352.3 | 88.2 | 3.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,867.5 | 717.8 | 4.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 499.9 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 499.9 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 499.9 | 125.0 | 4.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 499.9 | 124.9 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,774.7 | 693.2 | 4.00× faster |
| in-place subtract | 3 elements | 499.9 | 124.8 | 4.01× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,452.5 | 362.6 | 4.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,071.4 | 2,263.9 | 4.01× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,119.4 | 278.8 | 4.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,125.0 | 2,271.8 | 4.02× faster |
| interp.unordered | 3 elements | 520.7 | 129.6 | 4.02× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 721.1 | 179.4 | 4.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,909,733.4 | 474,366.8 | 4.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,383.3 | 839.7 | 4.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 949,608.2 | 235,650.0 | 4.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,383.3 | 839.1 | 4.03× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,213.8 | 5,509.2 | 4.03× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,825.0 | 700.0 | 4.04× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,691.6 | 46,466.6 | 4.04× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,885.6 | 6,149.9 | 4.05× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,503.5 | 371.5 | 4.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,387.8 | 836.5 | 4.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,387.8 | 836.5 | 4.05× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,598.1 | 1,134.0 | 4.05× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,348,391.8 | 331,916.6 | 4.06× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,151.5 | 15,545.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 706.2 | 173.5 | 4.07× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,765.0 | 6,820.8 | 4.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 355.0 | 87.2 | 4.07× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,891.6 | 46,350.0 | 4.08× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 189,025.0 | 46,375.0 | 4.08× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,033.5 | 253.4 | 4.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,329.2 | 570.6 | 4.08× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,645.9 | 1,137.3 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 697.3 | 170.6 | 4.09× faster |
| Output reuse: add | 8 × 3, float64 | 355.6 | 87.0 | 4.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,269.7 | 554.4 | 4.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,274.2 | 554.4 | 4.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 357.4 | 87.1 | 4.10× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,076.3 | 2,687.5 | 4.12× faster |
| Arguments: eye dtype | 8 × 3, int64 | 734.7 | 178.1 | 4.12× faster |
| column stack | 3 elements | 1,044.0 | 253.0 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,286.3 | 554.0 | 4.13× faster |
| Output reuse: logical not | 512 × 3, float64 | 753.1 | 182.3 | 4.13× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 449,983.2 | 108,833.2 | 4.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,493.0 | 361.1 | 4.13× faster |
| stack | 1,024 elements | 1,572.7 | 380.2 | 4.14× faster |
| Arguments: full dtype | 8 × 3, int64 | 602.2 | 145.4 | 4.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,454.5 | 77,371.7 | 4.14× faster |
| Contour: add row in-place | 36 × 2, float64 | 641.5 | 154.6 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 990.9 | 238.8 | 4.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,093.8 | 6,520.9 | 4.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 991.7 | 238.6 | 4.16× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,605.9 | 1,108.1 | 4.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,708.1 | 2,333.5 | 4.16× faster |
| Contour: add row in-place | 47 × 2, float64 | 688.5 | 165.4 | 4.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,466.9 | 1,552.3 | 4.17× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,505.2 | 361.1 | 4.17× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,114.6 | 6,505.1 | 4.17× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,605.0 | 1,104.8 | 4.17× faster |
| Contour: add row in-place | 40 × 2, float64 | 658.1 | 157.7 | 4.17× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,104.2 | 2,659.7 | 4.18× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,083.2 | 6,463.5 | 4.19× faster |
| full like | 1,024 elements | 753.3 | 179.7 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.9 | 108.7 | 4.19× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,088.5 | 6,447.9 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.5 | 515.6 | 4.20× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,447.9 | 9,145.8 | 4.20× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,297.8 | 11,009.6 | 4.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.0 | 515.0 | 4.21× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,531.3 | 9,156.2 | 4.21× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,458.5 | 584.2 | 4.21× faster |
| cumsum | 1,024 elements | 4,385.6 | 1,041.9 | 4.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,437.5 | 9,130.2 | 4.21× faster |
| array equal | 1,024 elements | 1,237.9 | 294.0 | 4.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,546.9 | 9,151.1 | 4.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,479.0 | 2,250.1 | 4.21× faster |
| Contour: add row in-place | 48 × 2, float64 | 691.7 | 164.2 | 4.21× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 169,550.0 | 40,216.8 | 4.22× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,179.5 | 990.1 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,331.6 | 315.2 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 432.0 | 102.0 | 4.23× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,862.3 | 1,852.1 | 4.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.6 | 1,316.7 | 4.25× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 736.6 | 173.3 | 4.25× faster |
| argsort | 3 elements, non-monotonic | 728.6 | 171.5 | 4.25× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,117.5 | 1,439.4 | 4.25× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 168,991.8 | 39,750.0 | 4.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,520.6 | 2,708.5 | 4.25× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,427.3 | 1,743.5 | 4.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,751.3 | 410.8 | 4.26× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 737.2 | 172.8 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 661.3 | 154.9 | 4.27× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,645.6 | 854.2 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.9 | 107.3 | 4.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,854.2 | 40,237.5 | 4.27× faster |
| array equal | 3 elements | 800.2 | 187.3 | 4.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,656.3 | 620.8 | 4.28× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 425,866.8 | 99,525.0 | 4.28× faster |
| argwhere | 1,024 elements | 3,702.1 | 864.6 | 4.28× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,530.7 | 590.7 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 667.3 | 155.1 | 4.30× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,541.7 | 589.9 | 4.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,369.8 | 317.7 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.0 | 100.4 | 4.31× faster |
| Contour: multiply row | 31 × 3, float64 | 697.5 | 161.7 | 4.31× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,370.4 | 1,475.2 | 4.32× faster |
| in-place true divide | 3 elements | 540.9 | 125.0 | 4.33× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,920.9 | 675.0 | 4.33× faster |
| interp.unordered | 1,024 elements | 51,962.2 | 11,997.8 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.2 | 107.6 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 442.0 | 101.7 | 4.35× faster |
| Contour: multiply row | 32 × 3, float64 | 705.6 | 162.3 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.4 | 107.9 | 4.35× faster |
| 3D vector addition | existing row, tuple as left operand | 469.2 | 107.8 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 608.1 | 139.6 | 4.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,730.0 | 1,541.9 | 4.36× faster |
| 3D vector addition | existing row, tuple as right operand | 465.0 | 106.5 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 618.3 | 141.4 | 4.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,395.2 | 775.8 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,399.2 | 776.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 446.3 | 101.8 | 4.38× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 832,933.4 | 190,008.4 | 4.38× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 832,975.0 | 189,983.4 | 4.38× faster |
| 2D vector addition | existing row, tuple as left operand | 446.1 | 101.7 | 4.39× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,991.7 | 4,556.3 | 4.39× faster |
| indices | 32 × 32 | 2,073.0 | 472.4 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,104.2 | 479.2 | 4.39× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 278,833.4 | 63,500.0 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as right operand | 463.6 | 105.5 | 4.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 417.0 | 4.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 270,366.6 | 61,433.4 | 4.40× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 871,650.0 | 197,958.4 | 4.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,587.0 | 360.2 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,277.0 | 289.8 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 602.7 | 136.7 | 4.41× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,020.5 | 458.0 | 4.41× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,787.3 | 858.3 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,114.6 | 479.2 | 4.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 270,191.8 | 61,208.4 | 4.41× faster |
| array equiv | 1,024 elements | 1,374.9 | 311.5 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 618.0 | 140.0 | 4.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,065,450.0 | 241,150.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.4 | 105.5 | 4.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,066,483.4 | 241,141.6 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 613.8 | 138.7 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 622.7 | 140.6 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,378.4 | 311.2 | 4.43× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,137,291.6 | 482,508.4 | 4.43× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,200.3 | 496.7 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.0 | 99.0 | 4.43× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,792.9 | 854.8 | 4.44× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 867.7 | 195.4 | 4.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,142,033.2 | 482,025.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 613.4 | 138.0 | 4.44× faster |
| 2D vector addition | existing row, tuple as right operand | 443.7 | 99.8 | 4.44× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 885.6 | 199.2 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,389.9 | 762.3 | 4.45× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,683,925.0 | 378,658.4 | 4.45× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,685,341.8 | 378,908.4 | 4.45× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,041.0 | 458.0 | 4.46× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,041.5 | 458.0 | 4.46× faster |
| vecdot | 3 elements | 484.8 | 108.8 | 4.46× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 560,886.9 | 125,800.2 | 4.46× faster |
| diff | 3 elements | 1,120.6 | 251.2 | 4.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,862.3 | 7,363.3 | 4.46× faster |
| Arguments: ones dtype | 8 × 3, int64 | 607.3 | 136.0 | 4.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,177.0 | 487.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 625.5 | 140.0 | 4.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,957.1 | 8,044.2 | 4.47× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 442.7 | 99.0 | 4.47× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 370.8 | 4.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,984.4 | 8,033.5 | 4.48× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 841.5 | 187.7 | 4.48× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 749.9 | 167.2 | 4.49× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 285,863.0 | 63,663.0 | 4.49× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 286,509.0 | 63,782.7 | 4.49× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.9 | 4.49× faster |
| identity | 32 × 32 | 1,221.7 | 271.9 | 4.49× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,931.0 | 6,435.8 | 4.50× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,039.5 | 1,120.6 | 4.50× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 874.0 | 194.2 | 4.50× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 857.1 | 190.4 | 4.50× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,919.4 | 6,422.7 | 4.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 458.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.5 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.5 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.5 | 4.50× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 890.8 | 197.7 | 4.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 287,385.6 | 63,754.7 | 4.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.4 | 479.2 | 4.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,785.4 | 395.8 | 4.51× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,041.7 | 1,117.0 | 4.51× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,839.0 | 88,128.5 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 630.5 | 139.6 | 4.52× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.0 | 4.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,500.0 | 2,542.0 | 4.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.3 | 167.1 | 4.53× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,757.6 | 63,792.9 | 4.53× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,557.5 | 785.7 | 4.53× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,516.1 | 555.6 | 4.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,084.1 | 458.9 | 4.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,124.0 | 467.4 | 4.54× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.9 | 123.9 | 4.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,130.2 | 467.0 | 4.56× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,025.6 | 1,101.6 | 4.56× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,127.7 | 247.2 | 4.56× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,021.9 | 1,099.4 | 4.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,370,141.6 | 299,941.6 | 4.57× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,253.3 | 2,899.8 | 4.57× faster |
| eye | 2 × 2 | 672.8 | 147.2 | 4.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,369,766.6 | 299,591.6 | 4.57× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,520.5 | 551.2 | 4.57× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,852.3 | 1,717.1 | 4.57× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,027.7 | 11,805.7 | 4.58× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,069.3 | 11,805.7 | 4.58× faster |
| array equiv | 3 elements | 930.8 | 203.1 | 4.58× faster |
| Output reuse: not equal | 512 × 3, float64 | 917.6 | 200.2 | 4.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,128.4 | 464.0 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 53,986.4 | 11,763.7 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,000.0 | 11,764.0 | 4.59× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,111.0 | 11,777.7 | 4.59× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,224.0 | 701.4 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.9 | 417.0 | 4.60× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,028.0 | 11,750.0 | 4.60× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 54,000.0 | 11,722.0 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.4 | 416.0 | 4.61× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 53,958.3 | 11,708.4 | 4.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,417.0 | 958.0 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 664.2 | 144.0 | 4.61× faster |
| searchsorted | 3 elements | 566.9 | 122.8 | 4.62× faster |
| Contour: multiply row | 36 × 2, float64 | 702.1 | 152.1 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 613.3 | 132.8 | 4.62× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 923.5 | 200.0 | 4.62× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 924.4 | 200.0 | 4.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 459.1 | 4.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 204.2 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,989.0 | 4,097.7 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,994.4 | 4,097.7 | 4.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 458.1 | 4.64× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 770.7 | 166.0 | 4.64× faster |
| Output reuse: left shift | 8 × 3, int64 | 415.8 | 89.4 | 4.65× faster |
| ones like | 1,024 elements | 877.8 | 188.5 | 4.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 664.1 | 142.6 | 4.66× faster |
| Contour: multiply row | 40 × 2, float64 | 719.4 | 154.4 | 4.66× faster |
| Output reuse: right shift | 8 × 3, int64 | 415.1 | 89.1 | 4.66× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 416.8 | 89.4 | 4.66× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 417.4 | 89.3 | 4.68× faster |
| vstack | 3 elements | 1,133.3 | 242.3 | 4.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 676.9 | 144.5 | 4.68× faster |
| Contour: bound column add | 40 × 2, float64 | 342.5 | 73.1 | 4.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,125.1 | 667.1 | 4.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 418.2 | 89.3 | 4.68× faster |
| Contour: multiply row | 47 × 2, float64 | 748.8 | 159.8 | 4.69× faster |
| Arguments: full like shape | 8 × 3, float64 | 789.1 | 168.3 | 4.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,420.2 | 302.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,499.9 | 957.9 | 4.70× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,440.8 | 306.3 | 4.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 784.6 | 166.5 | 4.71× faster |
| Contour: multiply row | 48 × 2, float64 | 751.7 | 159.4 | 4.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,545.8 | 3,295.2 | 4.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 458.9 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 717.6 | 152.0 | 4.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,586.9 | 3,295.4 | 4.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 458.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,125.1 | 1,083.0 | 4.73× faster |
| repeat | 3 elements | 544.8 | 115.1 | 4.73× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,782.9 | 376.7 | 4.73× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,170.9 | 1,091.7 | 4.74× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,074.4 | 3,390.6 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 720.7 | 152.0 | 4.74× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.9 | 4.74× faster |
| Arguments: fromiter count | 512 Python integers | 6,091.7 | 1,283.4 | 4.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 562.2 | 118.3 | 4.75× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 906.7 | 190.8 | 4.75× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,784.2 | 375.4 | 4.75× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 918.3 | 192.9 | 4.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,780.0 | 3,732.3 | 4.76× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,766.3 | 370.4 | 4.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,748.9 | 575.2 | 4.78× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,764.6 | 369.2 | 4.78× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 52,666.7 | 11,014.0 | 4.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.5 | 575.0 | 4.78× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 949.4 | 198.3 | 4.79× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 52,708.3 | 10,986.0 | 4.80× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 949.8 | 197.5 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,207.9 | 666.8 | 4.81× faster |
| ptp | 3 elements | 1,320.2 | 274.3 | 4.81× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,611.5 | 334.0 | 4.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 254.2 | 4.83× faster |
| Output reuse: argmin | 8 × 3, float64 | 573.1 | 118.6 | 4.83× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,027.1 | 212.5 | 4.83× faster |
| moveaxis | 1 × 3 | 1,530.3 | 315.7 | 4.85× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,247.9 | 669.6 | 4.85× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,021.4 | 209.9 | 4.87× faster |
| moveaxis | 16 × 64 | 1,535.3 | 314.8 | 4.88× faster |
| Output reuse: less | 512 × 3, float64 | 916.3 | 187.8 | 4.88× faster |
| zeros like | 1,024 elements | 781.3 | 159.9 | 4.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 685.4 | 140.3 | 4.89× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,041.0 | 417.0 | 4.89× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,560.6 | 1,746.2 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.1 | 458.9 | 4.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,008.0 | 409.5 | 4.90× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,587.2 | 1,750.0 | 4.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,590.8 | 3,990.9 | 4.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,709.1 | 2,587.7 | 4.91× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 91,958.3 | 18,708.3 | 4.92× faster |
| meshgrid | two 32-element vectors | 6,410.1 | 1,302.5 | 4.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,764.6 | 358.4 | 4.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,803.2 | 772.5 | 4.92× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 91,916.6 | 18,666.7 | 4.92× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,147.7 | 1,246.2 | 4.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,541.1 | 2,541.5 | 4.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,671.5 | 743.9 | 4.94× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,254.6 | 659.4 | 4.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,677.2 | 744.9 | 4.94× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,236.0 | 9,361.0 | 4.94× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,013.7 | 18,625.0 | 4.94× faster |
| Arguments: full like dtype | 8 × 3, int64 | 736.3 | 149.0 | 4.94× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 91,902.7 | 18,583.4 | 4.95× faster |
| Array protocol: iter | 1,024 int64 elements | 20,008.7 | 4,043.1 | 4.95× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 91,944.4 | 18,569.6 | 4.95× faster |
| Output reuse: greater | 512 × 3, float64 | 918.3 | 185.4 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,499.6 | 7,974.5 | 4.95× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,166.7 | 9,319.4 | 4.95× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,416.7 | 9,569.3 | 4.96× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,194.6 | 9,319.3 | 4.96× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,505.8 | 303.7 | 4.96× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 91,944.4 | 18,541.7 | 4.96× faster |
| fromiter | 1,024 elements | 11,782.8 | 2,375.7 | 4.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 918.7 | 185.1 | 4.96× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,305.4 | 9,528.0 | 4.96× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,375.0 | 9,541.6 | 4.97× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 92,013.7 | 18,527.7 | 4.97× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,388.7 | 9,541.7 | 4.97× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,502.5 | 302.5 | 4.97× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,166.7 | 9,291.7 | 4.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,625.0 | 2,540.9 | 4.97× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,250.0 | 9,305.7 | 4.97× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,263.7 | 9,305.7 | 4.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,118.8 | 225.0 | 4.97× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,305.7 | 9,500.0 | 4.98× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,622.9 | 5,947.9 | 4.98× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,264.0 | 9,486.4 | 4.98× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 47,361.0 | 9,500.0 | 4.99× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,500.4 | 300.8 | 4.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,670.8 | 6,547.9 | 4.99× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,236.0 | 9,264.0 | 4.99× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,236.0 | 9,264.0 | 4.99× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,506.3 | 301.7 | 4.99× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 754,500.0 | 151,083.3 | 4.99× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 203,783.2 | 40,783.4 | 5.00× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,333.3 | 9,472.3 | 5.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 923.4 | 184.8 | 5.00× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 203,358.4 | 40,691.6 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 375.1 | 5.00× faster |
| Output reuse: equal | 512 × 3, float64 | 923.8 | 184.7 | 5.00× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,291.2 | 257.7 | 5.01× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,000.0 | 18,347.1 | 5.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,047.9 | 408.4 | 5.02× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 759,375.0 | 151,361.0 | 5.02× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 754,778.0 | 150,111.3 | 5.03× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,355,566.6 | 269,158.4 | 5.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,356,450.0 | 269,141.6 | 5.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,207.9 | 437.5 | 5.05× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,424.7 | 282.2 | 5.05× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 756,430.3 | 149,777.7 | 5.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,723,216.8 | 538,700.0 | 5.06× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 757,666.6 | 149,874.9 | 5.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,022.9 | 400.0 | 5.06× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,486.3 | 293.7 | 5.06× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 204,583.4 | 40,425.0 | 5.06× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,723,891.6 | 537,950.0 | 5.06× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 373,708.3 | 73,764.0 | 5.07× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 759,486.0 | 149,819.4 | 5.07× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,492.9 | 294.2 | 5.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.0 | 2,541.1 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,592.4 | 706.7 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.9 | 5.08× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 204,258.2 | 40,158.4 | 5.09× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 760,194.3 | 149,347.3 | 5.09× faster |
| Output reuse: sum | 512 × 3, float64 | 4,154.9 | 816.1 | 5.09× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 372,486.3 | 73,111.0 | 5.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.4 | 458.0 | 5.10× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,490.4 | 292.5 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 372,639.0 | 73,111.1 | 5.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,825.5 | 554.0 | 5.10× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,380.8 | 1,250.6 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,828.5 | 554.4 | 5.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,922.9 | 6,448.0 | 5.11× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 372,500.0 | 72,888.7 | 5.11× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,767.9 | 345.8 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,654.2 | 714.7 | 5.11× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 186,902.9 | 36,527.7 | 5.12× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 186,999.9 | 36,514.1 | 5.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 373,152.7 | 72,847.4 | 5.12× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 186,944.4 | 36,486.3 | 5.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,020.5 | 2,541.1 | 5.12× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,492.5 | 291.3 | 5.12× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 187,236.0 | 36,527.7 | 5.13× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 372,611.0 | 72,625.0 | 5.13× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 158.3 | 5.13× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,697.5 | 330.6 | 5.13× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 186,764.0 | 36,375.0 | 5.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,989.6 | 387.5 | 5.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,842.1 | 553.4 | 5.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.4 | 485.2 | 5.14× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 186,944.3 | 36,388.9 | 5.14× faster |
| Array method: any | 3 elements | 757.9 | 147.5 | 5.14× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 186,888.7 | 36,361.0 | 5.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.4 | 458.0 | 5.14× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,145.4 | 1,778.8 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 8,926.6 | 1,736.1 | 5.14× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 186,903.0 | 36,347.3 | 5.14× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 373,361.0 | 72,583.4 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 8,922.6 | 1,734.1 | 5.15× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,148.4 | 2,942.5 | 5.15× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 761,875.0 | 147,819.4 | 5.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,499.9 | 290.9 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,922.6 | 1,730.2 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,918.7 | 1,728.2 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 249.8 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 249.8 | 5.17× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,219.6 | 815.4 | 5.17× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,217.5 | 814.4 | 5.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,374.9 | 458.0 | 5.19× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,116.7 | 2,529.1 | 5.19× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,777.1 | 342.5 | 5.19× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,680.2 | 8,795.4 | 5.19× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,013.7 | 73,166.6 | 5.19× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 407.1 | 78.3 | 5.20× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,039.1 | 776.8 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,439.6 | 1,045.8 | 5.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,480.0 | 476.6 | 5.20× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,761.2 | 338.3 | 5.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,730.4 | 8,783.8 | 5.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,445.8 | 1,045.8 | 5.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| Array method: all | 1,024 elements | 1,036.4 | 198.8 | 5.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.5 | 478.2 | 5.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,831.3 | 4,562.5 | 5.22× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 408.2 | 78.1 | 5.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.8 | 477.2 | 5.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,847.9 | 4,558.3 | 5.23× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,057.3 | 2,113.2 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.1 | 325.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,583.5 | 875.0 | 5.24× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,097.3 | 209.4 | 5.24× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,089.9 | 970.8 | 5.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.2 | 325.0 | 5.24× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,430.3 | 20,833.4 | 5.25× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,100.2 | 970.0 | 5.26× faster |
| full | 3 elements | 484.2 | 92.1 | 5.26× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,068.7 | 963.5 | 5.26× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,608.3 | 5,625.0 | 5.26× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,666.6 | 20,833.3 | 5.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,563.6 | 676.8 | 5.27× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,441.6 | 1,033.4 | 5.27× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,071.7 | 962.7 | 5.27× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,787.9 | 339.2 | 5.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,561.8 | 675.6 | 5.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,559.3 | 675.0 | 5.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 109,360.9 | 20,736.3 | 5.27× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 109,375.0 | 20,736.4 | 5.27× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,224.0 | 611.1 | 5.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,446.2 | 273.8 | 5.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,624.9 | 875.2 | 5.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,559.3 | 673.1 | 5.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,207.9 | 417.0 | 5.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 387.5 | 5.30× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 154.2 | 5.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.2 | 208.3 | 5.30× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,890.9 | 7,709.2 | 5.30× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,768.8 | 1,275.0 | 5.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,326.8 | 814.9 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.1 | 249.9 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,562.4 | 292.0 | 5.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,416.6 | 4,562.5 | 5.35× faster |
| integer true divide | 1,024 elements, int64 | 1,567.7 | 292.8 | 5.35× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,583.3 | 20,819.3 | 5.36× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,945.3 | 362.8 | 5.36× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,674.9 | 685.1 | 5.36× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,611.3 | 20,805.4 | 5.36× faster |
| integer divide | 1,024 elements, int64 | 1,570.5 | 292.8 | 5.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,232.8 | 229.6 | 5.37× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,068.0 | 943.7 | 5.37× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,260.2 | 1,165.4 | 5.37× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,322.9 | 6,947.9 | 5.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,510.4 | 4,558.3 | 5.38× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 195,288.6 | 36,299.5 | 5.38× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,597.3 | 20,736.0 | 5.38× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,076.0 | 943.0 | 5.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,087.7 | 1,316.1 | 5.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,008.0 | 558.4 | 5.39× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,087.5 | 1,315.3 | 5.39× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,049.7 | 937.1 | 5.39× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,679.0 | 682.7 | 5.39× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 111,750.0 | 20,736.3 | 5.39× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,580.7 | 50,175.7 | 5.39× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,201.7 | 50,093.6 | 5.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,675.0 | 1,237.5 | 5.39× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,054.8 | 936.4 | 5.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,854.1 | 1,083.5 | 5.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,083.0 | 1,125.0 | 5.41× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,067.8 | 381.4 | 5.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,323.4 | 49,998.4 | 5.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,109.8 | 4,433.5 | 5.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,123.3 | 4,431.9 | 5.44× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 273,449.7 | 50,200.0 | 5.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,142.2 | 209.6 | 5.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,020.5 | 1,104.4 | 5.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,295.8 | 237.5 | 5.46× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,577.2 | 288.0 | 5.48× faster |
| Output reuse: greater | 8 × 3, float64 | 362.4 | 66.1 | 5.48× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 352,777.7 | 64,347.3 | 5.48× faster |
| tile | 1,024 elements | 1,857.9 | 338.4 | 5.49× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,473.0 | 1,177.6 | 5.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,075.0 | 4,558.4 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.1 | 249.8 | 5.50× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 916.0 | 166.0 | 5.52× faster |
| Output reuse: less | 8 × 3, float64 | 361.8 | 65.5 | 5.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,667.3 | 844.3 | 5.53× faster |
| Array method: mean | 1,024 elements | 1,403.5 | 253.9 | 5.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,293.7 | 4,570.8 | 5.53× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,364.2 | 246.3 | 5.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 363.2 | 65.5 | 5.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 352,175.0 | 63,491.8 | 5.55× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,497.9 | 810.8 | 5.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.3 | 448.6 | 5.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.8 | 448.6 | 5.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,560.3 | 640.4 | 5.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,304.2 | 4,550.0 | 5.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 362.3 | 65.1 | 5.56× faster |
| inner | 3 elements | 493.6 | 88.6 | 5.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,409.5 | 970.1 | 5.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,576.9 | 641.0 | 5.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,666.1 | 656.8 | 5.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,400.0 | 609.0 | 5.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,726.9 | 845.1 | 5.59× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 71,944.7 | 12,861.0 | 5.59× faster |
| random.randint | 1,024 elements | 8,457.0 | 1,508.6 | 5.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,589.6 | 4,562.5 | 5.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,391.0 | 604.5 | 5.61× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,750.0 | 4,055.3 | 5.61× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,250.0 | 31,402.6 | 5.61× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,594.4 | 640.0 | 5.62× faster |
| Output reuse: equal | 8 × 3, float64 | 367.0 | 65.3 | 5.62× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,549.6 | 630.9 | 5.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,208.3 | 925.0 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,288.1 | 760.8 | 5.64× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,524.2 | 625.2 | 5.64× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 176,263.7 | 31,222.4 | 5.65× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 353,027.7 | 62,528.0 | 5.65× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,434.3 | 784.0 | 5.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,832.9 | 500.1 | 5.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.1 | 500.1 | 5.66× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,373.7 | 242.5 | 5.66× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 125.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| identity | 2 × 2 | 917.3 | 161.8 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,417.0 | 249.8 | 5.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,469.9 | 611.5 | 5.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 369.0 | 65.0 | 5.68× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 41,944.4 | 7,375.0 | 5.69× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,513.7 | 15,541.7 | 5.70× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,285.3 | 576.6 | 5.70× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,389.0 | 8,305.6 | 5.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,466.0 | 607.0 | 5.71× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,313.1 | 229.8 | 5.71× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,367.1 | 239.2 | 5.72× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 88,527.6 | 15,486.3 | 5.72× faster |
| take | 3 elements | 588.3 | 102.9 | 5.72× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,636.0 | 810.6 | 5.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,499.4 | 611.5 | 5.72× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,513.7 | 4,458.3 | 5.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 312.6 | 5.73× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,486.0 | 4,444.3 | 5.73× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,369.6 | 238.8 | 5.74× faster |
| hstack | 3 elements | 827.8 | 144.1 | 5.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.1 | 5.75× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,260.9 | 741.1 | 5.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,487.2 | 605.8 | 5.76× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,328.1 | 6,484.4 | 5.76× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 22,763.9 | 3,944.6 | 5.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,368.4 | 929.8 | 5.77× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,630.5 | 627.0 | 5.79× faster |
| zeros like: dtype=float | 8 elements | 700.0 | 120.9 | 5.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,569.2 | 616.4 | 5.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,635.7 | 627.8 | 5.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 499.9 | 5.79× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,289.3 | 29,045.7 | 5.79× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,351.1 | 578.0 | 5.80× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,319.7 | 46,439.9 | 5.80× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,354.2 | 1,266.6 | 5.81× faster |
| zeros like: dtype=int | 8 elements | 702.1 | 120.9 | 5.81× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,430.6 | 29,003.6 | 5.81× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,388.7 | 3,680.4 | 5.81× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,687.7 | 806.0 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 823.6 | 141.6 | 5.82× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,561.9 | 611.7 | 5.82× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,361.0 | 3,666.7 | 5.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,639.1 | 46,614.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,125.6 | 878.9 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,375.1 | 749.9 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.2 | 249.9 | 5.83× faster |
| Output reuse: amax | 512 × 3, float64 | 6,559.9 | 1,124.3 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 249.8 | 5.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 249.9 | 5.84× faster |
| Output reuse: amin | 512 × 3, float64 | 6,570.0 | 1,125.3 | 5.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,466.4 | 1,107.5 | 5.84× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 213,414.2 | 36,530.3 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 22,854.1 | 3,911.4 | 5.84× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 271,668.5 | 46,492.5 | 5.84× faster |
| around | 3 elements | 595.7 | 101.9 | 5.85× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,671.9 | 627.9 | 5.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,535.4 | 262.5 | 5.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,342.9 | 1,254.0 | 5.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 263,586.8 | 44,987.4 | 5.86× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,404.2 | 1,262.5 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 22,833.4 | 3,890.6 | 5.87× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 129.2 | 5.87× faster |
| Output reuse: mean | 512 × 3, float64 | 5,183.6 | 883.0 | 5.87× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,036.7 | 857.6 | 5.87× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 755.6 | 128.6 | 5.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 22,791.6 | 3,880.2 | 5.87× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 263,506.9 | 44,811.4 | 5.88× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 22,849.0 | 3,885.4 | 5.88× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,379.4 | 1,252.1 | 5.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.7 | 244.4 | 5.90× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 274,145.5 | 46,448.6 | 5.90× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,356.6 | 907.2 | 5.90× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 264,612.8 | 44,739.9 | 5.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 265,899.3 | 44,954.9 | 5.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.4 | 250.1 | 5.92× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,371.7 | 907.3 | 5.92× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 689,454.4 | 116,438.6 | 5.92× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 265,264.5 | 44,745.1 | 5.93× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,444.0 | 243.5 | 5.93× faster |
| Arguments: flip axis | 512 × 3, float64 | 914.5 | 154.2 | 5.93× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 266,811.0 | 44,959.2 | 5.93× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 265,447.2 | 44,717.2 | 5.94× faster |
| integer divide | 3 elements, int64 | 523.8 | 88.2 | 5.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,446.6 | 43,842.1 | 5.94× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 300,191.6 | 50,516.6 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,458.0 | 750.2 | 5.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,593.3 | 43,847.8 | 5.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 833.8 | 140.3 | 5.94× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 47,388.6 | 7,972.0 | 5.94× faster |
| in-place multiply | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise xor | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place right shift | 3 elements | 499.9 | 84.1 | 5.95× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,680.0 | 618.3 | 5.95× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,079.1 | 517.3 | 5.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,305.2 | 555.0 | 5.96× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 41,944.7 | 7,041.7 | 5.96× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,332.9 | 36,310.8 | 5.96× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,587.7 | 43,732.6 | 5.96× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 300,216.6 | 50,366.8 | 5.96× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 244,402.4 | 40,995.7 | 5.96× faster |
| in-place bitwise and | 3 elements | 499.9 | 83.8 | 5.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,670.4 | 43,672.8 | 5.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,170.2 | 36,200.4 | 5.97× faster |
| unique: return index | 8 elements | 2,639.6 | 441.7 | 5.98× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 301,925.0 | 50,508.2 | 5.98× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 565.6 | 94.6 | 5.98× faster |
| full like | 3 elements | 592.5 | 99.1 | 5.98× faster |
| integer true divide | 3 elements, int64 | 527.7 | 88.2 | 5.98× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,486.7 | 1,250.6 | 5.99× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,877.9 | 647.4 | 5.99× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 354,283.4 | 59,141.8 | 5.99× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,337.5 | 44,610.7 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,375.1 | 229.5 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.1 | 229.5 | 5.99× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 244,554.0 | 40,789.6 | 6.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,589.4 | 36,119.2 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,249.8 | 208.2 | 6.00× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 301,400.0 | 50,191.8 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.1 | 208.2 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,250.1 | 208.0 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,863.1 | 642.6 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.1 | 207.9 | 6.01× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 832.2 | 138.3 | 6.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 238,629.9 | 39,629.0 | 6.02× faster |
| unique: return counts | 512 elements | 7,379.1 | 1,225.0 | 6.02× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 872.4 | 144.7 | 6.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 67,264.0 | 11,152.7 | 6.03× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 857.9 | 141.9 | 6.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,047.3 | 35,741.8 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,865.8 | 969.8 | 6.05× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 238,995.2 | 39,482.2 | 6.05× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,580.6 | 1,251.5 | 6.06× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 359,191.6 | 59,291.6 | 6.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 67,263.7 | 11,097.3 | 6.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,625.0 | 2,082.9 | 6.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,566.6 | 258.4 | 6.06× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,754.1 | 784.1 | 6.06× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 359,800.0 | 59,333.4 | 6.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 359,208.4 | 59,225.0 | 6.07× faster |
| ones | 3 elements | 541.9 | 89.3 | 6.07× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 176,263.7 | 29,055.4 | 6.07× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,777.7 | 3,750.0 | 6.07× faster |
| sum | 1,024 elements | 1,053.8 | 173.3 | 6.08× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,506.6 | 741.3 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 250.1 | 6.08× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,515.7 | 741.6 | 6.09× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 22,778.0 | 3,736.3 | 6.10× faster |
| broadcast shapes | 1,024 elements | 759.3 | 124.3 | 6.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 67,236.4 | 11,000.0 | 6.11× faster |
| radians | 1,024 elements | 1,270.9 | 207.9 | 6.11× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,592.4 | 750.8 | 6.12× faster |
| Arguments: flip axis | 8 × 3, float64 | 892.9 | 145.8 | 6.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 67,097.3 | 10,958.3 | 6.12× faster |
| rad2deg | 1,024 elements | 1,269.8 | 207.3 | 6.13× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 579,141.6 | 94,500.0 | 6.13× faster |
| broadcast shapes | 3 elements | 764.5 | 124.7 | 6.13× faster |
| Output reuse: stack | 8 × 3, float64 | 1,495.4 | 243.6 | 6.14× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,280.2 | 859.1 | 6.15× faster |
| meshgrid | two 3-element vectors | 5,860.0 | 953.0 | 6.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,555.8 | 739.6 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.3 | 250.1 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 250.1 | 6.16× faster |
| Output reuse: std | 512 × 3, float64 | 13,340.0 | 2,163.6 | 6.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 869.1 | 141.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,706.3 | 762.5 | 6.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.4 | 229.5 | 6.17× faster |
| deg2rad | 1,024 elements | 1,270.9 | 205.8 | 6.18× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,607.7 | 260.3 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.0 | 209.0 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,625.0 | 2,041.9 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.5 | 208.5 | 6.19× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,977.7 | 34,355.1 | 6.20× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,572.8 | 253.6 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 208.2 | 6.20× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,349.6 | 861.9 | 6.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,292.0 | 208.2 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 208.2 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 208.2 | 6.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,874.7 | 785.2 | 6.21× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,770.8 | 1,895.8 | 6.21× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 213,107.7 | 34,270.1 | 6.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,958.4 | 2,083.5 | 6.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,609.1 | 741.0 | 6.22× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,269.8 | 525.4 | 6.22× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,375.1 | 7,611.0 | 6.22× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 354,611.0 | 56,958.4 | 6.23× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,582.3 | 254.0 | 6.23× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,889.7 | 784.7 | 6.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,145.4 | 183.7 | 6.23× faster |
| degrees | 1,024 elements | 1,271.7 | 203.8 | 6.24× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,366.6 | 859.9 | 6.24× faster |
| Output reuse: round | 8 × 3, float64 | 564.4 | 90.3 | 6.25× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 47,389.0 | 7,583.3 | 6.25× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,586.9 | 253.9 | 6.25× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 213,177.2 | 34,074.7 | 6.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,514.9 | 33,785.8 | 6.26× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,373.1 | 1,177.5 | 6.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 229.5 | 6.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.1 | 292.0 | 6.28× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 213,305.8 | 33,969.3 | 6.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,836.3 | 927.4 | 6.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,458.9 | 708.5 | 6.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 208,486.4 | 33,094.1 | 6.30× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 208,525.1 | 33,077.1 | 6.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.6 | 208.2 | 6.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,624.9 | 416.0 | 6.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,936.5 | 623.1 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,479.4 | 709.0 | 6.32× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,858.3 | 610.0 | 6.33× faster |
| argmin | 3 elements | 600.6 | 94.9 | 6.33× faster |
| argmax | 3 elements | 599.8 | 94.7 | 6.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,934.5 | 621.0 | 6.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,469.9 | 232.0 | 6.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,938.8 | 779.4 | 6.34× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,773.1 | 33,892.9 | 6.34× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,590.0 | 250.7 | 6.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,958.1 | 2,041.9 | 6.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,942.0 | 778.5 | 6.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,641.6 | 258.4 | 6.35× faster |
| isneginf | 1,024 elements | 1,146.1 | 180.3 | 6.36× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,352.2 | 527.3 | 6.36× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 251,699.2 | 39,558.9 | 6.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,330.9 | 40,872.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,333.0 | 209.1 | 6.38× faster |
| argmax | 1,024 elements | 1,265.3 | 198.4 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,333.5 | 209.1 | 6.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.0 | 208.8 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.9 | 208.8 | 6.39× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 251,837.0 | 39,404.3 | 6.39× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,695.8 | 2,141.6 | 6.40× faster |
| Arguments: argsort axis | 512 × 3, float64 | 38,058.4 | 5,950.0 | 6.40× faster |
| Arguments: std correction | 512 × 3, float64 | 13,600.0 | 2,125.0 | 6.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.9 | 208.4 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.2 | 6.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.9 | 208.2 | 6.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.2 | 6.41× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,458.3 | 3,972.3 | 6.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,803.1 | 40,683.0 | 6.41× faster |
| fabs | 1,024 elements | 1,270.0 | 197.8 | 6.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,537.5 | 2,108.3 | 6.42× faster |
| integer operator.true divide | 3 elements, int64 | 536.0 | 83.4 | 6.43× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 11,784.8 | 1,833.3 | 6.43× faster |
| Output reuse: var | 512 × 3, float64 | 12,851.1 | 1,997.9 | 6.43× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,827.3 | 39,598.1 | 6.44× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 352,569.6 | 54,777.6 | 6.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,701.5 | 39,562.4 | 6.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.5 | 375.1 | 6.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,809.9 | 32,533.4 | 6.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,639.6 | 254.2 | 6.45× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,856.1 | 597.8 | 6.45× faster |
| cross | 1,024 × 3 | 14,870.2 | 2,304.5 | 6.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,703.9 | 32,482.3 | 6.46× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,472.3 | 3,944.7 | 6.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,278.6 | 32,394.3 | 6.46× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,044.3 | 470.7 | 6.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,998.1 | 39,424.0 | 6.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,634.6 | 32,395.3 | 6.47× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 255,262.3 | 39,439.5 | 6.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.9 | 254.2 | 6.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,354.5 | 209.1 | 6.48× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,732.9 | 32,372.0 | 6.48× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,394.6 | 986.9 | 6.48× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,936.6 | 298.6 | 6.49× faster |
| amin | 1,024 elements | 919.0 | 141.7 | 6.49× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,882.6 | 32,352.9 | 6.49× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 303,241.6 | 46,691.6 | 6.49× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,424.0 | 680.9 | 6.50× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,297.9 | 969.0 | 6.50× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,327.2 | 973.2 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,625.2 | 249.8 | 6.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,354.4 | 208.0 | 6.51× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,928.4 | 50,357.3 | 6.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,325.6 | 971.1 | 6.51× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,107.1 | 50,310.5 | 6.52× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 303,491.6 | 46,475.0 | 6.53× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 303,683.4 | 46,483.4 | 6.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,575.0 | 700.0 | 6.54× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,585.8 | 1,007.6 | 6.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 229.5 | 6.54× faster |
| amax | 1,024 elements | 926.0 | 141.6 | 6.54× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,447.6 | 679.5 | 6.55× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 303,933.4 | 46,416.8 | 6.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,305.6 | 809.4 | 6.56× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,527.7 | 13,486.3 | 6.56× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 88,500.0 | 13,472.4 | 6.57× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,474.7 | 681.0 | 6.57× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,097.2 | 1,687.5 | 6.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.1 | 209.1 | 6.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 209.1 | 6.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.1 | 209.1 | 6.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.1 | 209.1 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.1 | 209.0 | 6.58× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,512.0 | 989.6 | 6.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.1 | 208.8 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.1 | 208.8 | 6.58× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,873.4 | 739.8 | 6.59× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 176,194.7 | 26,736.0 | 6.59× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,859.0 | 737.3 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,374.9 | 208.5 | 6.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,172.6 | 783.4 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,374.9 | 208.2 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.1 | 208.2 | 6.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.1 | 208.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.1 | 208.2 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.1 | 208.2 | 6.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.1 | 208.2 | 6.61× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,104.2 | 1,680.5 | 6.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,174.3 | 783.0 | 6.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,374.9 | 208.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.1 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,374.9 | 207.9 | 6.61× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,374.9 | 207.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.1 | 207.9 | 6.61× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,254.3 | 189.4 | 6.62× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,312.0 | 952.9 | 6.62× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,326.5 | 953.1 | 6.64× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,754.8 | 415.0 | 6.64× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,570.6 | 989.7 | 6.64× faster |
| Output reuse: clip | 8 × 3, float64 | 1,159.5 | 174.4 | 6.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,384.6 | 508.3 | 6.66× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,545.8 | 682.7 | 6.66× faster |
| linspace: dtype=int64 | 512 samples | 3,747.9 | 562.5 | 6.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,499.9 | 375.1 | 6.66× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,384.0 | 507.0 | 6.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.1 | 6.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,648.3 | 695.7 | 6.68× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,225.0 | 1,979.2 | 6.68× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,645.9 | 695.2 | 6.68× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,699.8 | 2,045.8 | 6.70× faster |
| round | 3 elements | 590.2 | 88.1 | 6.70× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,784.6 | 714.2 | 6.70× faster |
| Arguments: var correction | 512 × 3, float64 | 13,122.9 | 1,958.4 | 6.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.6 | 208.2 | 6.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,825.0 | 420.8 | 6.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,396.1 | 207.9 | 6.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.8 | 229.5 | 6.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,022.9 | 1,937.5 | 6.72× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,671.5 | 397.3 | 6.72× faster |
| clip | 3 elements | 1,155.1 | 171.7 | 6.73× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,629.0 | 1,578.1 | 6.74× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,149.9 | 1,059.9 | 6.75× faster |
| ones like | 3 elements | 714.5 | 105.7 | 6.76× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,179.1 | 469.6 | 6.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,415.8 | 209.1 | 6.77× faster |
| integer operator.matmul | 3 elements, int64 | 487.0 | 71.9 | 6.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.1 | 209.1 | 6.77× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 209.1 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 209.1 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 209.1 | 6.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,220.4 | 327.5 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.1 | 208.8 | 6.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 208.8 | 6.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.1 | 208.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 208.6 | 6.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 208.2 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 208.2 | 6.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.2 | 6.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,125.1 | 459.0 | 6.81× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,502.2 | 954.7 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 207.9 | 6.81× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 207.9 | 6.82× faster |
| unique: return index | 512 elements | 13,433.4 | 1,970.8 | 6.82× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,276.5 | 187.2 | 6.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,507.3 | 953.9 | 6.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,125.1 | 458.0 | 6.82× faster |
| diagflat | 32 elements | 2,459.9 | 360.2 | 6.83× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,203.9 | 468.9 | 6.83× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,331.6 | 925.9 | 6.84× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,286.9 | 188.1 | 6.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,124.9 | 1,624.9 | 6.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,999.9 | 437.5 | 6.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 672.0 | 97.9 | 6.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,166.6 | 1,624.9 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 209.1 | 6.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,466.3 | 503.6 | 6.88× faster |
| Arguments: index range | 512 × 3, float64 | 17,137.5 | 2,487.5 | 6.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,187.5 | 1,333.5 | 6.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,470.2 | 503.6 | 6.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.1 | 417.0 | 6.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,166.0 | 459.1 | 6.90× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,651.0 | 529.2 | 6.90× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 178,951.8 | 25,925.3 | 6.90× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,305.0 | 189.0 | 6.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,967.9 | 429.4 | 6.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 207.9 | 6.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,436.2 | 496.7 | 6.92× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,489.0 | 935.7 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,178.9 | 169.9 | 6.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,249.9 | 1,333.0 | 6.94× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,496.3 | 934.2 | 6.95× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,144.4 | 738.6 | 6.96× faster |
| Output reuse: stack | 512 × 3, float64 | 6,102.3 | 876.1 | 6.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 209.1 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 209.1 | 6.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 208.8 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 208.8 | 6.98× faster |
| outer | 3 elements | 1,052.3 | 150.7 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.9 | 209.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.7 | 208.8 | 6.98× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.5 | 671.5 | 6.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,870.0 | 553.4 | 6.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.9 | 208.6 | 6.99× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,303.0 | 472.3 | 6.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,458.5 | 1,209.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 208.5 | 7.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 250.1 | 7.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,624.9 | 375.1 | 7.00× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,522.2 | 217.4 | 7.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 208.2 | 7.01× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,116.8 | 444.8 | 7.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.2 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.6 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.6 | 208.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 207.9 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 207.9 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 207.9 | 7.01× faster |
| 3D vector dot product | pre-existing rows | 356.1 | 50.7 | 7.03× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,994.0 | 710.1 | 7.03× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,770.8 | 1,673.7 | 7.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,194.4 | 737.7 | 7.04× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,955.4 | 419.6 | 7.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,909.8 | 555.0 | 7.04× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,742.5 | 247.1 | 7.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,520.4 | 1,207.9 | 7.05× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,805.6 | 1,673.5 | 7.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,040.0 | 147.3 | 7.06× faster |
| mean: empty rows | 576 elements | 3,681.8 | 520.4 | 7.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 1,624.9 | 7.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| dot | 3 elements | 362.6 | 51.2 | 7.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.0 | 1,334.0 | 7.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,204.7 | 169.9 | 7.09× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,724.8 | 384.3 | 7.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,478.9 | 208.5 | 7.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.1 | 417.0 | 7.09× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,533.3 | 920.8 | 7.10× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,006,658.4 | 564,683.4 | 7.10× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,289.9 | 745.2 | 7.10× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 187.5 | 7.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 208.2 | 7.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 208.2 | 7.11× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,332.7 | 328.1 | 7.11× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,014.5 | 142.6 | 7.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.4 | 207.9 | 7.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,562.6 | 1,624.9 | 7.12× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,970.9 | 417.5 | 7.12× faster |
| broadcast to | 1,024 elements | 1,357.1 | 190.0 | 7.14× faster |
| 2D vector dot product | pre-existing rows | 356.2 | 49.8 | 7.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,328.6 | 185.7 | 7.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 209.1 | 7.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 209.1 | 7.17× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,743.3 | 242.9 | 7.18× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,660.2 | 370.6 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 209.0 | 7.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 209.0 | 7.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,499.9 | 208.8 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 208.8 | 7.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,582.8 | 1,333.2 | 7.19× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,001,391.6 | 278,233.4 | 7.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,499.9 | 208.5 | 7.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,499.9 | 208.2 | 7.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.6 | 1,208.2 | 7.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,499.9 | 208.0 | 7.21× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,837.1 | 670.6 | 7.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 207.9 | 7.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 207.9 | 7.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,499.9 | 207.9 | 7.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.1 | 207.9 | 7.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,124.9 | 1,540.9 | 7.22× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,184.5 | 1,271.8 | 7.22× faster |
| outer | 1,024 elements | 8,345.0 | 1,155.5 | 7.22× faster |
| broadcast to | 3 elements | 1,365.2 | 188.7 | 7.23× faster |
| expand dims | 1,024 elements | 916.5 | 126.7 | 7.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 209.1 | 7.27× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,608.3 | 221.2 | 7.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 366,190.6 | 50,340.6 | 7.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,147.4 | 845.0 | 7.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,791.5 | 1,208.2 | 7.28× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 366,309.5 | 50,298.9 | 7.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,193.2 | 163.7 | 7.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,084.1 | 1,520.5 | 7.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,040.9 | 417.0 | 7.29× faster |
| Array method: mean | 3 elements | 1,199.9 | 164.1 | 7.31× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,093.7 | 422.9 | 7.31× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,636.5 | 223.7 | 7.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,208.3 | 1,258.0 | 7.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,405.9 | 464.8 | 7.33× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,404.1 | 737.5 | 7.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,408.7 | 465.2 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 250.1 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.1 | 250.1 | 7.33× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 916.9 | 125.0 | 7.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,011.9 | 1,228.2 | 7.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.9 | 210.4 | 7.35× faster |
| 3D vector squared length | pre-existing rows | 374.1 | 50.9 | 7.35× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,153.9 | 429.1 | 7.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,411.5 | 464.0 | 7.35× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,109.7 | 559.0 | 7.35× faster |
| squared length | 3 elements | 381.7 | 51.9 | 7.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,422.7 | 464.5 | 7.37× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,551.9 | 482.0 | 7.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,081.3 | 1,232.2 | 7.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,078.4 | 553.2 | 7.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,101.2 | 1,234.1 | 7.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,540.9 | 208.8 | 7.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,167.5 | 158.2 | 7.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,487.5 | 1,691.7 | 7.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.9 | 208.8 | 7.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 208.5 | 7.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 417.0 | 7.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,025.8 | 1,220.2 | 7.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,109.7 | 555.4 | 7.40× faster |
| 2D vector squared length | pre-existing rows | 373.7 | 50.5 | 7.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,189.8 | 160.5 | 7.41× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,516.1 | 339.2 | 7.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,459.0 | 1,541.0 | 7.44× faster |
| Arguments: split axis | 512 × 3, float64 | 3,610.4 | 485.4 | 7.44× faster |
| matmul | 3 elements | 516.8 | 69.5 | 7.44× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 190,387.0 | 25,589.9 | 7.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,156.7 | 424.1 | 7.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,643.8 | 220.8 | 7.45× faster |
| Array method: all | 3 elements | 639.4 | 85.9 | 7.45× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,105.2 | 1,220.2 | 7.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 1,541.1 | 7.46× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,304.4 | 174.2 | 7.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,125.1 | 417.0 | 7.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 250.1 | 7.50× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,713.9 | 361.9 | 7.50× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,505.4 | 467.1 | 7.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,129.0 | 1,216.3 | 7.51× faster |
| linspace: dtype=bool | 512 samples | 3,352.1 | 445.8 | 7.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,167.7 | 553.3 | 7.53× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,720.1 | 29,824.3 | 7.53× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,911.5 | 1,182.2 | 7.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,172.5 | 155.3 | 7.55× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,024.3 | 665.2 | 7.55× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,932.7 | 29,743.4 | 7.56× faster |
| random.uniform | 3 elements | 1,069.9 | 141.5 | 7.56× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 8,942.7 | 1,182.3 | 7.56× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,945.3 | 256.9 | 7.57× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,945.3 | 256.9 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,118.8 | 1,600.0 | 7.57× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,055.2 | 139.3 | 7.58× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,056.8 | 139.4 | 7.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,079.1 | 1,591.7 | 7.59× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,537.9 | 4,546.2 | 7.60× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,556.2 | 204.6 | 7.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,646.5 | 8,759.6 | 7.61× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,425.6 | 712.5 | 7.61× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,033.8 | 29,941.6 | 7.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,597.0 | 1,522.1 | 7.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,580.7 | 207.0 | 7.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 227,950.9 | 29,821.8 | 7.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 67,166.7 | 8,777.6 | 7.65× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,704.4 | 222.7 | 7.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 67,402.6 | 8,805.7 | 7.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 67,236.0 | 8,777.6 | 7.66× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,629.9 | 343.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,916.9 | 249.9 | 7.67× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,706.0 | 743.6 | 7.67× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 67,361.0 | 8,778.0 | 7.67× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,719.0 | 744.9 | 7.68× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,630.9 | 342.6 | 7.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,233.3 | 420.8 | 7.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 67,500.0 | 8,777.7 | 7.69× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,156.3 | 798.6 | 7.71× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 196,002.4 | 25,410.3 | 7.71× faster |
| array split | 1,024 elements | 3,447.8 | 446.9 | 7.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 67,361.0 | 8,722.3 | 7.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 67,263.6 | 8,708.3 | 7.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 67,291.7 | 8,708.3 | 7.73× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,589.3 | 205.6 | 7.73× faster |
| operator.matmul | 3 elements | 511.3 | 66.1 | 7.73× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,942.8 | 1,803.8 | 7.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,701.6 | 348.8 | 7.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,247.6 | 418.9 | 7.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,810.4 | 233.4 | 7.76× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,156.2 | 791.7 | 7.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,143.7 | 147.0 | 7.78× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 296,050.0 | 38,041.0 | 7.78× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,457.6 | 443.4 | 7.80× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,124.8 | 37,683.3 | 7.81× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 193,879.3 | 24,828.6 | 7.81× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,504.5 | 192.5 | 7.82× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,607.9 | 205.4 | 7.83× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,252.9 | 670.6 | 7.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,957.9 | 249.9 | 7.83× faster |
| all | 1,024 elements | 1,469.8 | 187.6 | 7.84× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 294,814.7 | 37,594.0 | 7.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,093.7 | 2,942.7 | 7.85× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 459,210.7 | 58,486.4 | 7.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,067.8 | 2,937.5 | 7.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 22,828.1 | 2,906.3 | 7.85× faster |
| Array method: any | 1,024 elements | 1,161.1 | 147.7 | 7.86× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,252.1 | 667.9 | 7.86× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 296,391.7 | 37,670.3 | 7.87× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,255.0 | 667.7 | 7.87× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,121.3 | 776.6 | 7.88× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,270.6 | 668.5 | 7.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 22,984.4 | 2,911.4 | 7.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,455.1 | 184.0 | 7.91× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 22,953.1 | 2,901.0 | 7.91× faster |
| cumsum | 3 elements | 820.4 | 103.6 | 7.92× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,457,116.6 | 562,891.6 | 7.92× faster |
| coplanar: integer points | 10,000 elements | 89,428.1 | 11,290.5 | 7.92× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 22,979.2 | 2,901.1 | 7.92× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 194,913.3 | 24,596.4 | 7.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,306.5 | 416.7 | 7.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,712.9 | 215.8 | 7.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,093.8 | 2,906.3 | 7.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 400,303.3 | 50,348.6 | 7.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,041.7 | 2,895.9 | 7.96× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 400,311.3 | 50,299.6 | 7.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,359.5 | 421.5 | 7.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,711.9 | 214.5 | 7.98× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 32,917.7 | 4,122.6 | 7.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,729.7 | 717.3 | 7.99× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,222.2 | 402.8 | 8.00× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,138.2 | 142.1 | 8.01× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,136.7 | 141.8 | 8.02× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,218.7 | 401.0 | 8.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.2 | 422.5 | 8.04× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,236,066.6 | 277,483.4 | 8.06× faster |
| sum | 16,384 values, packed bool | 4,761.9 | 590.8 | 8.06× faster |
| isneginf | 3 elements | 796.2 | 98.8 | 8.06× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,140.2 | 761.4 | 8.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,562.5 | 193.5 | 8.07× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,557.5 | 440.5 | 8.08× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,691.5 | 209.4 | 8.08× faster |
| linspace: dtype=int64 | 8 samples | 2,962.5 | 366.7 | 8.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.0 | 515.3 | 8.11× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 169,119.5 | 20,831.1 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,567.7 | 192.9 | 8.13× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,684.5 | 329.9 | 8.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,488.3 | 305.6 | 8.14× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,555.6 | 436.5 | 8.15× faster |
| expand dims | 3 elements | 915.0 | 112.3 | 8.15× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,687.3 | 329.6 | 8.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,409.8 | 418.0 | 8.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,075.0 | 254.1 | 8.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,042.2 | 250.1 | 8.17× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 149,200.1 | 18,263.6 | 8.17× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 149,289.2 | 18,239.9 | 8.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,420.4 | 417.8 | 8.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,342.1 | 163.9 | 8.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.7 | 515.3 | 8.19× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,500.3 | 425.9 | 8.22× faster |
| prod | 3 elements | 847.6 | 102.8 | 8.24× faster |
| mean | 1,024 elements | 1,566.1 | 189.1 | 8.28× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,104.9 | 494.6 | 8.30× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,157.8 | 33,627.6 | 8.30× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,322.1 | 159.2 | 8.31× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,654.4 | 33,531.3 | 8.31× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,500.0 | 420.8 | 8.32× faster |
| split | 1,024 elements | 3,816.5 | 458.9 | 8.32× faster |
| stack | 3 elements | 1,242.7 | 149.4 | 8.32× faster |
| Arguments: interp period | 8 elements | 5,303.2 | 637.1 | 8.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,585.4 | 190.3 | 8.33× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,021.9 | 4,547.3 | 8.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,714.1 | 204.9 | 8.37× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 281,287.3 | 33,585.9 | 8.38× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,109.1 | 490.4 | 8.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,928.5 | 468.8 | 8.38× faster |
| Arguments: split axis | 8 × 3, float64 | 3,556.8 | 424.0 | 8.39× faster |
| isposinf | 1,024 elements | 1,478.0 | 176.1 | 8.39× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 281,255.1 | 33,513.0 | 8.39× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,475.6 | 8,751.9 | 8.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 208.2 | 8.41× faster |
| indices | 2 × 2 | 1,509.9 | 179.6 | 8.41× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,591.7 | 3,279.2 | 8.41× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 169,122.3 | 20,088.8 | 8.42× faster |
| logical and: int64 / float scalar | 576 elements | 1,043.2 | 123.9 | 8.42× faster |
| logical and: int64 / float scalar first | 576 elements | 1,039.3 | 123.2 | 8.43× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,366.1 | 161.9 | 8.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,521.0 | 417.0 | 8.44× faster |
| Arguments: unique options | 512 elements | 20,206.2 | 2,387.5 | 8.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,256.2 | 266.6 | 8.46× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 168,305.7 | 19,858.9 | 8.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,771.0 | 209.0 | 8.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,450.0 | 170.8 | 8.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,124.9 | 250.1 | 8.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,988.6 | 468.4 | 8.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,008.3 | 3,287.5 | 8.52× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,169.6 | 489.4 | 8.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,101.6 | 129.3 | 8.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,958.1 | 229.5 | 8.53× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,035.2 | 472.6 | 8.54× faster |
| unique: axis=0, return counts | 512 × 2 | 125,916.7 | 14,723.0 | 8.55× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,911.5 | 1,041.6 | 8.56× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,633.5 | 424.7 | 8.56× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,077.4 | 242.4 | 8.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.1 | 208.5 | 8.60× faster |
| zeros like | 3 elements | 623.2 | 72.4 | 8.61× faster |
| argmin | 1,024 elements | 1,268.9 | 147.3 | 8.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,643.7 | 3,554.1 | 8.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 332.9 | 8.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 359,265.7 | 41,573.9 | 8.64× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,153.1 | 364.2 | 8.66× faster |
| Output reuse: all | 8 × 3, float64 | 1,115.6 | 128.7 | 8.67× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 213,179.0 | 24,600.0 | 8.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,093.7 | 3,241.7 | 8.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,102.1 | 3,008.3 | 8.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,139.6 | 3,241.7 | 8.68× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 8,916.6 | 1,026.0 | 8.69× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,156.3 | 708.3 | 8.69× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,577.4 | 1,214.3 | 8.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,229.2 | 3,579.2 | 8.73× faster |
| logical and: int64 / int scalar first | 576 elements | 1,110.4 | 127.2 | 8.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,662.8 | 190.4 | 8.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,053.3 | 235.0 | 8.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,090.5 | 124.7 | 8.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,583.3 | 1,208.3 | 8.76× faster |
| logical and: int64 / int scalar | 576 elements | 1,117.8 | 127.5 | 8.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,702.1 | 3,043.7 | 8.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,417.1 | 958.1 | 8.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,675.9 | 190.6 | 8.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.1 | 208.0 | 8.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 207.9 | 8.82× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 168,468.1 | 19,087.2 | 8.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,792.1 | 542.0 | 8.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,591.7 | 2,325.0 | 8.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,073.2 | 233.7 | 8.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,345.8 | 2,968.7 | 8.87× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,381.9 | 381.0 | 8.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,779.8 | 425.8 | 8.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,620.8 | 2,997.9 | 8.88× faster |
| linalg.det | 3 × 3 | 1,419.2 | 159.8 | 8.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,893.5 | 213.1 | 8.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,165.0 | 468.6 | 8.89× faster |
| unique: axis=0, return index | 512 × 2 | 132,604.2 | 14,912.5 | 8.89× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,166.7 | 691.0 | 8.92× faster |
| determinant | 3 × 3 | 1,427.2 | 159.9 | 8.93× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,692.5 | 637.3 | 8.93× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,698.1 | 637.5 | 8.94× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,699.4 | 637.5 | 8.94× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,675.4 | 634.8 | 8.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,121.4 | 125.4 | 8.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,174.6 | 466.8 | 8.94× faster |
| array split | 3 elements | 3,025.5 | 337.2 | 8.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,624.9 | 292.0 | 8.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 208.5 | 8.99× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,576.5 | 175.2 | 9.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,875.0 | 541.1 | 9.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,035.6 | 557.2 | 9.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,964.8 | 549.3 | 9.04× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,054.2 | 779.2 | 9.05× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 149,230.5 | 16,443.2 | 9.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.6 | 959.0 | 9.08× faster |
| linspace | 1,024 elements | 3,005.4 | 330.8 | 9.09× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,831.9 | 421.2 | 9.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,416.4 | 374.9 | 9.11× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,090.1 | 558.3 | 9.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 332.9 | 9.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.3 | 469.1 | 9.14× faster |
| diagflat | 3 elements | 2,132.1 | 233.0 | 9.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 208.6 | 9.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 208.2 | 9.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,375.0 | 583.0 | 9.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 211,686.1 | 22,948.2 | 9.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,458.5 | 916.9 | 9.23× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,857.8 | 417.8 | 9.23× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,815.9 | 412.5 | 9.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,602.1 | 15,298.0 | 9.26× faster |
| amin | 3 elements | 820.0 | 88.0 | 9.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,180.0 | 233.7 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.0 | 250.1 | 9.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,499.9 | 375.1 | 9.33× faster |
| cumprod | 3 elements | 788.1 | 84.4 | 9.34× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 3,982.6 | 425.4 | 9.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,110.6 | 225.2 | 9.37× faster |
| amax | 3 elements | 821.6 | 87.6 | 9.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 1,958.6 | 208.8 | 9.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.1 | 332.9 | 9.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,385.5 | 254.1 | 9.39× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,239.4 | 131.7 | 9.41× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 179,487.6 | 19,008.1 | 9.44× faster |
| interp.periodic | 3 elements | 5,214.4 | 552.1 | 9.44× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,393.8 | 358.4 | 9.47× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,216.0 | 233.9 | 9.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,687.5 | 3,554.2 | 9.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,709.0 | 917.0 | 9.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 250.1 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,979.5 | 208.0 | 9.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,183.3 | 229.2 | 9.53× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 172,427.4 | 18,099.7 | 9.53× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 3,972.2 | 416.7 | 9.53× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,895.9 | 3,554.2 | 9.54× faster |
| split | 3 elements | 3,356.5 | 349.7 | 9.60× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,743.1 | 181.5 | 9.61× faster |
| linspace: endpoint=False | 512 samples | 2,604.2 | 270.8 | 9.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,417.0 | 458.0 | 9.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,413.6 | 561.1 | 9.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,385.7 | 557.0 | 9.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,243.8 | 438.5 | 9.68× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.6 | 262.5 | 9.68× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,458.0 | 562.5 | 9.70× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,906.1 | 299.3 | 9.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,458.0 | 458.6 | 9.72× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,677.7 | 172.5 | 9.73× faster |
| linspace: retstep=True | 512 samples | 2,806.3 | 287.5 | 9.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,776.0 | 2,837.4 | 9.79× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,859.6 | 291.7 | 9.80× faster |
| linspace: dtype=bool | 8 samples | 2,737.5 | 279.2 | 9.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,271.0 | 333.1 | 9.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,478.4 | 455.7 | 9.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,083.9 | 1,125.0 | 9.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,815.1 | 589.0 | 9.87× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,945.6 | 500.6 | 9.88× faster |
| sum | 3 elements | 850.3 | 86.0 | 9.89× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,791.8 | 181.0 | 9.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,479.4 | 250.1 | 9.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 868.4 | 87.4 | 9.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 880.2 | 88.3 | 9.96× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,098.5 | 711.5 | 9.98× faster |
| Output reuse: amin | 8 × 3, float64 | 1,165.7 | 116.7 | 9.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.1 | 440.1 | 10.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,916.9 | 291.5 | 10.01× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,364.0 | 5,922.8 | 10.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,419.4 | 440.8 | 10.03× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.4 | 292.0 | 10.06× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,462.3 | 443.1 | 10.07× faster |
| Output reuse: logical or | 8 × 3, float64 | 880.1 | 87.3 | 10.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,103.9 | 208.2 | 10.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,139.1 | 2,680.7 | 10.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,170.4 | 115.5 | 10.13× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 192,906.6 | 19,030.3 | 10.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 250.1 | 10.16× faster |
| nanmin | 1,024 elements, finite/NaN | 1,644.6 | 161.8 | 10.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.6 | 249.9 | 10.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,333.4 | 229.5 | 10.17× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,647.0 | 161.9 | 10.17× faster |
| nanmax | 1,024 elements, finite/NaN | 1,648.6 | 161.6 | 10.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 1,125.0 | 10.22× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,894.0 | 674.2 | 10.23× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,125.0 | 2,652.6 | 10.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,034.7 | 589.2 | 10.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,104.4 | 1,082.9 | 10.25× faster |
| Arguments: unique equal nan | 8 elements | 4,261.1 | 415.4 | 10.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,417.0 | 332.9 | 10.26× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 235,514.5 | 22,944.0 | 10.26× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,079.7 | 494.3 | 10.28× faster |
| roll | 1,024 elements | 3,405.7 | 331.2 | 10.28× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,160.0 | 1,472.5 | 10.30× faster |
| isposinf | 3 elements | 1,021.5 | 99.0 | 10.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 250.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,583.0 | 250.1 | 10.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 250.1 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.1 | 209.0 | 10.37× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,462.5 | 719.4 | 10.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,135.6 | 493.1 | 10.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 292.0 | 10.42× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 185,689.9 | 17,819.9 | 10.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,815.7 | 557.2 | 10.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,624.9 | 249.9 | 10.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,564.4 | 718.3 | 10.53× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,391.5 | 510.9 | 10.55× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,607.9 | 9,439.4 | 10.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.5 | 1,082.9 | 10.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,441.6 | 229.2 | 10.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,665.9 | 250.1 | 10.66× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,659.6 | 717.7 | 10.67× faster |
| 3D vector squared distance | pre-existing rows | 610.8 | 57.0 | 10.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,710.6 | 719.6 | 10.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,202.1 | 204.2 | 10.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,982.7 | 554.5 | 10.79× faster |
| linspace: dtype=float64 | 512 samples | 2,975.0 | 275.0 | 10.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 292.0 | 10.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.0 | 292.0 | 10.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,373.6 | 495.5 | 10.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 292.0 | 10.85× faster |
| squared distance | 3 elements | 629.5 | 58.0 | 10.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,270.6 | 208.2 | 10.91× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 79,764.0 | 7,305.7 | 10.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 79,722.0 | 7,263.6 | 10.98× faster |
| argwhere | 3 elements | 1,258.6 | 114.6 | 10.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,292.2 | 208.5 | 10.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,124.9 | 375.1 | 11.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 249.8 | 11.01× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,871.2 | 621.2 | 11.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 229.5 | 11.08× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,161.4 | 822.9 | 11.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 208.8 | 11.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,656.8 | 506.2 | 11.17× faster |
| 2D vector squared distance | pre-existing rows | 608.9 | 54.5 | 11.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,334.1 | 208.2 | 11.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.4 | 208.0 | 11.22× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,894.9 | 168.9 | 11.22× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,131.0 | 189.6 | 11.24× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,483.5 | 131.7 | 11.27× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,111.0 | 540.8 | 11.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.1 | 250.1 | 11.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,833.1 | 250.1 | 11.33× faster |
| distance | 3 elements | 944.6 | 83.2 | 11.36× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,604.8 | 140.6 | 11.41× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,814.0 | 509.3 | 11.42× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,526.9 | 920.7 | 11.43× faster |
| 3D vector distance | pre-existing rows | 934.9 | 81.4 | 11.48× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,709.6 | 409.2 | 11.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.9 | 250.1 | 11.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,213.6 | 21,066.7 | 11.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,804.2 | 241.7 | 11.60× faster |
| 3D vector length (norm) | pre-existing rows | 660.3 | 56.9 | 11.61× faster |
| Output reuse: isneginf | 8 × 3, float64 | 765.4 | 65.8 | 11.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,395.6 | 292.0 | 11.63× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 206,711.4 | 17,759.6 | 11.64× faster |
| linalg.norm | 3 elements | 673.4 | 57.8 | 11.66× faster |
| 2D vector distance | pre-existing rows | 931.3 | 79.9 | 11.66× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,317.9 | 541.7 | 11.66× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,991.5 | 20,973.2 | 11.68× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,681.0 | 400.7 | 11.68× faster |
| Arguments: size axis | 512 × 3, float64 | 1,279.1 | 108.4 | 11.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,285.4 | 1,210.4 | 11.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,458.9 | 208.2 | 11.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,372.8 | 20,754.5 | 11.82× faster |
| var | 1,024 elements | 5,209.4 | 440.2 | 11.83× faster |
| 2D vector length (norm) | pre-existing rows | 661.3 | 55.8 | 11.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,151.0 | 770.9 | 11.87× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 246,412.9 | 20,722.7 | 11.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,918.6 | 748.0 | 11.92× faster |
| any | 3 elements | 1,093.4 | 91.6 | 11.94× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 8,916.7 | 746.0 | 11.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,499.9 | 209.1 | 11.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,499.9 | 209.1 | 11.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.1 | 209.1 | 11.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.9 | 208.5 | 11.99× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,220.6 | 20,752.6 | 12.01× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 208.2 | 12.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.1 | 208.0 | 12.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 204.2 | 12.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,521.0 | 208.8 | 12.07× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,616.5 | 20,673.5 | 12.07× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,185.3 | 98.1 | 12.08× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 149,310.8 | 12,291.5 | 12.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.6 | 209.1 | 12.16× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 149,091.2 | 12,259.1 | 12.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,541.0 | 208.8 | 12.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,541.5 | 208.8 | 12.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 149,176.2 | 12,257.7 | 12.17× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 149,484.0 | 12,278.3 | 12.17× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 149,258.4 | 12,253.2 | 12.18× faster |
| linspace: retstep=True | 8 samples | 2,389.6 | 195.9 | 12.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,080.2 | 88.5 | 12.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,172.9 | 587.5 | 12.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,541.9 | 208.2 | 12.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.2 | 333.2 | 12.26× faster |
| Arguments: sort axis | 512 × 3, float64 | 53,016.7 | 4,312.5 | 12.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,089.9 | 88.6 | 12.29× faster |
| Arguments: size axis | 8 × 3, float64 | 1,265.5 | 102.5 | 12.35× faster |
| linspace: endpoint=False | 8 samples | 2,225.0 | 179.2 | 12.42× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,015.2 | 161.2 | 12.50× faster |
| std | 1,024 elements | 5,504.7 | 440.0 | 12.51× faster |
| Arguments: unique options | 8 elements | 7,489.3 | 597.9 | 12.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,554.2 | 591.6 | 12.77× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 352,583.2 | 27,483.4 | 12.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.1 | 250.1 | 12.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.1 | 250.1 | 12.83× faster |
| unique: return counts | 8 elements | 4,337.5 | 337.5 | 12.85× faster |
| tile | 3 elements | 1,594.8 | 123.1 | 12.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,085.4 | 237.5 | 12.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 358,908.4 | 27,475.0 | 13.06× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,228.3 | 857.7 | 13.09× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 360,850.0 | 27,533.4 | 13.11× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,363.0 | 783.0 | 13.23× faster |
| mean | 3 elements | 1,358.2 | 102.3 | 13.28× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,152.7 | 3,014.0 | 13.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 366,458.4 | 27,500.0 | 13.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.1 | 208.8 | 13.37× faster |
| nansum | 1,024 elements, finite/NaN | 4,068.7 | 303.5 | 13.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,625.0 | 417.0 | 13.49× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,111.4 | 2,972.3 | 13.49× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,517.2 | 186.5 | 13.50× faster |
| roll | 3 elements | 3,225.8 | 237.7 | 13.57× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 135,450.0 | 9,975.0 | 13.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,687.6 | 416.0 | 13.67× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,685.6 | 11,664.6 | 13.78× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,777.0 | 11,654.7 | 13.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 250.1 | 13.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,458.0 | 250.1 | 13.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 321,656.6 | 23,090.0 | 13.93× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,493.5 | 21,024.1 | 13.96× faster |
| linspace: dtype=float64 | 8 samples | 2,568.8 | 183.4 | 14.01× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 324,112.1 | 23,090.5 | 14.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 209.1 | 14.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,270.5 | 375.1 | 14.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 297,642.1 | 21,172.5 | 14.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,918.5 | 20,903.7 | 14.06× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 297,462.2 | 21,139.5 | 14.07× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 405,233.2 | 28,700.0 | 14.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,958.1 | 416.0 | 14.32× faster |
| nanmin | 3 elements, finite/NaN | 1,539.1 | 106.9 | 14.40× faster |
| nanmax | 3 elements, finite/NaN | 1,531.4 | 106.1 | 14.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,020.4 | 417.0 | 14.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 308,939.6 | 21,234.8 | 14.55× faster |
| all | 3 elements | 1,066.5 | 73.2 | 14.58× faster |
| normalize | 3 elements | 1,073.9 | 73.6 | 14.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,587.4 | 23,053.4 | 14.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 308,394.8 | 21,082.5 | 14.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,847.9 | 23,055.5 | 14.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 309,877.1 | 20,963.9 | 14.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,791.1 | 2,546.0 | 14.84× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 313,944.7 | 20,976.8 | 14.97× faster |
| 3D vector normalization | pre-existing rows | 1,077.0 | 71.9 | 14.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,625.0 | 375.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,625.1 | 374.9 | 15.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,292.0 | 417.0 | 15.09× faster |
| Output reuse: isposinf | 8 × 3, float64 | 994.6 | 65.8 | 15.11× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,393.7 | 92.2 | 15.12× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,758.4 | 20,477.8 | 15.13× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,688.7 | 176.9 | 15.20× faster |
| 2D vector normalization | pre-existing rows | 1,076.8 | 70.8 | 15.21× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,289.9 | 20,388.6 | 15.27× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,939.6 | 191.7 | 15.33× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 19,733.2 | 1,283.4 | 15.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,228.9 | 334.1 | 15.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.1 | 375.0 | 15.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,979.4 | 374.9 | 15.95× faster |
| sum | 128 values, packed bool | 1,240.5 | 77.7 | 15.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,333.9 | 334.1 | 15.96× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,678.0 | 167.5 | 15.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 375.0 | 16.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 56,183.4 | 3,475.0 | 16.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,062.4 | 374.9 | 16.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,932.7 | 20,942.5 | 16.18× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,558.0 | 20,909.5 | 16.19× faster |
| any | 1,024 elements | 1,490.6 | 91.0 | 16.37× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,073.0 | 309.2 | 16.41× faster |
| Output reuse: var | 8 × 3, float64 | 4,945.9 | 298.4 | 16.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,562.4 | 332.9 | 16.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,584.0 | 334.0 | 16.72× faster |
| Arguments: var correction | 8 × 3, float64 | 4,981.8 | 297.9 | 16.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,292.0 | 375.1 | 16.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.1 | 375.0 | 17.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,019.2 | 118.2 | 17.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,707.8 | 334.1 | 17.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,708.1 | 332.9 | 17.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,350.9 | 310.6 | 17.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,186.8 | 241.6 | 17.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,918.5 | 282.4 | 17.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,161.8 | 20,940.6 | 17.58× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,984.8 | 20,902.9 | 17.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,304.5 | 299.1 | 17.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,229.5 | 292.0 | 17.91× faster |
| Arguments: std correction | 8 × 3, float64 | 5,338.4 | 297.8 | 17.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,979.6 | 332.9 | 17.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,250.1 | 292.0 | 17.98× faster |
| linspace | 3 elements | 2,290.4 | 127.3 | 17.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,041.0 | 333.5 | 18.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,291.4 | 292.0 | 18.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,666.1 | 312.5 | 18.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,041.5 | 332.9 | 18.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,062.0 | 334.0 | 18.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 22,822.9 | 1,250.0 | 18.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,333.0 | 292.0 | 18.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.9 | 292.0 | 18.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 22,869.8 | 1,244.9 | 18.37× faster |
| Array protocol: contains | 3 int64 elements | 941.0 | 51.0 | 18.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.1 | 332.9 | 18.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,311.4 | 282.5 | 18.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,270.5 | 332.9 | 18.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,312.0 | 334.0 | 18.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,312.5 | 332.9 | 18.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,562.6 | 292.1 | 19.04× faster |
| random.randint | 3 elements | 2,234.8 | 117.3 | 19.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,375.1 | 334.1 | 19.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,583.5 | 292.2 | 19.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,604.5 | 292.2 | 19.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,604.0 | 292.0 | 19.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,999.9 | 312.6 | 19.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 312.5 | 19.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,645.9 | 292.0 | 19.34× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,966.2 | 1,443.2 | 19.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,666.4 | 292.0 | 19.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.1 | 292.2 | 19.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,490.7 | 124.8 | 19.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,916.5 | 292.0 | 20.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,958.6 | 292.2 | 20.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,564.6 | 320.8 | 20.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 292.0 | 20.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,020.5 | 292.2 | 20.60× faster |
| nansum | 3 elements, finite/NaN | 2,094.3 | 100.1 | 20.92× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,854.2 | 133.3 | 21.41× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 27,558.4 | 1,283.4 | 21.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,429.2 | 600.0 | 22.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 67,278.0 | 2,972.3 | 22.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 67,152.7 | 2,958.3 | 22.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,283.5 | 96.6 | 23.65× faster |
| unique | 3 elements | 3,667.1 | 143.4 | 25.58× faster |
| random.seed | seed value | 1,518.8 | 58.4 | 25.99× faster |
| coplanar: integer points | 576 elements | 19,123.9 | 705.5 | 27.11× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,343.9 | 307.3 | 27.15× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,342.8 | 306.8 | 27.20× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,312.9 | 332.6 | 28.00× faster |
| unique: axis=0, return counts | 8 × 2 | 14,618.7 | 516.7 | 28.30× faster |
| unique: axis=0, return index | 8 × 2 | 12,810.4 | 450.0 | 28.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,190.7 | 147.1 | 28.49× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,668.8 | 616.7 | 28.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,472.9 | 524.2 | 29.52× faster |
| allclose | 3 elements | 8,324.7 | 269.0 | 30.95× faster |
| var | 3 elements | 4,456.1 | 143.6 | 31.02× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,486.0 | 232.3 | 32.23× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,484.8 | 229.1 | 32.68× faster |
| std | 3 elements | 4,774.0 | 145.0 | 32.92× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,432.2 | 255.9 | 32.95× faster |
| isclose | 3 elements | 7,442.5 | 201.8 | 36.89× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,585.4 | 1,249.6 | 49.28× faster |
| Array protocol: repr | 3 int64 elements | 9,898.1 | 81.7 | 121.17× faster |
| cross | 3 elements | 9,507.3 | 73.0 | 130.27× faster |
| 3D vector cross product | pre-existing rows | 9,380.8 | 71.7 | 130.87× faster |
| coplanar | 4 points | 11,814.2 | 64.9 | 182.05× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,278.9 | 134.5 | 187.98× faster |
| coplanar | 1,024 points | 708,967.4 | 1,090.6 | 650.06× faster |
| get vector math | Python setting | — | 41.9 | — |
| set vector math | Python setting | — | 36.9 | — |
| vector math | Python setting | — | 751.8 | — |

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

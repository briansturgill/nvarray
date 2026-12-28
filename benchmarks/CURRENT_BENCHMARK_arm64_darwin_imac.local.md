# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-28 15:42 MST on **imac.local**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4804/5042**
Output reuse at or above 2.0× NumPy: **820/1372**
Median nvarray vs NumPy: **2.89× faster** · Average nvarray vs NumPy: **4.27× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,188.5 | 63,821.7 | 2.75× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,466.8 | 32,583.4 | 2.25× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,458.4 | 32,466.8 | 2.25× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,107.8 | 33,358.0 | 2.21× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,500.0 | 35,683.4 | 2.04× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,516.6 | 35,658.2 | 2.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,150.0 | 20,091.6 | 1.80× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,075.0 | 32,350.0 | 1.79× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,075.0 | 32,250.0 | 1.78× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,191.8 | 19,941.6 | 1.78× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,316.6 | 19,983.4 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 279.2 | 491.7 | 1.76× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,325.0 | 19,833.2 | 1.75× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 271.9 | 473.6 | 1.74× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,900.0 | 35,425.0 | 1.69× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,916.6 | 35,416.8 | 1.69× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,641.8 | 20,483.2 | 1.62× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,641.8 | 20,425.0 | 1.62× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,808.4 | 20,341.6 | 1.59× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,816.8 | 20,316.6 | 1.59× slower |
| interp **NumPy wins** | 1,024 elements | 4,859.7 | 7,506.9 | 1.54× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,543.7 | 8,521.0 | 1.54× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,258.4 | 22,958.4 | 1.50× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,291.6 | 22,900.0 | 1.50× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,558.9 | 2,314.8 | 1.48× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,350.0 | 26,075.0 | 1.42× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,300.0 | 25,925.0 | 1.42× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,583.2 | 22,850.0 | 1.38× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,575.0 | 22,833.4 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,825.0 | 19,750.0 | 1.33× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,808.4 | 19,608.4 | 1.32× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,958.4 | 19,658.4 | 1.31× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,925.0 | 19,600.0 | 1.31× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,445.7 | 3,151.4 | 1.29× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,597.4 | 4,627.7 | 1.29× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,341.6 | 2,997.9 | 1.28× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,233.4 | 23,308.2 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,250.0 | 23,308.2 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,266.8 | 23,225.0 | 1.27× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,291.8 | 23,250.0 | 1.27× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,816.6 | 24,900.0 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,816.6 | 24,875.0 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,341.8 | 20,233.2 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,333.4 | 20,166.6 | 1.23× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,441.6 | 20,200.0 | 1.23× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,441.6 | 20,166.6 | 1.23× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,581.3 | 3,148.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,308.2 | 25,666.6 | 1.20× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,166.6 | 13,425.0 | 1.20× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,183.4 | 13,425.0 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,850.0 | 22,541.6 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,916.6 | 22,583.2 | 1.19× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,283.4 | 13,425.0 | 1.19× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,608.4 | 25,650.0 | 1.19× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,316.6 | 13,391.6 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,889.0 | 58,833.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,069.7 | 58,958.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,111.1 | 58,847.3 | 1.17× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,972.3 | 58,638.6 | 1.17× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,707.5 | 10,182.2 | 1.17× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,713.0 | 10,179.4 | 1.17× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,055.7 | 58,291.6 | 1.16× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,083.3 | 58,166.6 | 1.16× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,083.3 | 58,097.4 | 1.16× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,333.3 | 58,277.7 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,125.0 | 19,805.7 | 1.16× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,152.6 | 19,777.7 | 1.15× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 42,069.6 | 47,555.7 | 1.13× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,075.0 | 22,641.8 | 1.13× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,141.6 | 22,650.0 | 1.12× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 398.1 | 447.7 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,166.7 | 19,291.7 | 1.12× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,782.5 | 14,362.9 | 1.12× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,416.0 | 6,083.2 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,166.7 | 19,194.3 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 458.4 | 512.5 | 1.12× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 397.7 | 444.2 | 1.12× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,263.7 | 19,264.0 | 1.12× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,291.7 | 19,291.7 | 1.12× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 398.1 | 444.0 | 1.12× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 398.5 | 444.2 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,236.4 | 19,194.3 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,416.7 | 19,347.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,916.7 | 55,388.7 | 1.11× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,277.7 | 19,166.6 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,902.7 | 55,263.7 | 1.11× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,375.0 | 19,236.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,319.3 | 19,041.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,375.1 | 19,041.7 | 1.10× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 459.8 | 502.9 | 1.09× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,125.0 | 6,697.9 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,333.3 | 18,944.3 | 1.09× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,119.7 | 6,687.5 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,416.7 | 19,013.6 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,513.7 | 19,097.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,416.7 | 18,972.4 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,444.3 | 18,986.0 | 1.09× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,585.7 | 3,882.1 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,583.3 | 19,013.6 | 1.08× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,595.9 | 3,887.1 | 1.08× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 53,575.0 | 57,833.4 | 1.08× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,598.2 | 3,881.9 | 1.08× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,472.3 | 44,735.9 | 1.08× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 53,741.6 | 57,766.8 | 1.07× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,069.3 | 44,083.3 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,180.7 | 44,111.0 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,222.3 | 44,110.9 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,250.0 | 44,125.0 | 1.07× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,264.0 | 44,097.0 | 1.07× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 41,513.7 | 44,361.0 | 1.07× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,542.6 | 5,922.7 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,305.6 | 44,125.0 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,633.4 | 13,483.2 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,650.0 | 13,475.0 | 1.07× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 43.3 | 46.1 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 399.6 | 424.2 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 400.2 | 424.8 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 400.2 | 424.6 | 1.06× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,775.0 | 23,083.4 | 1.06× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,758.4 | 23,058.4 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,236.4 | 18,263.9 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,358.4 | 24,750.0 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,741.8 | 23,025.0 | 1.06× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 401.2 | 424.8 | 1.06× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,325.0 | 24,675.0 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,264.0 | 18,250.0 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,741.6 | 13,458.4 | 1.06× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 43.3 | 45.7 | 1.06× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,850.0 | 23,050.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,750.0 | 13,450.0 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,964.1 | 6,281.2 | 1.05× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 106,449.2 | 112,089.5 | 1.05× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,808.4 | 13,483.2 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,961.2 | 6,271.0 | 1.05× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 106,482.0 | 111,977.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,808.4 | 13,466.6 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,957.2 | 6,236.4 | 1.05× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,952.2 | 6,230.2 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,954.3 | 6,224.5 | 1.05× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,958.7 | 6,228.4 | 1.05× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 400.6 | 418.8 | 1.05× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,257.5 | 9,675.0 | 1.05× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 401.7 | 419.6 | 1.04× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,966.7 | 6,229.5 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.4 | 417.5 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.0 | 417.5 | 1.04× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,988.1 | 6,232.5 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.8 | 417.1 | 1.04× slower |
| determinant **NumPy wins** | 32 × 32 | 4,767.1 | 4,958.3 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.6 | 416.5 | 1.04× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 106,736.0 | 110,722.4 | 1.04× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,016.8 | 6,235.2 | 1.04× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,014.3 | 6,232.5 | 1.04× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 106,736.0 | 110,527.7 | 1.04× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,786.2 | 11,165.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 59.6 | 61.7 | 1.04× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,244.9 | 6,463.5 | 1.04× slower |
| linalg.det **NumPy wins** | 32 × 32 | 4,789.2 | 4,956.0 | 1.03× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,783.8 | 11,157.9 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.5 | 61.5 | 1.03× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 6,085.5 | 6,280.4 | 1.03× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,112.4 | 6,297.7 | 1.03× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 407.9 | 419.2 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 6,079.9 | 6,244.5 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 6,086.3 | 6,248.9 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,719.0 | 8,951.4 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,724.9 | 8,956.4 | 1.03× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 408.3 | 419.2 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 6,086.8 | 6,247.6 | 1.03× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,678.6 | 8,905.7 | 1.03× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,722.7 | 8,949.5 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,723.9 | 8,948.7 | 1.03× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,726.3 | 8,947.5 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,723.8 | 8,942.7 | 1.03× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,724.8 | 8,943.0 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,725.2 | 8,942.2 | 1.02× slower |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,312.5 | 6,468.7 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,727.5 | 8,940.6 | 1.02× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,734.9 | 8,947.9 | 1.02× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,727.9 | 8,939.2 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,735.3 | 8,945.4 | 1.02× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,723.9 | 8,931.8 | 1.02× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,720.3 | 8,927.9 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 10,909.4 | 11,164.3 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 76,471.7 | 78,243.3 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,347.4 | 110,791.7 | 1.02× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,236.4 | 110,653.0 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,277.7 | 110,625.0 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 6,111.8 | 6,242.2 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 6,115.4 | 6,243.8 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 6,111.6 | 6,239.7 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,943.9 | 11,166.9 | 1.02× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,402.6 | 110,611.0 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 6,113.8 | 6,238.1 | 1.02× slower |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,338.6 | 6,463.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.3 | 60.3 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 76,545.0 | 77,796.7 | 1.02× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 8,822.5 | 8,963.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.3 | 60.2 | 1.02× slower |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 6,406.2 | 6,505.3 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,826.0 | 8,961.4 | 1.02× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,833.7 | 8,964.6 | 1.01× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 8,825.7 | 8,956.0 | 1.01× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 8,833.6 | 8,961.7 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,824.9 | 8,952.7 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 99 × 331, int64, transposed | 8,833.8 | 8,960.5 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,823.9 | 8,945.9 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 77,177.5 | 78,232.5 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,864.9 | 8,981.1 | 1.01× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,552.3 | 27,911.5 | 1.01× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,826.3 | 13,999.0 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 8,869.7 | 8,974.8 | 1.01× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 3,708.1 | 3,750.0 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,858.2 | 8,957.9 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,873.8 | 8,973.1 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 8,870.3 | 8,967.1 | 1.01× slower |
| Column-major output: add **NumPy wins** | 99 × 331, float64, transposed | 8,871.7 | 8,964.9 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,137.0 | 7,208.3 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,870.0 | 8,958.5 | 1.01× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 6,175.5 | 6,235.1 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 8,875.5 | 8,961.0 | 1.01× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,958.4 | 19,133.4 | 1.01× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 27,593.1 | 27,846.9 | 1.01× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 74,970.0 | 75,647.5 | 1.01× slower |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 6,192.7 | 6,244.8 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,527.1 | 7,585.4 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,515.7 | 7,572.8 | 1.01× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 18,975.0 | 19,108.4 | 1.01× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,531.9 | 9,597.9 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 75,225.8 | 75,670.0 | 1.01× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 74,973.3 | 75,379.2 | 1.01× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 9,622.3 | 9,668.1 | 1.00× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,000.5 | 14,056.9 | 1.00× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 75,194.2 | 75,452.5 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,875.1 | 12,917.0 | 1.00× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 75,117.5 | 75,319.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 37.3 | 37.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 37.3 | 37.3 | 1.00× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,944.4 | 40,930.6 | 1.00× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 75,124.2 | 75,093.3 | 1.00× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,214.3 | 7,208.4 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,131.0 | 7,125.0 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,241.8 | 50,175.0 | 1.00× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 75,677.5 | 75,525.8 | 1.00× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,237.5 | 75,041.7 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,283.4 | 50,133.4 | 1.00× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 75,536.7 | 75,299.2 | 1.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,260.4 | 6,239.6 | 1.00× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 41,013.7 | 40,875.0 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,408.4 | 50,225.0 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,238.1 | 7,208.3 | 1.00× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 75,887.5 | 75,539.2 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 75,446.7 | 75,065.8 | 1.01× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 75,477.5 | 75,063.3 | 1.01× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 75,542.5 | 75,075.8 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,657.5 | 8,600.8 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,541.6 | 50,183.4 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,617.5 | 8,542.5 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 78,961.7 | 78,265.8 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,321.5 | 7,255.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,583.1 | 21,375.0 | 1.01× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,296.9 | 6,229.1 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,208.4 | 7,125.0 | 1.01× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,344.4 | 1,327.9 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 8,615.0 | 8,508.3 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,113.0 | 7,023.9 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 7,095.1 | 7,005.8 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,042.0 | 12,875.1 | 1.01× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,619.2 | 8,507.5 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,308.4 | 49,633.4 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 131,999.8 | 130,196.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,563.6 | 6,473.0 | 1.01× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 8,598.3 | 8,479.2 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,000.1 | 11,833.0 | 1.01× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,608.3 | 8,488.3 | 1.01× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 447.7 | 441.5 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,638.3 | 8,516.7 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,641.7 | 8,515.8 | 1.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,395.9 | 6,302.1 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,158.4 | 51,391.8 | 1.01× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 76,635.0 | 75,508.3 | 1.01× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,983.4 | 29,516.8 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,238.1 | 7,125.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,389.3 | 10,225.8 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,709.2 | 7,585.2 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,458.2 | 15,208.4 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,250.0 | 51,400.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 9,875.0 | 9,707.9 | 1.02× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 13,666.6 | 13,433.4 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,315.4 | 7,190.4 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,008.4 | 32,441.6 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 30,000.0 | 29,483.4 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,475.0 | 15,208.4 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,750.1 | 21,375.0 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,704.2 | 8,553.3 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,466.6 | 49,591.8 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,698.3 | 8,545.8 | 1.02× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,230.8 | 1,209.2 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,696.7 | 8,543.3 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,625.0 | 11,417.1 | 1.02× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,022.5 | 1,004.2 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,628.3 | 8,472.5 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,718.3 | 8,560.8 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 76,995.8 | 75,600.8 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,701.7 | 8,543.3 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,383.4 | 15,100.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,483.2 | 49,550.0 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,680.8 | 8,520.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,375.0 | 51,375.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,566.6 | 49,600.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 11,789.6 | 11,560.5 | 1.02× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,651.7 | 8,483.3 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,475.0 | 51,450.0 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,408.4 | 15,100.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,623.3 | 9,429.2 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,466.6 | 51,400.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,000.0 | 26,450.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,183.4 | 20,750.0 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,711.7 | 8,532.5 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,688.3 | 8,507.5 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,632.5 | 9,431.7 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,025.0 | 26,458.4 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,008.4 | 26,441.6 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,425.0 | 15,100.0 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,183.4 | 51,083.4 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,175.0 | 20,725.0 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,008.4 | 26,433.4 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,000.0 | 26,425.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,000.0 | 26,416.6 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,416.6 | 15,075.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,100.0 | 26,483.4 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 30,175.0 | 29,483.2 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,933.2 | 32,175.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,473.9 | 6,324.5 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,040.3 | 5,897.8 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,716.6 | 51,466.6 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,657.5 | 9,426.7 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,100.0 | 26,450.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 30,200.0 | 29,475.0 | 1.02× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 29,991.6 | 29,266.8 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,966.6 | 32,158.4 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,958.4 | 32,141.6 | 1.03× faster |
| arcsinh | 1,024 elements | 7,259.2 | 7,076.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,166.5 | 12,833.2 | 1.03× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 79,832.5 | 77,804.2 | 1.03× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 13,791.6 | 13,433.4 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,016.6 | 29,225.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,270.5 | 12,916.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,757.0 | 9,494.6 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,158.4 | 26,408.4 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 447.9 | 435.4 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,082.8 | 18,548.9 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,350.0 | 20,750.0 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,158.4 | 26,391.6 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,533.4 | 51,050.0 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,616.6 | 15,175.0 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 448.3 | 435.6 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,727.5 | 9,450.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,417.1 | 12,062.5 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,608.2 | 15,158.4 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,158.4 | 26,375.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 205.1 | 199.1 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,375.0 | 20,750.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,183.4 | 26,383.4 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,550.0 | 15,091.8 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 448.5 | 435.2 | 1.03× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,416.6 | 9,135.4 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,833.0 | 11,479.5 | 1.03× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,591.8 | 15,116.6 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,350.0 | 32,325.0 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,208.4 | 32,175.0 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,746.7 | 9,441.7 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,024.2 | 991.7 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,191.8 | 29,225.0 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,183.2 | 29,216.6 | 1.03× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,608.4 | 15,108.2 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,241.6 | 32,175.0 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,525.0 | 17,925.0 | 1.03× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,432.2 | 9,125.0 | 1.03× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,826.5 | 7,571.0 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 76,435.0 | 73,925.8 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,350.0 | 26,441.6 | 1.03× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,525.0 | 17,908.4 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,450.0 | 20,725.0 | 1.03× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,029.2 | 994.2 | 1.04× faster |
| arcsin | 1,024 elements | 4,524.2 | 4,369.5 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,375.0 | 26,433.4 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,275.0 | 32,116.6 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,584.0 | 9,249.9 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,937.6 | 8,625.0 | 1.04× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,861.0 | 44,222.4 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,616.6 | 15,058.4 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,575.0 | 17,908.4 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,742.5 | 9,392.5 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,433.2 | 26,441.6 | 1.04× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 45,888.7 | 44,222.4 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,575.0 | 17,900.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,124.9 | 9,750.0 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,433.4 | 26,408.2 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,810.8 | 9,444.2 | 1.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,427.1 | 9,072.9 | 1.04× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,819.2 | 9,446.7 | 1.04× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,810.8 | 9,438.3 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,411.5 | 9,052.1 | 1.04× faster |
| arctan2 | 1,024 elements | 6,877.8 | 6,613.9 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,640.1 | 9,269.2 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,311.7 | 5,106.1 | 1.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,421.9 | 9,057.3 | 1.04× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,416.6 | 9,052.1 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,575.0 | 20,733.4 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,125.1 | 9,729.5 | 1.04× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,442.7 | 9,072.9 | 1.04× faster |
| log1p | 1,024 elements | 4,583.4 | 4,401.7 | 1.04× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,432.4 | 9,057.3 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,415.9 | 9,041.4 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,374.9 | 9,000.1 | 1.04× faster |
| squared length | 16,384 values, stepped bool | 5,393.9 | 5,176.7 | 1.04× faster |
| ravel multi index | 3 elements | 611.4 | 586.6 | 1.04× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,437.5 | 4,250.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 46,639.0 | 44,666.6 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 46,722.4 | 44,736.0 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 46,694.3 | 44,708.3 | 1.04× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 46,638.6 | 44,639.0 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 46,694.7 | 44,666.7 | 1.05× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,658.4 | 20,716.6 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,683.4 | 20,716.8 | 1.05× faster |
| arccos | 1,024 elements | 4,086.8 | 3,903.2 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,166.1 | 8,750.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 141.5 | 134.9 | 1.05× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 46,833.3 | 44,555.7 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,662.6 | 5,379.3 | 1.05× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,680.3 | 44,333.3 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,458.5 | 7,082.9 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,611.4 | 44,264.0 | 1.05× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 51,533.8 | 48,886.9 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,722.4 | 44,291.7 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,653.1 | 44,194.4 | 1.06× faster |
| fmin | 1,024 elements | 512.8 | 485.7 | 1.06× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 82,891.7 | 78,506.7 | 1.06× faster |
| Contour: read-only buffer | 100 × 2, float64 | 316.7 | 299.8 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,020.4 | 7,583.5 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,249.9 | 7,791.9 | 1.06× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,591.2 | 6,221.9 | 1.06× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 82,643.3 | 77,952.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,145.5 | 8,625.0 | 1.06× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 82,770.0 | 77,917.5 | 1.06× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,113.6 | 6,693.2 | 1.06× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 318.7 | 299.8 | 1.06× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 797.5 | 749.4 | 1.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,484.0 | 2,332.5 | 1.06× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 451.9 | 423.7 | 1.07× faster |
| fmin.different | 1,024 elements | 495.2 | 464.0 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,167.0 | 8,584.0 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 450.2 | 421.5 | 1.07× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,147.7 | 6,681.8 | 1.07× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,343.8 | 8,734.4 | 1.07× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,159.1 | 6,678.1 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 17,180.7 | 16,014.0 | 1.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,502.9 | 2,332.7 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,169.2 | 8,541.7 | 1.07× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,146.0 | 4,792.1 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,233.2 | 17,900.0 | 1.07× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,126.7 | 8,490.8 | 1.07× faster |
| tan | 1,024 elements | 3,488.7 | 3,243.4 | 1.08× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,130.0 | 8,487.5 | 1.08× faster |
| sinh | 1,024 elements | 3,500.8 | 3,254.4 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,258.2 | 17,900.0 | 1.08× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 77,055.0 | 71,615.8 | 1.08× faster |
| arctan | 1,024 elements | 3,981.9 | 3,699.5 | 1.08× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,382.7 | 4,066.8 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 450.4 | 417.9 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,569.2 | 6,092.7 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,218.3 | 9,473.3 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,316.8 | 17,908.4 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,042.0 | 4,673.9 | 1.08× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,316.8 | 17,883.4 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,203.3 | 9,425.8 | 1.08× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,206.7 | 9,425.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 80.7 | 74.5 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,220.8 | 9,435.0 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,205.8 | 9,418.3 | 1.08× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,375.1 | 4,957.9 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 450.8 | 415.8 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,229.5 | 6,667.1 | 1.08× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,629.0 | 2,423.3 | 1.08× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 80,110.0 | 73,821.7 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 451.0 | 415.4 | 1.09× faster |
| searchsorted | 1,024 elements | 8,126.4 | 7,483.0 | 1.09× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,231.7 | 9,416.7 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,603.9 | 4,237.1 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 451.3 | 415.0 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,562.1 | 4,195.4 | 1.09× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,836.5 | 3,527.3 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.8 | 414.2 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 452.9 | 415.4 | 1.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,829.4 | 2,593.2 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.7 | 414.0 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.8 | 412.9 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,556.6 | 4,167.2 | 1.09× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 935.8 | 855.4 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.8 | 411.9 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,331.7 | 9,436.7 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,325.8 | 9,430.8 | 1.09× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,113.7 | 6,496.2 | 1.10× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,320.0 | 9,421.7 | 1.10× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,324.2 | 9,423.3 | 1.10× faster |
| in-place power | 1,024 elements | 729.6 | 665.9 | 1.10× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,345.8 | 9,435.8 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,416.6 | 8,583.1 | 1.10× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 10,328.3 | 9,412.5 | 1.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,835.3 | 2,583.3 | 1.10× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,989.8 | 49,185.9 | 1.10× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,823.9 | 8,038.7 | 1.10× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 10,333.3 | 9,410.0 | 1.10× faster |
| log10 | 1,024 elements | 3,583.9 | 3,259.5 | 1.10× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,102.3 | 6,458.3 | 1.10× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 17,263.7 | 15,694.3 | 1.10× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,106.0 | 6,458.3 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,355.0 | 9,407.5 | 1.10× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,132.6 | 6,477.3 | 1.10× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,406.7 | 9,447.5 | 1.10× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,106.1 | 6,446.9 | 1.10× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,132.6 | 6,465.9 | 1.10× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,352.5 | 9,381.7 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,400.8 | 8,515.8 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 453.5 | 410.6 | 1.10× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,410.8 | 8,517.5 | 1.10× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 17,500.0 | 15,833.3 | 1.11× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,501.7 | 8,595.8 | 1.11× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 10,414.2 | 9,417.5 | 1.11× faster |
| log2 | 1,024 elements | 3,303.0 | 2,986.6 | 1.11× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,764.6 | 46,794.8 | 1.11× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,413.3 | 9,410.0 | 1.11× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,932.4 | 136,337.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,785.8 | 10,638.8 | 1.11× faster |
| Array method: tolist | 3 elements | 108.4 | 97.8 | 1.11× faster |
| log | 1,024 elements | 3,249.5 | 2,930.3 | 1.11× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,291.6 | 14,666.6 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,577.0 | 135,372.5 | 1.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,581.7 | 136,202.1 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,107.4 | 135,369.6 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,334.1 | 9,249.9 | 1.12× faster |
| exp | 1,024 elements | 2,753.2 | 2,463.3 | 1.12× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,328.1 | 8,343.8 | 1.12× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,590.8 | 8,575.8 | 1.12× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,541.6 | 4,950.2 | 1.12× faster |
| Contour: read-only buffer | 12 × 2, float64 | 317.5 | 283.5 | 1.12× faster |
| Contour: read-only buffer | 36 × 2, float64 | 317.3 | 283.1 | 1.12× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,581.7 | 8,548.3 | 1.12× faster |
| expm1 | 1,024 elements | 3,240.9 | 2,890.4 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,652.7 | 3,256.2 | 1.12× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,416.7 | 15,472.1 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,947.6 | 7,947.8 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 304,555.9 | 270,228.8 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,945.2 | 58,434.9 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,206.0 | 269,463.8 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,451.8 | 46,453.9 | 1.13× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,783.4 | 13,083.2 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,800.0 | 13,066.6 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 197.1 | 173.9 | 1.13× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 15,196.2 | 13,387.3 | 1.14× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 305,055.5 | 268,706.4 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,943.5 | 268,089.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,272.8 | 52,984.2 | 1.14× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,013.6 | 3,527.7 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 424.0 | 372.5 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 424.6 | 372.5 | 1.14× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 689.1 | 604.5 | 1.14× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 424.0 | 371.9 | 1.14× faster |
| Contour: minimum identical | 16,384 elements | 3,312.5 | 2,899.3 | 1.14× faster |
| sin | 1,024 elements | 2,715.7 | 2,375.7 | 1.14× faster |
| Contour: minimum identical | 10,000 elements | 1,941.7 | 1,698.0 | 1.14× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,941.6 | 13,058.2 | 1.14× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,784.2 | 8,546.7 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 424.2 | 370.4 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,797.1 | 2,437.5 | 1.15× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,680.3 | 44,152.6 | 1.15× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 14,983.2 | 13,050.0 | 1.15× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,791.7 | 44,194.4 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,374.9 | 6,416.5 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,797.6 | 2,430.6 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 624.9 | 542.0 | 1.15× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 765,716.6 | 663,300.0 | 1.15× faster |
| cos | 1,024 elements | 2,792.9 | 2,418.7 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.1 | 792.1 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,801.6 | 2,416.7 | 1.16× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 82,881.7 | 71,482.5 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 674,725.0 | 581,166.8 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,733.4 | 1,491.7 | 1.16× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,041.6 | 6,053.1 | 1.16× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,691.6 | 15,183.4 | 1.17× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,691.6 | 15,183.2 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 499.9 | 1.17× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,046.6 | 129,470.1 | 1.17× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,604.4 | 13,375.2 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,686.0 | 38,167.3 | 1.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 150,109.2 | 128,080.0 | 1.17× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,683.4 | 128,475.7 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,242.5 | 1,059.2 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,152.7 | 45,291.7 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.0 | 1,045.5 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 53,305.6 | 45,388.9 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,007.5 | 5,965.9 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,255.8 | 1,069.2 | 1.17× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,075.4 | 129,433.9 | 1.17× faster |
| operator.divmod | 1,024 elements | 2,195.8 | 1,868.2 | 1.18× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 667,116.8 | 567,291.6 | 1.18× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,468.7 | 8,901.0 | 1.18× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 53,264.0 | 45,263.7 | 1.18× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,750.0 | 15,083.2 | 1.18× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,613.6 | 128,761.9 | 1.18× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,249.2 | 1,060.8 | 1.18× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,766.6 | 15,083.2 | 1.18× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,858.4 | 15,150.0 | 1.18× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,866.6 | 15,150.0 | 1.18× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 772,150.0 | 654,508.4 | 1.18× faster |
| Contour: isfinite all | 16,384 elements | 2,732.6 | 2,315.9 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,444.3 | 45,277.6 | 1.18× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,593.7 | 8,974.0 | 1.18× faster |
| Arguments: tobytes order | 512 × 3, float64 | 862.5 | 729.2 | 1.18× faster |
| hypot | 1,024 elements | 2,227.6 | 1,881.1 | 1.18× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,066.4 | 899.8 | 1.19× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,864.7 | 12,534.0 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,053.9 | 888.0 | 1.19× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,056.2 | 889.6 | 1.19× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 3,259.4 | 2,744.6 | 1.19× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,760.5 | 126,910.5 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,941.8 | 15,100.0 | 1.19× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,510.4 | 8,843.8 | 1.19× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 768,675.0 | 646,700.0 | 1.19× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,937.9 | 126,976.5 | 1.19× faster |
| integer divmod | 1,024 elements, int64 | 2,178.6 | 1,831.7 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,584.0 | 6,375.1 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,069.6 | 897.6 | 1.19× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,063.5 | 892.5 | 1.19× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,269.1 | 126,924.4 | 1.19× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 780,041.8 | 654,450.0 | 1.19× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,260.8 | 126,870.6 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 98.1 | 82.3 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,008.4 | 15,100.0 | 1.19× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,893.9 | 6,617.4 | 1.19× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,645.9 | 8,911.4 | 1.19× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 18,008.4 | 15,066.6 | 1.20× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,469.0 | 125,886.1 | 1.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,557.3 | 8,828.1 | 1.20× faster |
| Array method: transpose | 1,024 elements | 159.0 | 132.9 | 1.20× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,033.4 | 15,075.0 | 1.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,553.6 | 125,849.1 | 1.20× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,066.1 | 890.9 | 1.20× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,604.3 | 8,859.4 | 1.20× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,696.9 | 3,087.3 | 1.20× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 674,133.2 | 562,625.0 | 1.20× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,885.8 | 125,880.8 | 1.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,853.9 | 125,847.0 | 1.20× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,935.6 | 6,617.4 | 1.20× faster |
| Array method: transpose | 3 elements | 164.9 | 137.5 | 1.20× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,588.5 | 8,828.1 | 1.20× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,609.4 | 8,843.8 | 1.20× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 190.8 | 158.9 | 1.20× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,928.1 | 6,598.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.1 | 416.1 | 1.20× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 674,258.2 | 560,633.2 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,642.8 | 3,025.6 | 1.20× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,697.9 | 8,885.4 | 1.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,619.9 | 8,817.6 | 1.20× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 20,458.4 | 16,986.0 | 1.20× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,954.5 | 6,590.9 | 1.21× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,981.0 | 6,602.3 | 1.21× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,175.0 | 15,033.2 | 1.21× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,200.0 | 15,033.4 | 1.21× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,981.1 | 6,579.6 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,444.3 | 2,014.2 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,561.2 | 7,874.3 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 106.3 | 87.5 | 1.21× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,868.3 | 7,301.3 | 1.21× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,837.3 | 2,321.4 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,930.9 | 4,030.6 | 1.22× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 352.1 | 287.5 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 99.8 | 81.5 | 1.23× faster |
| Arguments: interp boundaries | 512 elements | 1,812.5 | 1,479.2 | 1.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,879.0 | 2,345.2 | 1.23× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,039.9 | 12,248.3 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,987.6 | 4,056.2 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,775.1 | 1,440.6 | 1.23× faster |
| argsort | 64 × 64, bool, strided axis 0 | 29,615.6 | 24,011.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,757.6 | 6,287.9 | 1.23× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,914.6 | 16,123.0 | 1.24× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,896.8 | 2,345.2 | 1.24× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,233.4 | 13,141.6 | 1.24× faster |
| Array method: reshape | 3 elements | 141.6 | 114.6 | 1.24× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,542.4 | 4,483.6 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,980.8 | 4,028.3 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,972.6 | 4,018.6 | 1.24× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,266.6 | 13,125.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,769.0 | 6,261.4 | 1.24× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,916.9 | 3,957.9 | 1.24× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,308.4 | 13,125.0 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,454.4 | 3,580.1 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,873.1 | 2,305.6 | 1.25× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,209.1 | 3,375.1 | 1.25× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 530,833.2 | 425,633.4 | 1.25× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,333.4 | 13,091.6 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,564.9 | 1,253.7 | 1.25× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,416.6 | 13,141.6 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 624.9 | 500.1 | 1.25× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,441.6 | 13,150.0 | 1.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,978.2 | 2,381.0 | 1.25× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,400.4 | 12,290.5 | 1.25× faster |
| integer mod | 1,024 elements, int64 | 1,802.8 | 1,438.5 | 1.25× faster |
| integer remainder | 1,024 elements, int64 | 1,802.4 | 1,437.8 | 1.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 242.2 | 193.1 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 80,958.4 | 64,555.7 | 1.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,942.5 | 2,345.2 | 1.25× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,055.3 | 64,555.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,194.3 | 64,569.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,124.9 | 64,486.0 | 1.26× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,920.6 | 2,321.4 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 80,944.3 | 64,305.7 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,069.4 | 64,388.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,152.7 | 64,444.3 | 1.26× faster |
| fmax | 1,024 elements | 512.8 | 407.2 | 1.26× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,916.6 | 6,284.1 | 1.26× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,912.9 | 6,280.3 | 1.26× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,875.0 | 3,072.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,263.7 | 64,388.9 | 1.26× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,525.0 | 13,083.4 | 1.26× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,533.2 | 13,083.2 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 395.5 | 1.26× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,815.2 | 1,434.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,594.6 | 5,210.1 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,500.0 | 21,708.3 | 1.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,053.6 | 2,406.8 | 1.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 2,980.1 | 2,345.2 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,948.4 | 2,319.4 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,281.9 | 8,086.0 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,287.5 | 8,089.2 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,942.4 | 2,313.5 | 1.27× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,086.8 | 3,211.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,611.3 | 21,694.3 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.0 | 1.27× faster |
| operator.floordiv | 1,024 elements | 1,589.2 | 1,248.0 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,666.7 | 63,347.3 | 1.27× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 537,925.0 | 422,183.4 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,555.7 | 21,625.0 | 1.27× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 539,858.4 | 423,633.2 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,653.0 | 21,694.6 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,833.4 | 63,375.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,819.7 | 63,361.3 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,763.7 | 21,764.0 | 1.28× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 474.2 | 371.7 | 1.28× faster |
| Contour: isfinite all | 10,000 elements | 1,512.5 | 1,185.4 | 1.28× faster |
| squared length | 16,384 values, packed bool | 739.5 | 579.5 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,583.3 | 21,611.3 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,072.9 | 9,453.1 | 1.28× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 473.1 | 370.4 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 80,680.7 | 63,166.6 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,027.7 | 63,430.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,638.6 | 21,625.0 | 1.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,100.7 | 3,208.3 | 1.28× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,097.2 | 3,204.9 | 1.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,093.3 | 2,418.6 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 80,861.4 | 63,222.3 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,122.5 | 4,784.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,736.0 | 21,666.7 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 80,889.0 | 63,152.6 | 1.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,008.0 | 2,347.2 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,962.3 | 2,311.5 | 1.28× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,130.1 | 9,463.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,041.7 | 63,222.1 | 1.28× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,924.3 | 3,060.6 | 1.28× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 535,233.4 | 417,366.6 | 1.28× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,090.3 | 3,189.2 | 1.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,105.9 | 3,199.6 | 1.28× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 473.7 | 369.2 | 1.28× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,102.4 | 3,192.7 | 1.28× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,092.0 | 3,182.3 | 1.29× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,479.2 | 8,927.0 | 1.29× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,105.9 | 3,191.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,527.7 | 21,361.4 | 1.29× faster |
| Contour: minimum identical | 4,096 elements | 953.1 | 739.6 | 1.29× faster |
| count nonzero | 16,384 values, packed bool | 739.4 | 573.6 | 1.29× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,497.7 | 40,696.9 | 1.29× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,166.7 | 9,427.0 | 1.29× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 473.1 | 366.5 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.1 | 130.9 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,597.3 | 21,361.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,514.0 | 21,291.7 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,039.7 | 2,351.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,750.0 | 21,458.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,815.4 | 8,363.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,680.7 | 21,402.6 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,597.3 | 21,305.6 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,597.3 | 21,291.7 | 1.30× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 12,192.7 | 9,406.2 | 1.30× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,257.8 | 12,537.5 | 1.30× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 794.4 | 611.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,750.0 | 21,361.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 541.8 | 417.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,043.7 | 2,341.2 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,881.0 | 8,369.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,809.6 | 8,309.6 | 1.30× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,475.9 | 1,902.1 | 1.30× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,475.8 | 1,898.9 | 1.30× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,976.3 | 8,410.7 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 363,390.4 | 278,310.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,875.0 | 8,321.4 | 1.31× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,404.1 | 16,375.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,916.7 | 8,351.2 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 698.3 | 534.2 | 1.31× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,593.7 | 8,854.1 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,875.0 | 8,303.6 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 10,922.7 | 8,315.4 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,887.0 | 8,279.7 | 1.31× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,306.6 | 391,808.9 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,000.0 | 8,363.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 85.4 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 573,891.6 | 435,383.4 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,928.6 | 8,279.9 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 364,952.8 | 276,032.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 10,922.6 | 8,256.0 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,435.1 | 389,557.3 | 1.32× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,458.4 | 434,083.2 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,970.3 | 8,279.9 | 1.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 364,331.8 | 274,975.2 | 1.32× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,394.2 | 1,051.7 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 363,449.6 | 274,125.4 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,946.4 | 8,250.0 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,767.4 | 390,187.6 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 106.7 | 80.2 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,065.6 | 8,315.6 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 514,911.7 | 386,657.9 | 1.33× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 318,033.2 | 238,675.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 499.9 | 375.1 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.1 | 375.1 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 374.9 | 1.33× faster |
| Array method: ravel | 1,024 elements | 95.2 | 71.4 | 1.33× faster |
| Array method: ravel | 3 elements | 95.2 | 71.4 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 11,083.3 | 8,297.7 | 1.34× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,820.8 | 8,025.6 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,037.8 | 6,700.7 | 1.35× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,829.6 | 8,025.2 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 832.8 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,041.7 | 6,689.5 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.0 | 100.6 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 9,117.4 | 6,731.1 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,102.3 | 6,719.7 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,590.9 | 6,333.4 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,450.5 | 1,068.5 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,537.9 | 6,287.9 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,522.7 | 6,276.5 | 1.36× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,152.5 | 3,052.2 | 1.36× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,233.1 | 3,111.3 | 1.36× faster |
| zeros | 1,024 elements | 235.4 | 172.8 | 1.36× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 653,425.0 | 479,391.6 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,060.8 | 2,968.7 | 1.37× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,333.3 | 1,703.0 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,896.2 | 7,221.8 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,628.7 | 6,295.4 | 1.37× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 162,239.2 | 118,324.2 | 1.37× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,062.5 | 2,961.8 | 1.37× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,150.0 | 19,775.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.2 | 1.37× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,183.4 | 19,775.0 | 1.37× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 320.5 | 233.1 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,781.0 | 7,108.3 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 254.1 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.9 | 332.9 | 1.38× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,466.7 | 38,770.5 | 1.38× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 754.3 | 546.6 | 1.38× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 162,779.2 | 117,947.5 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 64,500.0 | 46,625.0 | 1.38× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 14,670.3 | 10,600.7 | 1.38× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 907.9 | 656.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,527.7 | 46,625.0 | 1.38× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,914.7 | 2,822.3 | 1.39× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 64,611.0 | 46,527.7 | 1.39× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,400.1 | 7,484.1 | 1.39× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,476.0 | 1,776.2 | 1.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,847.3 | 46,513.7 | 1.39× faster |
| float64 | scalar 3 | 85.8 | 61.6 | 1.39× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,471.8 | 1,772.2 | 1.39× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,415.8 | 6,731.7 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 62,972.3 | 44,944.3 | 1.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,222.3 | 42,263.7 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,264.0 | 42,291.7 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,847.4 | 44,847.1 | 1.40× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,332.4 | 1,664.2 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 62,902.7 | 44,875.0 | 1.40× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,342.6 | 1,670.9 | 1.40× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,333.3 | 42,319.4 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,828.9 | 4,156.9 | 1.40× faster |
| float64 | scalar 1,024 | 86.0 | 61.4 | 1.40× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,342.5 | 1,670.0 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,916.7 | 44,819.4 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,236.0 | 42,194.7 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,676.1 | 449,229.3 | 1.40× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,597.0 | 1,847.1 | 1.41× faster |
| Arguments: ravel multi index modes | 8 elements | 621.6 | 441.8 | 1.41× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,400.4 | 6,677.9 | 1.41× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,600.5 | 1,846.2 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,817.6 | 447,602.8 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 631,279.6 | 447,885.8 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 5,858.4 | 4,151.1 | 1.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,367.3 | 968.6 | 1.41× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,346.9 | 1,662.2 | 1.41× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,064,816.8 | 2,874,633.4 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 635,335.3 | 448,995.0 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,849.6 | 4,133.6 | 1.42× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 358.2 | 253.0 | 1.42× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 930.4 | 656.7 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 5,868.4 | 4,135.3 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,477.7 | 1,745.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,479.0 | 1,741.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,099.2 | 2,873.0 | 1.43× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,239.6 | 2,970.5 | 1.43× faster |
| integer power | 1,024 elements, int64 | 1,778.8 | 1,245.2 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,055.6 | 2,837.3 | 1.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,053,858.2 | 1,436,691.6 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,365.4 | 954.5 | 1.43× faster |
| integer pow | 1,024 elements, int64 | 1,781.0 | 1,242.9 | 1.43× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,212.5 | 845.8 | 1.43× faster |
| integer operator.power | 1,024 elements, int64 | 1,794.3 | 1,251.4 | 1.43× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,270.8 | 2,977.4 | 1.43× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.4 | 278.7 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 400.6 | 278.7 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 400.6 | 278.7 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 400.4 | 278.5 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.8 | 278.5 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.8 | 278.5 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 400.8 | 278.5 | 1.44× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,260.4 | 2,960.1 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 401.0 | 278.5 | 1.44× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.0 | 278.5 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.8 | 278.3 | 1.44× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 401.2 | 278.5 | 1.44× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 401.2 | 278.3 | 1.44× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.0 | 278.1 | 1.44× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,202.5 | 833.3 | 1.44× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,279.5 | 2,965.3 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 402.1 | 278.5 | 1.44× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,205.4 | 7,066.7 | 1.44× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,207.5 | 835.8 | 1.44× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 402.9 | 278.7 | 1.45× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 403.3 | 278.5 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 403.1 | 278.3 | 1.45× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 403.5 | 278.5 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.7 | 278.3 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.7 | 278.3 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.2 | 278.5 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.0 | 278.3 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,172.6 | 2,875.0 | 1.45× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,345.5 | 2,989.6 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,138.9 | 2,845.2 | 1.45× faster |
| nvarray | 1,024 elements | 236.0 | 162.1 | 1.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,555.6 | 46,391.9 | 1.46× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,208.3 | 829.2 | 1.46× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,345.5 | 2,980.9 | 1.46× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 406.9 | 278.7 | 1.46× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,847.3 | 32,083.3 | 1.46× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 46,944.3 | 32,138.7 | 1.46× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.1 | 278.5 | 1.46× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,875.0 | 32,055.7 | 1.46× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 46,958.4 | 32,069.4 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,204.4 | 2,871.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,160.7 | 2,837.3 | 1.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.9 | 625.2 | 1.47× faster |
| Contour: bound column add | 1,000 × 2, float64 | 528.3 | 360.2 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,708.1 | 3,209.1 | 1.47× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 966.2 | 658.1 | 1.47× faster |
| dot | 1,024 elements | 492.6 | 335.2 | 1.47× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 136,005.0 | 92,519.2 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,277.8 | 2,908.7 | 1.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,666.6 | 3,171.9 | 1.47× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 412.9 | 280.6 | 1.47× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,342.0 | 2,949.6 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,242.1 | 2,880.9 | 1.47× faster |
| where | 1,024 elements | 1,040.1 | 706.2 | 1.47× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 971.9 | 659.8 | 1.47× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,343.7 | 2,947.9 | 1.47× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,527.7 | 6,461.0 | 1.47× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,350.7 | 2,947.9 | 1.48× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 382.8 | 259.3 | 1.48× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,812.5 | 3,255.2 | 1.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,492.7 | 6,419.9 | 1.48× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,364.6 | 2,947.9 | 1.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,554.7 | 6,445.9 | 1.48× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 418.3 | 281.5 | 1.49× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,551.1 | 6,415.8 | 1.49× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 3,930.3 | 2,638.7 | 1.49× faster |
| sqrt | 1,024 elements | 582.4 | 390.3 | 1.49× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 4,812.5 | 3,223.9 | 1.49× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,697.9 | 3,145.7 | 1.49× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,418.4 | 2,956.6 | 1.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,902.9 | 2,611.0 | 1.49× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,564.8 | 5,721.4 | 1.50× faster |
| divmod | 1,024 elements | 5,140.2 | 3,432.2 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,536.1 | 5,690.9 | 1.50× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,425.1 | 1,615.5 | 1.50× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,468.7 | 2,975.7 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,061.5 | 2,704.3 | 1.50× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 363.0 | 241.6 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,597.5 | 5,718.6 | 1.50× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,473.5 | 5,634.6 | 1.50× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,598.9 | 1,726.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,101.2 | 2,724.2 | 1.51× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,498.8 | 5,638.1 | 1.51× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,590.8 | 5,691.8 | 1.51× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,606.8 | 1,726.7 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 422.5 | 279.8 | 1.51× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,260.8 | 23,327.3 | 1.51× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,030.6 | 6,634.4 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,960.9 | 1,296.9 | 1.51× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 423.3 | 279.8 | 1.51× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,625.0 | 3,708.1 | 1.52× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 292.1 | 192.5 | 1.52× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,044.4 | 6,603.7 | 1.52× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,463.8 | 1,619.2 | 1.52× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,843.8 | 3,182.2 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,462.1 | 6,871.3 | 1.52× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,776.0 | 3,135.4 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,215.9 | 4,734.9 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,545.5 | 6,912.8 | 1.53× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 7,886.4 | 5,168.1 | 1.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 315.8 | 206.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,131.0 | 2,702.4 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,568.2 | 6,905.4 | 1.53× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,470.9 | 1,614.3 | 1.53× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 958.1 | 625.0 | 1.53× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,624.9 | 35,555.6 | 1.54× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 723.0 | 470.3 | 1.54× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,479.2 | 1,612.2 | 1.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 110,835.8 | 72,043.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,166.7 | 2,708.3 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,458.4 | 35,389.0 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 541.9 | 1.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,361.3 | 35,319.6 | 1.54× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,381.7 | 897.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,192.5 | 2,722.2 | 1.54× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,594.7 | 6,878.8 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.1 | 540.9 | 1.54× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,302.6 | 1,494.0 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,613.6 | 6,234.8 | 1.54× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,621.2 | 6,234.9 | 1.54× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 934.6 | 604.9 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,594.7 | 6,208.3 | 1.55× faster |
| Contour: minimum identical | 2,048 elements | 629.7 | 407.2 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,212.3 | 2,722.2 | 1.55× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 449,591.6 | 290,383.4 | 1.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 131,288.3 | 84,766.7 | 1.55× faster |
| vecdot | 1,024 elements | 625.2 | 403.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,236.1 | 2,732.1 | 1.55× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,590.9 | 6,185.6 | 1.55× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 785,116.6 | 506,225.0 | 1.55× faster |
| Arguments: unique equal nan | 512 elements | 7,447.9 | 4,800.0 | 1.55× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,141.6 | 472,300.0 | 1.55× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 788,608.4 | 507,883.4 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,350.7 | 2,157.2 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,625.0 | 35,166.7 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,285.7 | 2,757.9 | 1.55× faster |
| prod | 1,024 elements | 2,157.0 | 1,387.3 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 322.9 | 207.7 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 322.9 | 207.7 | 1.55× faster |
| Arguments: empty dtype | 8 × 3, int64 | 186.1 | 119.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.9 | 1,875.0 | 1.56× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,017.9 | 654.2 | 1.56× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,347.9 | 7,928.8 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,361.6 | 2,158.0 | 1.56× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,015.4 | 651.5 | 1.56× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,015.8 | 651.3 | 1.56× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,019.4 | 653.3 | 1.56× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,672.9 | 1,068.8 | 1.57× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,231.1 | 3,338.9 | 1.57× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 286.5 | 182.7 | 1.57× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 335,699.2 | 213,846.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,371.2 | 869.2 | 1.58× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,534,808.2 | 2,874,791.6 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,875.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,928.7 | 1,221.5 | 1.58× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,212.1 | 6,458.3 | 1.58× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 268.8 | 1.58× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,136.3 | 6,405.3 | 1.58× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,121.6 | 708.5 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 792.1 | 499.9 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,162.8 | 6,405.4 | 1.59× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,138.9 | 3,237.9 | 1.59× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,140.6 | 3,236.1 | 1.59× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 447,925.0 | 281,975.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,965.7 | 1,235.4 | 1.59× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,926.7 | 5,603.3 | 1.59× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,755.1 | 6,744.9 | 1.59× faster |
| Contour: column slice add | 1,000 × 2, float64 | 756.0 | 474.0 | 1.60× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,287.9 | 6,447.0 | 1.60× faster |
| arange: integer step float dtype | 10,000 elements | 3,539.2 | 2,217.0 | 1.60× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,750.0 | 6,729.1 | 1.60× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,818.3 | 3,014.2 | 1.60× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 293.5 | 183.4 | 1.60× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,185.8 | 3,239.6 | 1.60× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 686.6 | 428.9 | 1.60× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,828.1 | 6,750.0 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,369.9 | 853.8 | 1.60× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,822.9 | 6,744.8 | 1.60× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,132.0 | 3,196.2 | 1.61× faster |
| iterable | 1,024 elements | 92.8 | 57.7 | 1.61× faster |
| iterable | 3 elements | 92.7 | 57.6 | 1.61× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 422.3 | 262.3 | 1.61× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 422.7 | 262.5 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,060.4 | 5,622.9 | 1.61× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 423.1 | 262.5 | 1.61× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 423.1 | 262.3 | 1.61× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 883,716.6 | 547,500.0 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,904.6 | 46,389.4 | 1.61× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 200.0 | 123.7 | 1.62× faster |
| arange: float stop | 10,000 elements | 3,528.0 | 2,181.9 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 425.4 | 262.5 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 269.8 | 166.4 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.6 | 262.3 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 425.8 | 262.3 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 425.6 | 262.1 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 425.6 | 262.1 | 1.62× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 262.3 | 1.62× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 426.0 | 262.3 | 1.62× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 441,733.4 | 271,850.0 | 1.62× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,304.4 | 11,867.3 | 1.63× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 427.1 | 262.3 | 1.63× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 122,829.2 | 75,425.8 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 427.3 | 262.3 | 1.63× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 271.5 | 166.6 | 1.63× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,549.6 | 7,084.9 | 1.63× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 427.3 | 262.1 | 1.63× faster |
| unravel index | 1,024 elements | 1,880.4 | 1,153.0 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 427.5 | 262.1 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,962.6 | 1,202.8 | 1.63× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,547.8 | 7,075.4 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 428.1 | 262.3 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,931.5 | 1,182.8 | 1.63× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 816.7 | 500.0 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 428.5 | 262.3 | 1.63× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,544.8 | 7,064.5 | 1.63× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,536.4 | 7,059.0 | 1.63× faster |
| squared length | 1,024 elements | 507.4 | 310.4 | 1.63× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,547.9 | 7,064.8 | 1.63× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,552.0 | 7,066.3 | 1.63× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 429.6 | 262.7 | 1.64× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 429.4 | 262.5 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,961.8 | 1,199.2 | 1.64× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,568.7 | 7,071.4 | 1.64× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 429.6 | 262.5 | 1.64× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,592.6 | 7,078.2 | 1.64× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,578.5 | 7,067.7 | 1.64× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 429.8 | 262.3 | 1.64× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 429.8 | 262.3 | 1.64× faster |
| arcsinh | 3 elements | 256.1 | 156.1 | 1.64× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,584.7 | 7,061.9 | 1.64× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,612.6 | 7,078.2 | 1.64× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 279.2 | 170.0 | 1.64× faster |
| arange: fractional step | 10,000 elements | 3,577.0 | 2,178.0 | 1.64× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,550.0 | 943.8 | 1.64× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,606.9 | 7,063.4 | 1.64× faster |
| arange: descending float | 10,000 elements | 3,576.9 | 2,176.6 | 1.64× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,935.6 | 6,041.6 | 1.64× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,962.2 | 6,056.8 | 1.64× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,629.4 | 7,069.8 | 1.64× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.4 | 273.8 | 1.65× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 432.1 | 262.5 | 1.65× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 431.5 | 262.1 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.2 | 273.3 | 1.65× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,646.4 | 7,069.3 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 1,833.1 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 450.4 | 273.3 | 1.65× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,640.6 | 7,063.7 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 450.2 | 273.1 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.6 | 273.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 450.6 | 273.3 | 1.65× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,642.4 | 7,061.4 | 1.65× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,640.8 | 7,060.5 | 1.65× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,969.7 | 6,045.4 | 1.65× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,651.1 | 7,064.2 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 450.8 | 273.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.8 | 273.3 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 451.3 | 273.5 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.3 | 273.5 | 1.65× faster |
| where(condition): 1d | 8 elements | 254.2 | 154.1 | 1.65× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,699.2 | 7,090.8 | 1.65× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,981.1 | 6,049.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 451.0 | 273.3 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 450.8 | 273.1 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.8 | 273.1 | 1.65× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,295.6 | 7,448.5 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 451.3 | 273.1 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 451.9 | 273.3 | 1.65× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 451.7 | 273.1 | 1.65× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,708.7 | 7,078.9 | 1.65× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,728.4 | 7,090.4 | 1.65× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,720.6 | 7,085.1 | 1.65× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,724.9 | 7,082.7 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 453.1 | 273.5 | 1.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,643.5 | 23,327.7 | 1.66× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,744.4 | 7,084.5 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 453.3 | 273.3 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,444.2 | 870.5 | 1.66× faster |
| empty | 1,024 elements | 139.2 | 83.9 | 1.66× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 753.0 | 453.9 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 453.7 | 273.3 | 1.66× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,672.6 | 3,416.7 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 454.2 | 273.5 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 454.0 | 273.3 | 1.66× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,684.5 | 3,422.6 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 453.7 | 273.1 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 454.8 | 273.7 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 454.2 | 273.3 | 1.66× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.1 | 132.4 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 832.8 | 500.1 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.0 | 624.9 | 1.67× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,688.5 | 3,412.7 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,906.2 | 16,734.4 | 1.67× faster |
| in-place true divide | 1,024 elements | 729.6 | 437.5 | 1.67× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,684.5 | 3,408.7 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,911.5 | 16,734.4 | 1.67× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,466.8 | 3,276.5 | 1.67× faster |
| arange: float dtype | 10,000 elements | 3,526.7 | 2,112.9 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,932.4 | 16,734.4 | 1.67× faster |
| arange: integer step float dtype | 576 elements | 483.6 | 289.6 | 1.67× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 254.2 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,979.1 | 16,718.8 | 1.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,792.1 | 1.67× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 460.4 | 274.8 | 1.68× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,619.9 | 1,562.9 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 715.0 | 426.4 | 1.68× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 461.9 | 275.4 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,435.9 | 855.1 | 1.68× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 379.3 | 225.8 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,980.9 | 1,179.4 | 1.68× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 437.8 | 260.5 | 1.68× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 461.5 | 274.6 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,791.7 | 5,227.3 | 1.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,877.1 | 1,113.1 | 1.69× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 465.2 | 275.4 | 1.69× faster |
| nvarray | 3 elements | 120.6 | 71.4 | 1.69× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,094.7 | 4,784.1 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,098.4 | 4,784.1 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,471.8 | 869.2 | 1.69× faster |
| Contour: isfinite all | 4,096 elements | 993.9 | 586.8 | 1.69× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,708.0 | 5,729.5 | 1.69× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,030.4 | 4,731.1 | 1.70× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,825.7 | 2,253.8 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 980.6 | 577.5 | 1.70× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 447.3 | 263.3 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 709.2 | 417.0 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 709.2 | 417.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 708.0 | 416.1 | 1.70× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,893.9 | 5,223.6 | 1.70× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 450.2 | 264.4 | 1.70× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 450.0 | 264.2 | 1.70× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 259.3 | 152.2 | 1.70× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,647.6 | 1,551.9 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,461.5 | 856.4 | 1.71× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,750.0 | 2,196.9 | 1.71× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,708.0 | 5,687.0 | 1.71× faster |
| arcsin | 3 elements | 245.4 | 143.6 | 1.71× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,693.0 | 6,257.6 | 1.71× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 544.1 | 318.3 | 1.71× faster |
| count nonzero | 3 elements | 166.5 | 97.4 | 1.71× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,454.2 | 850.0 | 1.71× faster |
| zeros | 3 elements | 120.8 | 70.5 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,907.9 | 1,114.0 | 1.71× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,515.2 | 884.4 | 1.71× faster |
| empty | 3 elements | 114.9 | 67.1 | 1.71× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,931.8 | 5,212.1 | 1.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,999.9 | 1,750.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,750.0 | 1.71× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 451.5 | 263.3 | 1.71× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,965.9 | 5,212.2 | 1.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,761.4 | 2,185.6 | 1.72× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,031.1 | 19,773.3 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,856.1 | 2,238.6 | 1.72× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 710.6 | 412.3 | 1.72× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 372.8 | 216.2 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 713.1 | 413.1 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,458.9 | 2,000.0 | 1.73× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 146,435.8 | 84,562.5 | 1.73× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,770.8 | 1,600.0 | 1.73× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 374.0 | 215.7 | 1.73× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 272.9 | 157.4 | 1.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 358.1 | 206.4 | 1.74× faster |
| Array method: copy | 1,024 elements | 325.6 | 187.6 | 1.74× faster |
| Array method: flatten | 1,024 elements | 335.8 | 193.3 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,562.2 | 898.7 | 1.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,404,650.0 | 2,529,125.0 | 1.74× faster |
| Arguments: empty dtype | 512 × 3, int64 | 225.0 | 129.2 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,487.9 | 2,001.1 | 1.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,204,933.2 | 1,265,008.4 | 1.74× faster |
| in-place power | 3 elements | 291.0 | 166.9 | 1.74× faster |
| square | 1,024 elements | 415.8 | 238.4 | 1.74× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,494.5 | 2,003.0 | 1.74× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 115,375.8 | 66,096.7 | 1.75× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 147,235.8 | 84,314.2 | 1.75× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 263.2 | 150.6 | 1.75× faster |
| frombuffer.writable | 3 elements | 143.1 | 81.9 | 1.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,550.6 | 886.5 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 417.0 | 1.75× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 263.1 | 150.4 | 1.75× faster |
| sin out **Below 2.0×** | 8 elements | 262.5 | 150.0 | 1.75× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 263.7 | 150.7 | 1.75× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 361.7 | 206.7 | 1.75× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,066.4 | 9,730.0 | 1.75× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 362.5 | 206.7 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,914.7 | 1,091.0 | 1.76× faster |
| left shift | 1,024 elements | 452.8 | 257.7 | 1.76× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 241.7 | 137.5 | 1.76× faster |
| concatenate | 1,024 elements | 689.6 | 392.3 | 1.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,040.9 | 5,708.1 | 1.76× faster |
| interp.periodic | 1,024 elements | 21,724.6 | 12,337.5 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,356.3 | 8,720.8 | 1.76× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 115,598.3 | 65,640.8 | 1.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 844.2 | 479.0 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,636.7 | 1,495.6 | 1.76× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,146.6 | 9,713.0 | 1.77× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 292.6 | 165.7 | 1.77× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,643.3 | 1,496.3 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 725.7 | 410.3 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,842.3 | 7,258.5 | 1.77× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,635.2 | 1,488.3 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.0 | 1,541.0 | 1.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,041.1 | 5,666.9 | 1.77× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,874.8 | 7,265.4 | 1.77× faster |
| isinf | 1,024 elements | 385.3 | 217.4 | 1.77× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.1 | 375.1 | 1.78× faster |
| sinh | 3 elements | 246.5 | 138.4 | 1.78× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 251.4 | 141.1 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 517.5 | 290.1 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,541.0 | 1.78× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,625.0 | 1,470.8 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,636.0 | 1,475.9 | 1.79× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 865.0 | 484.2 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,563.6 | 1,434.2 | 1.79× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 365.0 | 204.2 | 1.79× faster |
| arange: integer step | 10,000 elements | 1,744.0 | 975.5 | 1.79× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,630.9 | 1,471.5 | 1.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,475.0 | 34,375.0 | 1.79× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,647.7 | 9,306.8 | 1.79× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,647.7 | 9,306.8 | 1.79× faster |
| integer pow | 3 elements, int64 | 248.5 | 138.7 | 1.79× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,638.9 | 1,472.2 | 1.79× faster |
| integer power | 3 elements, int64 | 248.5 | 138.5 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,644.0 | 1,472.2 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| log1p | 3 elements | 246.0 | 136.6 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,929.5 | 1,071.0 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 147.9 | 82.1 | 1.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,588,991.8 | 1,436,333.4 | 1.80× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.9 | 161.4 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,996.6 | 2,216.1 | 1.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,143.7 | 8,395.8 | 1.80× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 291.3 | 161.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 1,916.9 | 1.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,804.0 | 40,884.2 | 1.81× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,583.0 | 875.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 1,847.0 | 1,020.8 | 1.81× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,861.9 | 3,792.1 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 764.2 | 422.2 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 507.1 | 280.0 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,170.8 | 8,375.0 | 1.81× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 145,712.5 | 80,350.8 | 1.81× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 320.6 | 176.7 | 1.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 1,916.0 | 1.82× faster |
| isfinite | 1,024 elements | 371.7 | 204.6 | 1.82× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.5 | 159.3 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 399.2 | 219.5 | 1.82× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 145,268.3 | 79,862.5 | 1.82× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,314.8 | 2,919.9 | 1.82× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.7 | 1,471.8 | 1.82× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 344.4 | 188.5 | 1.83× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,900.3 | 1,039.9 | 1.83× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,660.8 | 1,455.4 | 1.83× faster |
| Array method: astype | 3 elements | 207.1 | 113.3 | 1.83× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,660.1 | 1,453.9 | 1.83× faster |
| arctan | 3 elements | 245.5 | 134.2 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 494.8 | 270.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 873.9 | 477.1 | 1.83× faster |
| squared length | 128 values, stepped bool | 198.9 | 108.5 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 687.4 | 375.1 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,499.9 | 1.83× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 472.3 | 257.5 | 1.83× faster |
| Arguments: unravel index order | 8 coordinates, F order | 638.0 | 347.7 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,557.0 | 1,393.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.5 | 2,179.4 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 321.5 | 175.0 | 1.84× faster |
| exp | 3 elements | 241.9 | 131.7 | 1.84× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 473.1 | 257.1 | 1.84× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 473.3 | 257.1 | 1.84× faster |
| power | 3 elements | 264.6 | 143.7 | 1.84× faster |
| right shift | 1,024 elements | 478.1 | 259.5 | 1.84× faster |
| inner | 1,024 elements | 623.1 | 338.2 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,015.5 | 2,179.0 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 474.8 | 257.5 | 1.84× faster |
| log10 | 3 elements | 243.8 | 132.2 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 474.6 | 257.3 | 1.84× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 258.9 | 140.3 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 474.8 | 257.3 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 474.8 | 257.3 | 1.85× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 475.0 | 257.3 | 1.85× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 475.0 | 257.3 | 1.85× faster |
| log | 3 elements | 243.3 | 131.8 | 1.85× faster |
| pow | 3 elements | 264.9 | 143.4 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.4 | 417.0 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 475.0 | 257.1 | 1.85× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,361.2 | 15,347.4 | 1.85× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 475.2 | 257.1 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 541.0 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 475.6 | 257.3 | 1.85× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 372.0 | 201.0 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 475.8 | 257.1 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 476.9 | 257.5 | 1.85× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 330.9 | 178.6 | 1.85× faster |
| arange: bool | 1 elements | 192.4 | 103.9 | 1.85× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 476.7 | 257.3 | 1.85× faster |
| expm1 | 3 elements | 245.6 | 132.4 | 1.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,491.8 | 11,575.0 | 1.86× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 352.3 | 189.7 | 1.86× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 140.2 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 477.9 | 257.1 | 1.86× faster |
| true divide | 1,024 elements | 471.5 | 253.6 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 478.5 | 257.3 | 1.86× faster |
| operator.left shift | 1,024 elements | 464.6 | 249.7 | 1.86× faster |
| divide | 1,024 elements | 471.7 | 253.4 | 1.86× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 478.5 | 257.1 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 478.5 | 257.1 | 1.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,322.5 | 20,582.1 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 478.7 | 257.1 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 478.7 | 257.1 | 1.86× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 479.2 | 257.3 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.6 | 171.5 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 776.2 | 415.9 | 1.87× faster |
| maximum | 1,024 elements | 484.7 | 259.7 | 1.87× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,388.7 | 22,166.7 | 1.87× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,500.0 | 22,222.4 | 1.87× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,500.0 | 22,222.3 | 1.87× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 376.7 | 201.6 | 1.87× faster |
| minimum | 1,024 elements | 485.4 | 259.7 | 1.87× faster |
| Arguments: bincount minlength | 8 elements | 308.4 | 165.0 | 1.87× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 129,997.5 | 69,500.0 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 322.1 | 172.2 | 1.87× faster |
| log2 | 3 elements | 246.6 | 131.8 | 1.87× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,402.6 | 22,111.1 | 1.87× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 482.1 | 257.3 | 1.87× faster |
| Column-major output: square | 15 × 9, float64, transposed | 327.3 | 174.6 | 1.87× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,628.8 | 8,859.8 | 1.88× faster |
| column stack | 1,024 elements | 1,873.5 | 998.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 392.6 | 209.0 | 1.88× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 16,643.9 | 8,848.6 | 1.88× faster |
| arange: float stop | 576 elements | 485.7 | 258.2 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 129,940.8 | 69,049.2 | 1.88× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 324.1 | 172.1 | 1.88× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 138,254.2 | 73,409.2 | 1.88× faster |
| squared distance | 1,024 elements | 948.6 | 503.7 | 1.88× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,041.9 | 1,083.5 | 1.88× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 486.9 | 258.3 | 1.88× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.7 | 170.1 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 319.4 | 169.4 | 1.89× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 383.9 | 203.3 | 1.89× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 392.3 | 207.7 | 1.89× faster |
| in-place multiply | 1,024 elements | 708.0 | 374.9 | 1.89× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 618.9 | 327.6 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 324.6 | 171.8 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 512.6 | 271.3 | 1.89× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 487.3 | 257.7 | 1.89× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,209.5 | 51,929.4 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 383.0 | 202.5 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.6 | 172.1 | 1.89× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.5 | 172.9 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.1 | 169.4 | 1.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,590.3 | 51,975.1 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.0 | 171.9 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.1 | 169.3 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.1 | 172.4 | 1.90× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.1 | 417.0 | 1.90× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 491.3 | 258.5 | 1.90× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.9 | 170.4 | 1.90× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,171.5 | 8,501.0 | 1.90× faster |
| arange: bool | 2 elements | 198.2 | 104.2 | 1.90× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.7 | 169.5 | 1.90× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 332.3 | 174.5 | 1.90× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 140,225.0 | 73,616.6 | 1.90× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,671.1 | 1,400.6 | 1.91× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,658.6 | 1,394.0 | 1.91× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 140,325.0 | 73,566.6 | 1.91× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,374.2 | 119,724.6 | 1.91× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 753.8 | 395.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.1 | 1,834.0 | 1.91× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,489.8 | 119,677.4 | 1.91× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,662.3 | 1,392.5 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,679.8 | 1,401.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,166.3 | 1,132.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.1 | 1,458.0 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 480.3 | 250.8 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.4 | 169.9 | 1.92× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,690.1 | 1,402.1 | 1.92× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 383.0 | 199.5 | 1.92× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 299,233.4 | 155,825.0 | 1.92× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,533.4 | 155,375.0 | 1.92× faster |
| Contour: same column | 10,000 × 2, float64 | 152.1 | 79.2 | 1.92× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,644.0 | 1,375.7 | 1.92× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,696.6 | 1,402.1 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 387.3 | 201.4 | 1.92× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 356.1 | 185.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,019.8 | 2,087.3 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,333.3 | 42,194.3 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 540.0 | 280.1 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,277.7 | 42,139.0 | 1.93× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 500.0 | 259.2 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,023.8 | 2,085.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,583.4 | 14,291.7 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,925.5 | 997.6 | 1.93× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,658.6 | 1,377.2 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,250.0 | 42,083.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,583.4 | 14,277.6 | 1.93× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,659.4 | 1,376.5 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,333.3 | 42,083.4 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 668.9 | 345.9 | 1.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,756.0 | 5,559.6 | 1.93× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,344.0 | 2,759.8 | 1.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,557.9 | 6,482.8 | 1.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,665.2 | 1,375.7 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,639.0 | 14,264.0 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,013.9 | 2,071.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,625.0 | 14,236.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,791.6 | 5,559.4 | 1.94× faster |
| operator.right shift | 1,024 elements | 491.9 | 253.4 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,785.7 | 5,553.6 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,019.9 | 2,069.5 | 1.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,779.7 | 5,547.6 | 1.94× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,465.6 | 3,841.3 | 1.94× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 503.8 | 259.2 | 1.94× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,687.1 | 1,382.3 | 1.94× faster |
| Column-major output: add | 15 × 9, int64, transposed | 357.3 | 183.7 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 386.0 | 198.2 | 1.95× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 358.6 | 183.7 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,666.8 | 101,158.3 | 1.95× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,722.6 | 101,136.8 | 1.96× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,696.6 | 1,378.6 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 544.3 | 278.1 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,132.3 | 1,089.5 | 1.96× faster |
| Column-major output: square | 16 × 8, float64, transposed | 333.4 | 170.3 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,560.4 | 100,880.1 | 1.96× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 359.3 | 183.4 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,921.1 | 980.8 | 1.96× faster |
| size | 1,024 elements | 146.1 | 74.6 | 1.96× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,614.2 | 100,783.5 | 1.96× faster |
| size | 3 elements | 146.0 | 74.5 | 1.96× faster |
| Column-major output: add | 15 × 9, float64, transposed | 361.0 | 184.1 | 1.96× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 360.7 | 183.7 | 1.96× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 360.9 | 183.9 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 695.3 | 354.2 | 1.96× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 362.1 | 184.2 | 1.97× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 152,416.7 | 77,510.8 | 1.97× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 491.7 | 250.0 | 1.97× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,692.2 | 6,451.8 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 695.6 | 353.5 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,505.2 | 3,812.3 | 1.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.9 | 113.7 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 720.4 | 365.2 | 1.97× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 576.7 | 292.3 | 1.97× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 144,746.7 | 73,339.2 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 8,008.3 | 4,056.3 | 1.97× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 247,656.7 | 125,405.6 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 549.4 | 277.9 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 286.8 | 145.0 | 1.98× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,979.0 | 125,315.1 | 1.98× faster |
| Arguments: bincount weights | 8 elements | 332.3 | 167.9 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 675.0 | 340.8 | 1.98× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 153,491.7 | 77,472.5 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 675.5 | 340.8 | 1.98× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 248,835.7 | 125,501.5 | 1.98× faster |
| Contour: same column | 40 × 2, float64 | 145.0 | 73.1 | 1.98× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 291.0 | 146.8 | 1.98× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,583.3 | 24,500.0 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 826.3 | 416.5 | 1.98× faster |
| Contour: same column | 1,000 × 2, float64 | 145.6 | 73.3 | 1.99× faster |
| ndim | 3 elements | 119.4 | 60.1 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 538.3 | 270.8 | 1.99× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,171.5 | 125,335.5 | 1.99× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 284.4 | 142.9 | 1.99× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 728.5 | 365.9 | 1.99× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 363.0 | 182.2 | 1.99× faster |
| bitwise xor | 1,024 elements | 437.5 | 219.2 | 2.00× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,941.1 | 47,037.9 | 2.00× faster |
| ndim | 1,024 elements | 120.1 | 60.1 | 2.00× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,974.9 | 47,024.5 | 2.00× faster |
| Output reuse: logical or: rank 2, same shape, left | 2,048 × 3, bool | 375.0 | 187.5 | 2.00× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 313,066.8 | 156,408.2 | 2.00× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,014.6 | 46,957.4 | 2.00× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,044.3 | 46,959.9 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.1 | 333.1 | 2.00× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 670,725.0 | 334,583.4 | 2.00× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,531.4 | 763.8 | 2.01× faster |
| bitwise or | 1,024 elements | 437.2 | 218.0 | 2.01× faster |
| squared length | 128 values, packed bool | 151.5 | 75.5 | 2.01× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 290.0 | 144.6 | 2.01× faster |
| add | 1,024 elements | 440.9 | 219.6 | 2.01× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,991.6 | 156,375.0 | 2.01× faster |
| Output reuse: logical or: rank 2, same shape, right | 2,048 × 3, bool | 373.3 | 185.8 | 2.01× faster |
| Output reuse: assign bool to float | 576 elements | 321.1 | 159.8 | 2.01× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 363.0 | 180.6 | 2.01× faster |
| integer subtract | 1,024 elements, int64 | 440.2 | 219.0 | 2.01× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 315,050.0 | 156,691.6 | 2.01× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 363.3 | 180.5 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 529.2 | 2.02× faster |
| integer add | 1,024 elements, int64 | 441.0 | 218.6 | 2.02× faster |
| arange: integer step | 576 elements | 410.8 | 203.6 | 2.02× faster |
| Column-major output: add | 16 × 8, int64, transposed | 361.9 | 179.4 | 2.02× faster |
| bincount | 3 elements | 243.1 | 120.4 | 2.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 361.6 | 179.1 | 2.02× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 294.5 | 145.8 | 2.02× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,588.5 | 4,744.9 | 2.02× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 378.6 | 187.3 | 2.02× faster |
| invert | 1,024 elements | 395.0 | 195.3 | 2.02× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,599.0 | 4,744.9 | 2.02× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 316,158.2 | 156,275.0 | 2.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 610.7 | 301.9 | 2.02× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.7 | 179.3 | 2.02× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.5 | 179.2 | 2.02× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,635.5 | 4,760.5 | 2.02× faster |
| rint | 1,024 elements | 405.4 | 200.1 | 2.03× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,871.8 | 1,910.2 | 2.03× faster |
| subtract | 1,024 elements | 443.7 | 218.7 | 2.03× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 294.6 | 145.2 | 2.03× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,355,091.6 | 667,950.0 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/float64, contiguous | 679.9 | 334.6 | 2.03× faster |
| arctan2 | 3 elements | 256.5 | 126.2 | 2.03× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,528.0 | 23,861.0 | 2.03× faster |
| matmul | 1,024 elements | 648.0 | 318.4 | 2.04× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,671.5 | 2,785.9 | 2.04× faster |
| multiply | 1,024 elements | 445.0 | 218.6 | 2.04× faster |
| signbit | 1,024 elements | 363.3 | 178.4 | 2.04× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,661.4 | 4,744.8 | 2.04× faster |
| Arguments: ravel multi index modes | 512 elements | 2,087.5 | 1,025.0 | 2.04× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 392.5 | 192.5 | 2.04× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 291.9 | 143.0 | 2.04× faster |
| frombuffer | 1,024 elements | 161.6 | 79.2 | 2.04× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 291.5 | 142.8 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,624.9 | 52,194.7 | 2.04× faster |
| Arguments: empty like shape | 8 × 3, float64 | 261.4 | 127.9 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 106,680.3 | 52,208.3 | 2.04× faster |
| Column-major output: add | 16 × 8, float64, transposed | 368.8 | 180.4 | 2.04× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 378.3 | 185.0 | 2.05× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 339.2 | 165.8 | 2.05× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 594.6 | 290.4 | 2.05× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.8 | 184.3 | 2.05× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 595.8 | 290.3 | 2.05× faster |
| trunc | 1,024 elements | 416.5 | 202.6 | 2.06× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,081.2 | 1,012.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 1,416.9 | 2.06× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 150,845.0 | 73,295.0 | 2.06× faster |
| bitwise and | 1,024 elements | 450.4 | 218.7 | 2.06× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 72,530.8 | 35,191.7 | 2.06× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,845.3 | 1,865.4 | 2.06× faster |
| Output reuse: assign int to float | 576 elements | 324.9 | 157.6 | 2.06× faster |
| unique | 1,024 elements | 13,278.7 | 6,436.8 | 2.06× faster |
| floor | 1,024 elements | 391.7 | 189.6 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 289.2 | 140.0 | 2.07× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,748.4 | 5,687.2 | 2.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 160,181.7 | 77,473.3 | 2.07× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 328.3 | 158.8 | 2.07× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 371.5 | 179.6 | 2.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,966.3 | 116,950.8 | 2.07× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 160,079.2 | 77,357.5 | 2.07× faster |
| bitwise not | 1,024 elements | 404.9 | 195.7 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 716.5 | 346.0 | 2.07× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,089.6 | 1,008.3 | 2.07× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,379.7 | 116,958.3 | 2.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,199.3 | 116,860.1 | 2.07× faster |
| operator.matmul | 1,024 elements | 661.7 | 319.2 | 2.07× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 233.7 | 112.7 | 2.07× faster |
| Array method: copy | 3 elements | 167.0 | 80.5 | 2.08× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 478.5 | 230.5 | 2.08× faster |
| Array method: flatten | 3 elements | 172.0 | 82.8 | 2.08× faster |
| Output reuse: assign bool to int | 576 elements | 317.3 | 152.7 | 2.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,069.7 | 116,972.9 | 2.08× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,702.7 | 116,796.1 | 2.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,841.9 | 116,862.0 | 2.08× faster |
| frombuffer | 3 elements | 164.4 | 79.1 | 2.08× faster |
| Output reuse: assign int to int | 576 elements | 311.6 | 149.8 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.9 | 154.1 | 2.08× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,541.7 | 23,319.7 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,150.0 | 1,031.6 | 2.08× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,561.6 | 116,853.8 | 2.08× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,583.3 | 23,291.7 | 2.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 571.1 | 273.8 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.1 | 281.3 | 2.09× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,866.2 | 5,682.8 | 2.09× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,873.5 | 5,686.2 | 2.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,002.1 | 2,395.2 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,957.9 | 1,416.1 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.6 | 1,416.1 | 2.09× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 326.4 | 156.1 | 2.09× faster |
| arange: fractional step | 576 elements | 530.8 | 254.0 | 2.09× faster |
| arange: descending float | 576 elements | 531.4 | 254.0 | 2.09× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 255,867.5 | 122,270.0 | 2.09× faster |
| Output reuse: assign float to float | 576 elements | 309.2 | 147.7 | 2.09× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 256,031.7 | 122,293.3 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 256,022.5 | 122,212.5 | 2.09× faster |
| ceil | 1,024 elements | 391.6 | 186.8 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,115.7 | 2,440.6 | 2.10× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 374.2 | 178.3 | 2.10× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 417.0 | 2.10× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,194.5 | 118,279.1 | 2.10× faster |
| bitwise invert | 1,024 elements | 397.8 | 189.5 | 2.10× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 248,590.8 | 118,333.4 | 2.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,424.5 | 116,804.4 | 2.10× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 162,903.3 | 77,505.8 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.1 | 1,417.0 | 2.10× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 105,274.2 | 50,060.8 | 2.10× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,554.3 | 118,136.0 | 2.10× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,864.5 | 2,784.8 | 2.11× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,037.7 | 118,186.4 | 2.11× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 435.8 | 206.7 | 2.11× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,273.6 | 1,550.2 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 690.8 | 327.0 | 2.11× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 371.6 | 175.8 | 2.11× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 255,653.3 | 120,973.3 | 2.11× faster |
| reshape | 1,024 elements | 411.5 | 194.7 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,417.0 | 2.12× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 435.8 | 205.8 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 584.3 | 275.9 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 584.2 | 275.8 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,070.8 | 44,389.9 | 2.12× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 330.4 | 155.8 | 2.12× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,127.9 | 44,354.8 | 2.12× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,771.9 | 2,719.4 | 2.12× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 331.2 | 155.9 | 2.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,142.8 | 537.9 | 2.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,927.4 | 44,170.6 | 2.13× faster |
| abs | 1,024 elements | 410.0 | 192.5 | 2.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,293.4 | 1,546.0 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,011.5 | 44,130.1 | 2.13× faster |
| Output reuse: assign float to int | 576 elements | 322.2 | 151.0 | 2.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,182.8 | 1,960.3 | 2.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,187.7 | 1,962.5 | 2.13× faster |
| arccos | 3 elements | 229.8 | 107.6 | 2.13× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 92,284.2 | 43,212.5 | 2.14× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.2 | 156.5 | 2.14× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 329.4 | 154.2 | 2.14× faster |
| integer operator.subtract | 1,024 elements, int64 | 451.5 | 211.2 | 2.14× faster |
| absolute | 1,024 elements | 405.4 | 189.5 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 93,992.0 | 43,872.4 | 2.14× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 455.8 | 212.7 | 2.14× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 403.8 | 188.3 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,867.9 | 43,764.5 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.7 | 1,204.1 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.2 | 1,203.9 | 2.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,897.4 | 43,757.5 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,444.7 | 44,930.6 | 2.15× faster |
| unravel index | 3 elements | 471.6 | 219.7 | 2.15× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 438.3 | 204.2 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,073.9 | 43,821.6 | 2.15× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 95,750.0 | 44,597.0 | 2.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,919.4 | 43,742.2 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,680.7 | 45,028.0 | 2.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 95,764.0 | 44,569.3 | 2.15× faster |
| empty like | 3 elements | 184.9 | 86.0 | 2.15× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 396.2 | 184.4 | 2.15× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,555.6 | 44,916.7 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,472.4 | 44,861.3 | 2.15× faster |
| tan | 3 elements | 230.5 | 107.2 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,004.3 | 43,696.4 | 2.15× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 95,889.0 | 44,569.3 | 2.15× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 95,833.3 | 44,541.7 | 2.15× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,032.4 | 43,696.0 | 2.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,094.0 | 43,701.9 | 2.15× faster |
| count nonzero | 128 values, packed bool | 150.3 | 69.8 | 2.15× faster |
| Arguments: repeat counts | 512 × 3, float64 | 2,954.2 | 1,370.8 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 455.7 | 211.3 | 2.16× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,736.0 | 11,472.2 | 2.16× faster |
| operator.xor | 1,024 elements | 456.1 | 211.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,573.6 | 1,192.4 | 2.16× faster |
| integer absolute | 1,024 elements, int64 | 398.6 | 184.4 | 2.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 72,894.2 | 33,725.0 | 2.16× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,736.2 | 11,437.5 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 408.7 | 188.9 | 2.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 523.4 | 242.0 | 2.16× faster |
| isnan | 1,024 elements | 384.9 | 177.7 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 325.0 | 150.0 | 2.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,697.7 | 10,930.6 | 2.17× faster |
| negative | 1,024 elements | 402.1 | 185.5 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,369.2 | 4,319.0 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,023.2 | 1,393.4 | 2.17× faster |
| cos | 3 elements | 230.8 | 106.4 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,581.2 | 728.5 | 2.17× faster |
| count nonzero | 1,024 elements | 515.1 | 237.3 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 378.9 | 174.5 | 2.17× faster |
| Contour: isfinite all | 2,048 elements | 834.2 | 384.0 | 2.17× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 593.0 | 272.9 | 2.17× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 279.0 | 128.3 | 2.17× faster |
| sin | 3 elements | 229.0 | 105.3 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 396.2 | 182.1 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,585.9 | 728.5 | 2.18× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,442.5 | 2,499.8 | 2.18× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.4 | 153.5 | 2.18× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,292.9 | 1,507.1 | 2.18× faster |
| integer abs | 1,024 elements, int64 | 398.0 | 182.1 | 2.19× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 336.5 | 153.9 | 2.19× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,481.5 | 2,506.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 310.0 | 141.7 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,683.8 | 1,225.4 | 2.19× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 407.5 | 186.0 | 2.19× faster |
| Arguments: sort axis | 8 × 3, float64 | 778.6 | 355.3 | 2.19× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,284.9 | 1,498.3 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,540.9 | 702.8 | 2.19× faster |
| sqrt out | 8 elements | 237.5 | 108.3 | 2.19× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 308,484.9 | 140,519.3 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.1 | 2,125.0 | 2.20× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 153,893.3 | 70,064.2 | 2.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 417.0 | 2.20× faster |
| integer less equal | 1,024 elements, int64 | 419.7 | 191.0 | 2.20× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 72,936.7 | 33,194.2 | 2.20× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 395.1 | 179.4 | 2.20× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 348.9 | 158.3 | 2.20× faster |
| integer less | 1,024 elements, int64 | 420.6 | 190.9 | 2.20× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.9 | 183.2 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 204.2 | 92.6 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,606.4 | 1,181.6 | 2.21× faster |
| integer equal | 1,024 elements, int64 | 420.5 | 190.5 | 2.21× faster |
| round.decimals | 1,024 elements | 1,966.9 | 890.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,547.9 | 1,152.5 | 2.21× faster |
| integer greater | 1,024 elements, int64 | 423.3 | 191.3 | 2.21× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 395.5 | 2.21× faster |
| Arguments: bincount minlength | 512 elements | 954.2 | 431.2 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.5 | 172.9 | 2.21× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 389.8 | 176.1 | 2.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.8 | 142.7 | 2.21× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 135.4 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.2 | 172.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 520.8 | 235.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,549.8 | 1,150.4 | 2.22× faster |
| array | 3 elements | 217.5 | 98.1 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,194.7 | 42,472.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,603.5 | 722.8 | 2.22× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,722.3 | 44,041.7 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,554.0 | 1,150.9 | 2.22× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,680.7 | 44,000.0 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,208.3 | 42,430.7 | 2.22× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,777.7 | 10,708.3 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,125.0 | 42,388.7 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,554.0 | 1,150.1 | 2.22× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 833.1 | 375.1 | 2.22× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,046.6 | 4,521.8 | 2.22× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 375.1 | 2.22× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,251.3 | 1,912.4 | 2.22× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,208.4 | 21,236.0 | 2.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,251.0 | 1,912.0 | 2.22× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 821.0 | 369.3 | 2.22× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 375.1 | 2.22× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 375.1 | 2.22× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,798.5 | 10,701.3 | 2.22× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,236.3 | 42,361.0 | 2.22× faster |
| around.decimals | 1,024 elements | 2,018.7 | 907.3 | 2.23× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,222.3 | 21,222.3 | 2.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,639.0 | 43,875.1 | 2.23× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 419.2 | 188.3 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 691.9 | 310.8 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,707.7 | 1,216.1 | 2.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,944.3 | 43,986.1 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,798.7 | 10,687.5 | 2.23× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,819.3 | 10,694.3 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.4 | 1,213.7 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.5 | 1,213.7 | 2.23× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.1 | 212.4 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 423.9 | 190.2 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,609.4 | 722.2 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,236.0 | 21,194.3 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.7 | 261.7 | 2.23× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,405.3 | 7,356.1 | 2.23× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,236.3 | 21,180.3 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,382.6 | 7,340.9 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.1 | 266.6 | 2.23× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,743.0 | 11,041.6 | 2.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,666.6 | 83,708.4 | 2.24× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,770.9 | 11,048.7 | 2.24× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,480.0 | 2,443.3 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 496.3 | 221.3 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,651.0 | 1,181.6 | 2.24× faster |
| square | 3 elements | 241.8 | 107.7 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.5 | 1,153.3 | 2.25× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,293.3 | 119,821.5 | 2.25× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 366.5 | 162.9 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.3 | 1,152.3 | 2.25× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,300.7 | 119,667.3 | 2.25× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 370.2 | 164.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.3 | 1,151.7 | 2.25× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,806.8 | 6,575.8 | 2.25× faster |
| integer not equal | 1,024 elements, int64 | 428.9 | 190.5 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 601.2 | 266.9 | 2.25× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 363.7 | 161.5 | 2.25× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 366.4 | 162.6 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 498.5 | 221.2 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 534.5 | 237.1 | 2.25× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 363.3 | 161.1 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.2 | 260.4 | 2.25× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 400.2 | 177.3 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 526.4 | 233.1 | 2.26× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,787.8 | 6,549.3 | 2.26× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 865,250.0 | 383,125.0 | 2.26× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 370.1 | 163.9 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.1 | 2,084.0 | 2.26× faster |
| Output reuse: sign | 512 × 3, float64 | 968.3 | 428.1 | 2.26× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 360.5 | 159.4 | 2.26× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 866,916.7 | 383,180.6 | 2.26× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 371.7 | 164.3 | 2.26× faster |
| concatenate | 3 elements | 385.2 | 170.2 | 2.26× faster |
| Column-major output: less | 15 × 9, float64, transposed | 372.1 | 164.4 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,541.8 | 680.7 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,550.5 | 1,125.3 | 2.27× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 361.6 | 159.5 | 2.27× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 381,694.3 | 168,333.4 | 2.27× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 367.1 | 161.9 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,222.3 | 83,861.0 | 2.27× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 364.2 | 160.5 | 2.27× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.9 | 161.7 | 2.27× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 365.7 | 161.1 | 2.27× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,430.3 | 83,875.0 | 2.27× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 376.9 | 165.9 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,250.0 | 83,763.9 | 2.27× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 364.5 | 160.4 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,187.9 | 1,842.8 | 2.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,918.3 | 2,164.1 | 2.27× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 374.7 | 164.8 | 2.27× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.0 | 161.4 | 2.27× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,121.2 | 6,647.7 | 2.27× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 336.0 | 147.7 | 2.28× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 397.9 | 174.9 | 2.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,053.0 | 6,613.6 | 2.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,761.4 | 6,484.8 | 2.28× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 120.8 | 2.28× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,031.2 | 35,589.6 | 2.28× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 862,486.0 | 378,750.0 | 2.28× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,776.4 | 6,488.6 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 354.5 | 155.6 | 2.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,053.0 | 6,606.1 | 2.28× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,140.2 | 6,643.9 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 362.9 | 159.2 | 2.28× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,207.5 | 1,845.2 | 2.28× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 254.0 | 111.4 | 2.28× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,753.7 | 768.9 | 2.28× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.4 | 162.4 | 2.28× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 331.2 | 145.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 355.5 | 155.6 | 2.28× faster |
| bincount | 1,024 elements | 1,553.5 | 679.9 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 537.2 | 235.0 | 2.29× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 386,222.3 | 168,930.3 | 2.29× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 245.3 | 107.3 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.2 | 1,113.3 | 2.29× faster |
| signbit | 3 elements | 236.4 | 103.3 | 2.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 385,778.0 | 168,541.7 | 2.29× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 371.7 | 162.3 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 411.5 | 179.6 | 2.29× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 340.0 | 148.3 | 2.29× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,913.7 | 3,888.0 | 2.29× faster |
| Column-major output: less | 16 × 8, float64, transposed | 370.8 | 161.5 | 2.30× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 365.4 | 159.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 161.7 | 70.3 | 2.30× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 370.5 | 161.1 | 2.30× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 329.6 | 143.3 | 2.30× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 307,350.0 | 133,616.6 | 2.30× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,594.3 | 3,299.8 | 2.30× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 387,708.3 | 168,319.3 | 2.30× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,806.3 | 5,557.7 | 2.30× faster |
| fabs | 3 elements | 243.2 | 105.5 | 2.30× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 307,516.8 | 133,408.4 | 2.31× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 878,014.0 | 380,819.4 | 2.31× faster |
| minimum | 512 × 1, float64 | 414.2 | 179.3 | 2.31× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 270.4 | 2.31× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 270.4 | 2.31× faster |
| mod | 3 elements | 260.9 | 112.9 | 2.31× faster |
| atleast 1d | 3 elements | 161.8 | 70.0 | 2.31× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 405.0 | 175.0 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 351.9 | 152.0 | 2.31× faster |
| remainder | 3 elements | 260.9 | 112.7 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 688.0 | 297.0 | 2.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,425.9 | 1,910.5 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 93,850.0 | 40,503.3 | 2.32× faster |
| Output reuse: assign float to bool | 576 elements | 275.4 | 118.9 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.7 | 157.8 | 2.32× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,230.9 | 961.8 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.4 | 391.6 | 2.32× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,097.4 | 47,402.6 | 2.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.1 | 787.4 | 2.32× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,406.7 | 2,325.8 | 2.32× faster |
| Arguments: argsort axis | 8 × 3, float64 | 912.8 | 392.6 | 2.33× faster |
| floor divide | 3 elements | 260.0 | 111.8 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,055.6 | 47,305.4 | 2.33× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,125.0 | 47,333.4 | 2.33× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,807.3 | 776.1 | 2.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.9 | 786.0 | 2.33× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,194.3 | 47,291.6 | 2.33× faster |
| shape | 1,024 elements | 137.2 | 58.9 | 2.33× faster |
| rint | 3 elements | 236.8 | 101.6 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 250.1 | 2.33× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 875.0 | 375.1 | 2.33× faster |
| Output reuse: assign int to bool | 576 elements | 280.1 | 120.0 | 2.33× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 93,958.3 | 40,237.5 | 2.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,246.5 | 961.8 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 902.3 | 386.1 | 2.34× faster |
| ravel multi index | 1,024 elements | 3,615.5 | 1,546.9 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.3 | 1,147.5 | 2.34× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,236.1 | 956.6 | 2.34× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,383.1 | 2,302.7 | 2.34× faster |
| shape | 3 elements | 137.4 | 58.8 | 2.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,872.2 | 1,227.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.7 | 1,146.8 | 2.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,041.0 | 1,725.5 | 2.34× faster |
| integer operator.less | 1,024 elements, int64 | 437.5 | 186.7 | 2.34× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 18,768.9 | 8,009.4 | 2.34× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,381.5 | 2,296.5 | 2.34× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 465.0 | 198.3 | 2.34× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 312,425.0 | 133,200.0 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 437.5 | 186.5 | 2.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,258.7 | 961.8 | 2.35× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.0 | 186.5 | 2.35× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 311,016.6 | 132,400.0 | 2.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 410.7 | 174.7 | 2.35× faster |
| Output reuse: assign bool to bool | 576 elements | 277.5 | 118.0 | 2.35× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,039.8 | 1,718.0 | 2.35× faster |
| nonzero | 3 elements | 341.7 | 145.2 | 2.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,044.5 | 1,718.0 | 2.35× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 265,081.7 | 112,600.8 | 2.35× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 265,340.0 | 112,562.5 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 265,000.0 | 112,356.7 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 265,097.5 | 112,350.8 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 108,138.3 | 45,756.7 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,711.1 | 1,147.1 | 2.36× faster |
| fromiter | 3 elements | 356.0 | 150.5 | 2.37× faster |
| isfinite | 3 elements | 239.1 | 101.0 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.8 | 186.3 | 2.37× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 108,010.0 | 45,613.3 | 2.37× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,566.7 | 5,729.2 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,714.2 | 1,146.2 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,712.7 | 1,145.5 | 2.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,058.7 | 1,713.0 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 540.6 | 228.0 | 2.37× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,360.4 | 2,260.5 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,097.4 | 44,722.0 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,305.7 | 44,777.7 | 2.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,412.0 | 119,364.1 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 106,222.3 | 44,736.0 | 2.37× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 252.3 | 106.2 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,250.0 | 44,736.3 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,268.4 | 119,268.9 | 2.38× faster |
| Output reuse: multiply | 512 × 3, float64 | 540.4 | 227.5 | 2.38× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,252.5 | 1,789.7 | 2.38× faster |
| Arguments: fromiter count | 8 Python integers | 421.9 | 177.4 | 2.38× faster |
| random.rand | 1,024 elements | 3,771.8 | 1,585.9 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,280.3 | 2,219.7 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 444.2 | 186.5 | 2.38× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,300.4 | 965.2 | 2.38× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,440.6 | 1,863.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 411.8 | 172.7 | 2.38× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,275.7 | 1,792.4 | 2.39× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.2 | 107.0 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.6 | 1,103.5 | 2.39× faster |
| integer operator.invert | 1,024 elements, int64 | 413.6 | 173.2 | 2.39× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,318.0 | 551.5 | 2.39× faster |
| isnan | 3 elements | 239.3 | 100.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.4 | 1,099.3 | 2.40× faster |
| distance | 1,024 elements | 1,277.6 | 532.7 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 448.0 | 186.6 | 2.40× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,534.7 | 1,888.9 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 602.5 | 251.0 | 2.40× faster |
| Array protocol: pickle | 3 int64 elements | 2,756.3 | 1,147.9 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,631.5 | 1,094.7 | 2.40× faster |
| integer floor divide | 3 elements, int64 | 249.2 | 103.6 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 591.5 | 245.9 | 2.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,798.7 | 1,163.1 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.4 | 1,094.1 | 2.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,136.4 | 6,284.1 | 2.41× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,329.9 | 967.0 | 2.41× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,737.7 | 6,528.1 | 2.41× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,231.1 | 6,314.5 | 2.41× faster |
| integer mod | 3 elements, int64 | 249.3 | 103.3 | 2.41× faster |
| arange: float dtype | 576 elements | 474.1 | 196.5 | 2.41× faster |
| integer remainder | 3 elements, int64 | 249.1 | 103.2 | 2.41× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,514.2 | 2,284.2 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 525.5 | 217.6 | 2.42× faster |
| copysign | 3 elements | 263.6 | 109.2 | 2.42× faster |
| trunc | 3 elements | 244.1 | 101.0 | 2.42× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,828,641.6 | 1,584,950.0 | 2.42× faster |
| reshape | 3 elements | 419.7 | 173.6 | 2.42× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,329.9 | 963.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 421.2 | 174.2 | 2.42× faster |
| arange | 1,024 elements | 416.6 | 172.2 | 2.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 540.7 | 223.4 | 2.42× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,736.0 | 26,333.4 | 2.42× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,876.5 | 6,558.6 | 2.42× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,927.9 | 2,448.7 | 2.42× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,316.1 | 543.5 | 2.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,125.0 | 6,246.2 | 2.42× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,198.3 | 2,146.5 | 2.42× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,604.2 | 1,901.0 | 2.42× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,921,500.0 | 793,266.6 | 2.42× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,818.3 | 750.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,333.0 | 1,375.1 | 2.42× faster |
| isinf | 3 elements | 241.7 | 99.7 | 2.42× faster |
| hypot | 3 elements | 247.2 | 102.0 | 2.42× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 292.0 | 2.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 292.0 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,763.6 | 26,291.7 | 2.43× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,234.8 | 6,280.4 | 2.43× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,916.7 | 26,347.0 | 2.43× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,342.0 | 965.2 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,667.0 | 1,098.3 | 2.43× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,819.3 | 26,278.0 | 2.43× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,819.6 | 749.0 | 2.43× faster |
| fmax | 3 elements | 272.8 | 112.3 | 2.43× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,633.6 | 1,907.1 | 2.43× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,045.2 | 2,076.4 | 2.43× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,494.2 | 2,260.8 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,671.2 | 1,098.6 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,668.5 | 1,097.3 | 2.43× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,543.4 | 1,868.0 | 2.43× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,062.3 | 4,136.1 | 2.43× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,066.4 | 4,136.8 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,674.6 | 1,098.6 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,674.6 | 1,097.7 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 233.1 | 95.6 | 2.44× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,968.5 | 2,448.1 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,669.4 | 1,094.6 | 2.44× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,345,141.8 | 551,058.2 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,988.1 | 1,223.3 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 598.0 | 244.5 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,675.3 | 1,093.6 | 2.45× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,895.4 | 4,859.8 | 2.45× faster |
| copy | 1,024 elements | 457.9 | 187.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,289.9 | 1,343.1 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,661.3 | 3,535.6 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,041.6 | 833.1 | 2.45× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,382.6 | 3,011.4 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,610.8 | 3,511.4 | 2.45× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,348.5 | 2,996.2 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,677.2 | 1,091.1 | 2.45× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 920.8 | 375.0 | 2.46× faster |
| Arguments: eye dtype | 512 × 3, int64 | 920.9 | 375.0 | 2.46× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 415.8 | 169.2 | 2.46× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,114.3 | 1,673.2 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,056.1 | 6,527.9 | 2.46× faster |
| fmin | 3 elements | 274.5 | 111.6 | 2.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,193.2 | 6,579.5 | 2.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,215.9 | 6,587.2 | 2.46× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,621.5 | 1,876.8 | 2.46× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,458.4 | 6,681.8 | 2.46× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,111.0 | 6,538.4 | 2.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 63,679.2 | 25,805.0 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 940.4 | 381.0 | 2.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,284.1 | 2,950.7 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,322.6 | 1,345.5 | 2.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,120.9 | 1,668.6 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,275.4 | 1,326.2 | 2.47× faster |
| Arguments: full array fill | 8 × 3, float64 | 479.9 | 194.2 | 2.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,477.3 | 6,666.6 | 2.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,265.2 | 6,579.5 | 2.47× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,947.5 | 2,000.3 | 2.47× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 453,241.6 | 183,216.8 | 2.47× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,126.1 | 1,667.7 | 2.47× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,131.5 | 1,668.2 | 2.48× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,040.0 | 2,034.7 | 2.48× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 410.8 | 165.8 | 2.48× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,303.0 | 2,947.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,029.1 | 1,222.3 | 2.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,144.0 | 6,503.7 | 2.48× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 420.5 | 169.4 | 2.48× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,641.7 | 1,862.8 | 2.49× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 624.1 | 250.4 | 2.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,319.2 | 1,328.8 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 672.7 | 269.2 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 670.9 | 268.2 | 2.50× faster |
| transpose | 16 × 64 | 243.9 | 97.2 | 2.51× faster |
| degrees | 3 elements | 224.0 | 89.1 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,180.7 | 1,264.6 | 2.52× faster |
| radians | 3 elements | 224.3 | 89.2 | 2.52× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,588.6 | 6,593.8 | 2.52× faster |
| transpose | 1 × 3 | 244.6 | 97.2 | 2.52× faster |
| deg2rad | 3 elements | 224.3 | 89.1 | 2.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.2 | 223.0 | 2.52× faster |
| rad2deg | 3 elements | 224.1 | 89.1 | 2.52× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.7 | 727.6 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.5 | 1,265.0 | 2.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,734.4 | 12,990.2 | 2.52× faster |
| empty like | 1,024 elements | 211.9 | 84.1 | 2.52× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,771.9 | 702.8 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 665.7 | 264.0 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.4 | 222.0 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 584.6 | 231.5 | 2.53× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,572.9 | 6,557.2 | 2.53× faster |
| Contour: readonly view | 100 × 2, float64 | 161.7 | 64.0 | 2.53× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,833.6 | 725.3 | 2.53× faster |
| Array method: readonly_view | 1,024 elements | 158.0 | 62.5 | 2.53× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.4 | 699.3 | 2.53× faster |
| Contour: readonly view | 36 × 2, float64 | 161.5 | 63.8 | 2.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,773.9 | 700.0 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.1 | 222.2 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.3 | 698.3 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,341.7 | 1,712.5 | 2.54× faster |
| Contour: readonly view | 12 × 2, float64 | 161.7 | 63.8 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.9 | 223.1 | 2.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,713.7 | 3,435.5 | 2.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,879.6 | 3,500.3 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.0 | 224.3 | 2.54× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,998.5 | 2,758.1 | 2.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,956.5 | 3,529.0 | 2.54× faster |
| Array method: readonly_view | 3 elements | 157.1 | 61.9 | 2.54× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,999.6 | 2,755.4 | 2.54× faster |
| Contour: readonly view | 1,000 × 2, float64 | 161.5 | 63.5 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.2 | 224.0 | 2.54× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,892.4 | 3,887.2 | 2.54× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,500.0 | 11,591.6 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 582.7 | 229.0 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.9 | 223.3 | 2.55× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 8,828.1 | 3,464.5 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.5 | 2.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.9 | 370.9 | 2.55× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,327.3 | 91,465.5 | 2.55× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,417.7 | 91,432.3 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.2 | 221.7 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.2 | 223.0 | 2.56× faster |
| atleast 2d | 3 elements | 309.3 | 120.8 | 2.56× faster |
| atleast 2d | 1,024 elements | 308.6 | 120.4 | 2.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,755.6 | 91,382.5 | 2.57× faster |
| Contour: fill rows | 40 × 2, float64 | 491.9 | 191.5 | 2.57× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,801.7 | 2,258.1 | 2.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,972.7 | 91,400.7 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.0 | 223.6 | 2.57× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,822.1 | 2,263.1 | 2.57× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 271,700.0 | 105,608.2 | 2.57× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,599.3 | 23,550.9 | 2.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 271,566.6 | 105,533.4 | 2.57× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 442,366.6 | 171,825.0 | 2.57× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,274.0 | 494.6 | 2.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 271,925.0 | 105,566.6 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,016.6 | 105,525.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 584.5 | 226.6 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.3 | 223.3 | 2.58× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 445,766.6 | 172,658.4 | 2.58× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 401,733.4 | 155,300.0 | 2.59× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,295.1 | 2,817.8 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 684.1 | 264.2 | 2.59× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,600.0 | 155,308.2 | 2.59× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 402,750.0 | 155,308.4 | 2.59× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 402,858.2 | 155,283.4 | 2.59× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 450,175.0 | 173,375.0 | 2.60× faster |
| sqrt | 3 elements | 221.2 | 85.1 | 2.60× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 176.8 | 68.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 965.2 | 371.4 | 2.60× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,286.2 | 494.8 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 704.1 | 270.8 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 949.7 | 365.2 | 2.60× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,538.3 | 3,659.7 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,297.2 | 1,264.6 | 2.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 586.5 | 224.6 | 2.61× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,393,925.0 | 532,650.0 | 2.62× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 710.5 | 271.5 | 2.62× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 490.8 | 187.5 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.0 | 223.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,318.7 | 1,266.9 | 2.62× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,393,950.0 | 531,350.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 704.8 | 268.6 | 2.62× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,807.8 | 688.6 | 2.63× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,801.2 | 685.7 | 2.63× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,901.0 | 10,619.8 | 2.63× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 332.9 | 2.63× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,906.2 | 10,614.6 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 453.6 | 172.5 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 683.4 | 259.8 | 2.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.4 | 349.8 | 2.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,351.6 | 3,551.1 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 711.6 | 270.2 | 2.63× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 714.1 | 271.0 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 454.9 | 172.5 | 2.64× faster |
| integer operator.remainder | 3 elements, int64 | 259.7 | 98.4 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.5 | 223.0 | 2.64× faster |
| arange | 3 elements | 252.6 | 95.7 | 2.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 599.0 | 226.9 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,819.8 | 689.1 | 2.64× faster |
| result type | 1,024 elements | 131.9 | 49.9 | 2.64× faster |
| isscalar | 1,024 elements | 467.0 | 176.7 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 695.0 | 262.9 | 2.64× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 179.0 | 67.7 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,817.6 | 687.3 | 2.64× faster |
| diag | 32 elements | 898.6 | 339.6 | 2.65× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,937.5 | 3,753.4 | 2.65× faster |
| result type | 3 elements | 132.3 | 49.9 | 2.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 729,733.4 | 275,166.6 | 2.65× faster |
| isscalar | 3 elements | 467.6 | 176.2 | 2.65× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 627.0 | 236.1 | 2.66× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 730,858.2 | 274,766.8 | 2.66× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,475.7 | 3,559.0 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,326.5 | 1,249.4 | 2.66× faster |
| positive | 3 elements | 228.2 | 85.7 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 724.6 | 271.8 | 2.67× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 243,675.0 | 91,350.0 | 2.67× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 81,000.0 | 30,361.3 | 2.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 901.8 | 337.8 | 2.67× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 839.7 | 314.5 | 2.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 196.6 | 73.6 | 2.67× faster |
| negative | 3 elements | 228.9 | 85.6 | 2.67× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,625.6 | 607.7 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,343.4 | 1,249.3 | 2.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 902.5 | 337.0 | 2.68× faster |
| floor | 3 elements | 227.5 | 84.8 | 2.68× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,503.5 | 3,541.7 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,917.0 | 1,458.1 | 2.69× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,870.3 | 1,439.1 | 2.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 683.6 | 253.9 | 2.69× faster |
| integer positive | 3 elements, int64 | 230.1 | 85.4 | 2.69× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 96,106,590.5 | 35,629,145.8 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 198.6 | 73.6 | 2.70× faster |
| operator.floordiv | 3 elements | 266.2 | 98.6 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.7 | 208.3 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 729.7 | 270.0 | 2.70× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,210.2 | 2,667.7 | 2.70× faster |
| ceil | 3 elements | 227.5 | 84.2 | 2.70× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,486,516.6 | 549,366.6 | 2.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,485,758.4 | 548,775.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 686.9 | 253.6 | 2.71× faster |
| sign | 3 elements | 229.9 | 84.9 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.4 | 207.0 | 2.71× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,588.5 | 6,114.6 | 2.71× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,203.5 | 2,653.5 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,919.3 | 2,179.7 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,918.9 | 2,179.5 | 2.72× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,583.2 | 6,104.3 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 724.3 | 266.6 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 621.4 | 228.5 | 2.72× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,770.8 | 651.0 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.3 | 206.7 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.9 | 206.4 | 2.72× faster |
| integer negative | 3 elements, int64 | 229.1 | 84.1 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,325.5 | 1,220.7 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,324.9 | 1,220.4 | 2.72× faster |
| bitwise not | 3 elements | 230.2 | 84.5 | 2.72× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,911.3 | 1,435.4 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,333.3 | 1,223.3 | 2.72× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,408.8 | 2,716.5 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 206.5 | 2.73× faster |
| absolute | 3 elements | 229.6 | 84.2 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.7 | 207.4 | 2.73× faster |
| logical not | 3 elements | 229.9 | 84.3 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 733.9 | 268.9 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,618.7 | 3,523.1 | 2.73× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,029.5 | 1,842.0 | 2.73× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,419.4 | 2,716.9 | 2.73× faster |
| integer absolute | 3 elements, int64 | 226.6 | 83.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 692.9 | 253.6 | 2.73× faster |
| divide | 3 elements | 242.3 | 88.7 | 2.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,447.4 | 3,457.0 | 2.73× faster |
| bitwise invert | 3 elements | 230.6 | 84.4 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 730.3 | 267.1 | 2.73× faster |
| invert | 3 elements | 230.7 | 84.4 | 2.73× faster |
| nonzero | 1,024 elements | 2,390.9 | 874.3 | 2.73× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 279,600.0 | 102,141.6 | 2.74× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 279,491.8 | 102,058.4 | 2.74× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 230,823.3 | 84,286.6 | 2.74× faster |
| integer abs | 3 elements, int64 | 227.2 | 82.9 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 717.1 | 261.7 | 2.74× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,504.5 | 82,297.9 | 2.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 199.9 | 72.9 | 2.74× faster |
| abs | 3 elements | 230.7 | 84.2 | 2.74× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,958.3 | 3,632.0 | 2.74× faster |
| true divide | 3 elements | 241.9 | 88.2 | 2.74× faster |
| Output reuse: square | 8 × 3, float64 | 204.5 | 74.5 | 2.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 226,154.7 | 82,372.4 | 2.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,487.1 | 8,553.5 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 230.4 | 83.9 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,063.1 | 84,145.8 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.7 | 206.7 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 567.1 | 206.4 | 2.75× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,963.5 | 10,166.6 | 2.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,043.4 | 1,833.3 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.1 | 206.1 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 580.6 | 210.9 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 206.9 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.6 | 208.3 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.4 | 206.4 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 206.7 | 2.76× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 576.8 | 209.3 | 2.76× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,609.4 | 4,937.5 | 2.76× faster |
| left shift | 3 elements | 246.0 | 89.3 | 2.76× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,984.4 | 10,151.0 | 2.76× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.6 | 208.0 | 2.76× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,784.6 | 647.1 | 2.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 201.2 | 72.9 | 2.76× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,946.2 | 1,066.9 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.0 | 206.4 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.1 | 247.1 | 2.76× faster |
| ix | 1,024 elements | 1,257.6 | 454.8 | 2.77× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,773.9 | 641.5 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 206.4 | 2.77× faster |
| Arguments: reshape copy | 8 × 3, float64 | 663.1 | 239.6 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.0 | 223.6 | 2.77× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,848.0 | 4,639.2 | 2.77× faster |
| flip | 1,024 elements | 267.7 | 96.7 | 2.77× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,225.1 | 6,940.7 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.0 | 223.8 | 2.77× faster |
| Arguments: interp boundaries | 8 elements | 908.9 | 328.0 | 2.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 571.0 | 206.1 | 2.77× faster |
| flip | 3 elements | 267.9 | 96.7 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 230.0 | 83.0 | 2.77× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 26,949,777.7 | 9,714,993.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 689.3 | 248.4 | 2.78× faster |
| take | 1,024 elements | 2,909.6 | 1,047.9 | 2.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,760.8 | 81,991.9 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 573.6 | 206.4 | 2.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,763.9 | 81,939.7 | 2.78× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.3 | 637.6 | 2.78× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.9 | 637.7 | 2.78× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,513.8 | 3,416.7 | 2.78× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,775.8 | 637.5 | 2.79× faster |
| Arguments: eye dtype | 8 × 3, int64 | 686.9 | 246.5 | 2.79× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,876.9 | 1,391.0 | 2.79× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,848.9 | 4,968.8 | 2.79× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,713,508.4 | 614,675.0 | 2.79× faster |
| integer maximum | 3 elements, int64 | 247.6 | 88.8 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,859.4 | 4,963.6 | 2.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,959.0 | 81,995.4 | 2.79× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,857.4 | 81,926.9 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 578.9 | 207.2 | 2.79× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,869.8 | 4,963.6 | 2.79× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 967.5 | 346.0 | 2.80× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,864.5 | 4,958.4 | 2.80× faster |
| Array method: prod | 3 elements | 440.3 | 157.4 | 2.80× faster |
| integer minimum | 3 elements, int64 | 248.4 | 88.8 | 2.80× faster |
| Arguments: diag offset | 512 × 3, float64 | 583.4 | 208.4 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 581.7 | 207.7 | 2.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,719,000.0 | 613,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 223.6 | 2.80× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,859.4 | 4,942.7 | 2.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,887.6 | 81,946.7 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.4 | 223.6 | 2.81× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,869.8 | 4,942.6 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 708.0 | 252.3 | 2.81× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,812.5 | 645.8 | 2.81× faster |
| subtract | 3 elements | 249.5 | 88.9 | 2.81× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 861,158.2 | 306,683.4 | 2.81× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,864.6 | 4,937.5 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,436.8 | 1,223.3 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 710.6 | 252.9 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,268.1 | 83,729.9 | 2.81× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 230,111.9 | 81,890.3 | 2.81× faster |
| fmin.different | 3 elements | 254.8 | 90.6 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 701.7 | 249.5 | 2.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,909.1 | 83,835.6 | 2.81× faster |
| right shift | 3 elements | 246.2 | 87.4 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 715.3 | 253.9 | 2.82× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,099.8 | 2,518.5 | 2.82× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,014.2 | 714.4 | 2.82× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,919.9 | 1,390.2 | 2.82× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 864,525.0 | 306,541.6 | 2.82× faster |
| integer subtract | 3 elements, int64 | 248.1 | 87.9 | 2.82× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,805.4 | 639.6 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 584.1 | 206.4 | 2.83× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,117.1 | 2,514.4 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 588.9 | 208.0 | 2.83× faster |
| bitwise or | 3 elements | 247.9 | 87.4 | 2.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,812.1 | 638.3 | 2.84× faster |
| add | 3 elements | 248.9 | 87.6 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,046.7 | 720.4 | 2.84× faster |
| bitwise and | 3 elements | 247.9 | 87.3 | 2.84× faster |
| bitwise xor | 3 elements | 248.0 | 87.3 | 2.84× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,820.4 | 640.4 | 2.84× faster |
| maximum | 3 elements | 252.3 | 88.7 | 2.84× faster |
| minimum | 3 elements | 252.3 | 88.7 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,487.5 | 8,960.8 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,464.4 | 8,951.2 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.1 | 1,375.1 | 2.85× faster |
| logical and | 3 elements | 250.1 | 87.8 | 2.85× faster |
| integer multiply | 3 elements, int64 | 248.8 | 87.3 | 2.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 833.1 | 292.1 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,469.4 | 1,216.1 | 2.85× faster |
| logical or | 3 elements | 250.5 | 87.8 | 2.85× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,804.2 | 632.1 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 730.0 | 255.7 | 2.85× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,832.1 | 641.7 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 583.0 | 204.1 | 2.86× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 451,308.4 | 157,966.6 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,492.3 | 1,222.3 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.9 | 1,145.8 | 2.86× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,796.7 | 628.7 | 2.86× faster |
| logical xor | 3 elements | 248.6 | 87.0 | 2.86× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 807.3 | 282.4 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.3 | 224.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,239.6 | 433.4 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.1 | 1,144.0 | 2.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 721.0 | 252.0 | 2.86× faster |
| operator.divmod | 3 elements | 601.8 | 210.2 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.0 | 83.1 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 715.0 | 249.7 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,327.8 | 1,161.8 | 2.86× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 452,466.6 | 157,933.4 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 594.1 | 207.4 | 2.86× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,937.5 | 4,166.5 | 2.87× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,811.7 | 631.7 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 736.7 | 256.8 | 2.87× faster |
| multiply | 3 elements | 251.4 | 87.6 | 2.87× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,816.7 | 632.9 | 2.87× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 464,033.4 | 161,650.0 | 2.87× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,303.0 | 453.5 | 2.87× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 464,358.4 | 161,608.4 | 2.87× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 453,316.8 | 157,725.0 | 2.87× faster |
| integer add | 3 elements, int64 | 250.6 | 87.2 | 2.87× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,258.4 | 157,916.8 | 2.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,320.4 | 806.3 | 2.88× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,813.7 | 7,926.0 | 2.88× faster |
| squeeze | 1 × 3 | 198.5 | 69.0 | 2.88× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,833.7 | 636.7 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,843.4 | 1,334.3 | 2.88× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 724.9 | 251.6 | 2.88× faster |
| Output reuse: take | 512 × 3, float64 | 3,770.6 | 1,305.7 | 2.89× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,810.8 | 7,896.0 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,976.5 | 41,161.4 | 2.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 724.6 | 250.7 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,330.9 | 1,152.2 | 2.89× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 384.0 | 132.7 | 2.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 773.4 | 266.9 | 2.90× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,865.9 | 1,334.2 | 2.90× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,140.8 | 41,091.3 | 2.90× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,923.6 | 1,007.8 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,334.0 | 1,149.1 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,276.4 | 1,129.2 | 2.90× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,407.0 | 829.5 | 2.90× faster |
| sign | 1,024 elements | 958.6 | 330.3 | 2.90× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 562.5 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,336.1 | 1,148.8 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 762.0 | 262.4 | 2.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,528.1 | 19,454.1 | 2.91× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,168.8 | 4,187.5 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 777.0 | 267.1 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 383.4 | 131.8 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 746.4 | 256.5 | 2.91× faster |
| Arguments: full dtype | 512 × 3, int64 | 825.0 | 283.4 | 2.91× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,816.6 | 966.7 | 2.91× faster |
| diagonal | 32 × 32 | 398.9 | 136.9 | 2.91× faster |
| Array method: astype | 1,024 elements | 639.9 | 219.6 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 725.9 | 249.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,542.0 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,028.0 | 44,541.7 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 748.2 | 256.2 | 2.92× faster |
| ix | 3 elements | 1,268.0 | 434.1 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,390.7 | 476.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,388.1 | 475.1 | 2.92× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,710.0 | 4,349.4 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.6 | 1,120.1 | 2.92× faster |
| normalize | 1,024 elements | 1,429.5 | 489.1 | 2.92× faster |
| around.decimals | 3 elements | 1,424.9 | 487.5 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,570.1 | 1,221.0 | 2.92× faster |
| floor divide | 1,024 elements | 5,033.0 | 1,721.2 | 2.92× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 129,861.0 | 44,402.7 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,275.4 | 1,119.8 | 2.93× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,854.1 | 9,520.9 | 2.93× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,807.3 | 9,500.0 | 2.93× faster |
| Arguments: diag offset | 8 × 3, float64 | 589.2 | 201.2 | 2.93× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,454.9 | 3,229.2 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.5 | 222.3 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,279.3 | 1,118.5 | 2.93× faster |
| diagonal | 1 × 3 | 400.8 | 136.7 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.3 | 223.0 | 2.93× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,475.8 | 3,229.2 | 2.93× faster |
| bool | scalar 3 | 165.1 | 56.2 | 2.94× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,479.2 | 3,229.1 | 2.94× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,313.7 | 9,985.8 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,591.8 | 1,222.7 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 731.6 | 249.0 | 2.94× faster |
| Output reuse: round | 512 × 3, float64 | 733.6 | 249.7 | 2.94× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,821.3 | 619.6 | 2.94× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,482.6 | 3,225.7 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,384.3 | 1,151.2 | 2.94× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,336.9 | 9,978.3 | 2.94× faster |
| copysign | 1,024 elements | 707.6 | 240.5 | 2.94× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 268,125.0 | 91,133.4 | 2.94× faster |
| bool | scalar 1,024 | 165.2 | 56.1 | 2.94× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,817.5 | 617.5 | 2.94× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,805.0 | 612.9 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 653.8 | 222.0 | 2.94× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,807.1 | 613.3 | 2.95× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,805.0 | 612.5 | 2.95× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,614.5 | 1,904.2 | 2.95× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,812.5 | 614.2 | 2.95× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,237.4 | 1,774.4 | 2.95× faster |
| flatnonzero | 1,024 elements | 2,638.7 | 893.8 | 2.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.9 | 222.0 | 2.95× faster |
| Array method: min | 1,024 elements | 459.5 | 155.5 | 2.95× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,780.0 | 602.3 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 721.7 | 244.1 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,127.4 | 719.1 | 2.96× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,328.8 | 448.7 | 2.96× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,786.5 | 603.1 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 569.0 | 192.1 | 2.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,436.7 | 4,530.8 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 206.4 | 2.97× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,783.0 | 16,772.4 | 2.97× faster |
| fliplr | 3 elements | 233.8 | 78.8 | 2.97× faster |
| round.decimals | 3 elements | 1,428.1 | 481.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 568.4 | 191.4 | 2.97× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,831.7 | 616.2 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.0 | 223.6 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.5 | 223.8 | 2.97× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,804.2 | 606.3 | 2.98× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,807.4 | 4,638.8 | 2.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 198.1 | 66.6 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 565.9 | 190.1 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 744.3 | 250.0 | 2.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,327.3 | 445.6 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 568.4 | 190.8 | 2.98× faster |
| divmod | 3 elements | 598.5 | 200.9 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 695.6 | 233.4 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 565.8 | 189.8 | 2.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,840.3 | 1,287.6 | 2.98× faster |
| Array method: max | 1,024 elements | 458.9 | 153.8 | 2.98× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.6 | 205.9 | 2.98× faster |
| fliplr | 1,024 elements | 235.1 | 78.8 | 2.99× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,807.9 | 605.4 | 2.99× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,827.9 | 612.1 | 2.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,533.8 | 4,530.4 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.3 | 224.0 | 2.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,383.3 | 1,131.8 | 2.99× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,954.8 | 3,329.8 | 2.99× faster |
| Output reuse: signbit | 8 × 3, float64 | 200.3 | 67.0 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 566.7 | 189.5 | 2.99× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,920.1 | 3,316.0 | 2.99× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,819.2 | 607.5 | 2.99× faster |
| mod | 1,024 elements | 5,117.8 | 1,708.9 | 2.99× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,958.6 | 36,048.0 | 2.99× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,848.7 | 617.1 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 207.2 | 3.00× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,507.6 | 6,507.6 | 3.00× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,819.2 | 2,608.3 | 3.00× faster |
| in-place add | 1,024 elements | 625.2 | 208.5 | 3.00× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,814.4 | 2,605.8 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 206.5 | 3.00× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,821.3 | 607.1 | 3.00× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,831.3 | 610.4 | 3.00× faster |
| remainder | 1,024 elements | 5,120.2 | 1,706.2 | 3.00× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,066.1 | 35,995.6 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 206.9 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.2 | 208.2 | 3.00× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,839.6 | 612.5 | 3.00× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,819.6 | 605.8 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 206.7 | 3.00× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,000.0 | 9,317.8 | 3.01× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,953.1 | 9,302.1 | 3.01× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 567.9 | 189.0 | 3.01× faster |
| in-place subtract | 1,024 elements | 624.9 | 207.9 | 3.01× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,979.1 | 9,307.2 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.5 | 205.7 | 3.01× faster |
| in-place bitwise and | 1,024 elements | 625.2 | 207.9 | 3.01× faster |
| in-place right shift | 1,024 elements | 625.2 | 207.9 | 3.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,063.9 | 35,940.1 | 3.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.5 | 223.6 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 713.9 | 237.1 | 3.01× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,500.0 | 6,477.3 | 3.01× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,037.4 | 35,881.5 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.0 | 205.6 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 768.7 | 255.2 | 3.01× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 166.0 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 764.0 | 253.6 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 573.9 | 190.4 | 3.01× faster |
| Output reuse: degrees | 8 × 3, float64 | 218.9 | 72.6 | 3.01× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,932.3 | 9,265.6 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.0 | 230.8 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 709.3 | 234.9 | 3.02× faster |
| Array method: sum | 1,024 elements | 562.8 | 186.3 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 580.2 | 192.1 | 3.02× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 673.7 | 223.0 | 3.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,248.4 | 1,405.8 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 721.4 | 238.6 | 3.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,583.4 | 9,119.7 | 3.02× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,894.4 | 1,287.4 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,582.4 | 2,836.6 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.1 | 205.6 | 3.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.1 | 1,500.1 | 3.03× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,271.4 | 1,739.7 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 582.0 | 191.9 | 3.03× faster |
| 2D vector unary plus | pre-existing rows | 238.6 | 78.6 | 3.03× faster |
| Output reuse: rint | 8 × 3, float64 | 198.2 | 65.3 | 3.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.8 | 222.0 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,762.6 | 909.8 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 578.4 | 190.4 | 3.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,762.8 | 909.5 | 3.04× faster |
| Output reuse: radians | 8 × 3, float64 | 219.1 | 72.1 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 445.7 | 146.7 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 630.5 | 207.4 | 3.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,619.8 | 9,073.0 | 3.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,604.2 | 9,067.8 | 3.04× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,312.3 | 2,729.8 | 3.05× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,712.8 | 1,218.9 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 772.6 | 253.6 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,665.9 | 875.0 | 3.05× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 939.6 | 308.4 | 3.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,712.7 | 1,217.8 | 3.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,720.4 | 1,220.3 | 3.05× faster |
| broadcast arrays | 1,024 elements | 752.0 | 246.6 | 3.05× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,445.8 | 1,129.2 | 3.05× faster |
| integer less equal | 3 elements, int64 | 249.5 | 81.7 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 582.4 | 190.8 | 3.05× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,958.2 | 3,917.0 | 3.05× faster |
| 3D vector unary plus | pre-existing rows | 239.5 | 78.4 | 3.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 937.0 | 306.6 | 3.06× faster |
| 3D vector negation | pre-existing rows | 241.0 | 78.8 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 621.3 | 203.1 | 3.06× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,942.7 | 961.8 | 3.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,207.9 | 1,374.9 | 3.06× faster |
| diag | 3 elements | 655.2 | 214.1 | 3.06× faster |
| integer not equal | 3 elements, int64 | 249.1 | 81.4 | 3.06× faster |
| integer equal | 3 elements, int64 | 249.2 | 81.3 | 3.06× faster |
| integer greater | 3 elements, int64 | 250.8 | 81.8 | 3.07× faster |
| integer greater equal | 3 elements, int64 | 251.5 | 81.9 | 3.07× faster |
| full | 1,024 elements | 645.2 | 209.9 | 3.07× faster |
| integer less | 3 elements, int64 | 250.7 | 81.5 | 3.08× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,051.5 | 341.8 | 3.08× faster |
| integer operator.negative | 3 elements, int64 | 241.4 | 78.4 | 3.08× faster |
| 2D vector component-wise division | pre-existing rows | 258.0 | 83.8 | 3.08× faster |
| hstack | 1,024 elements | 1,116.7 | 362.4 | 3.08× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,303.6 | 746.7 | 3.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 635.7 | 206.1 | 3.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 637.4 | 206.5 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 732.6 | 237.3 | 3.09× faster |
| Output reuse: isinf | 8 × 3, float64 | 206.5 | 66.9 | 3.09× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,490.5 | 806.6 | 3.09× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,605.8 | 2,462.9 | 3.09× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,603.1 | 2,460.6 | 3.09× faster |
| 2D vector negation | pre-existing rows | 241.1 | 78.0 | 3.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,768.9 | 1,219.6 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 724.9 | 234.5 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 586.6 | 189.8 | 3.09× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,943.6 | 952.3 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 239.3 | 77.3 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 738.8 | 238.6 | 3.10× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,780.7 | 574.6 | 3.10× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 420.5 | 135.5 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,007.9 | 1,613.9 | 3.10× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,419.2 | 779.5 | 3.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.4 | 583.3 | 3.10× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,779.2 | 573.1 | 3.10× faster |
| integer operator.invert | 3 elements, int64 | 243.9 | 78.6 | 3.10× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,275.0 | 4,275.0 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,333.5 | 750.2 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,333.5 | 750.1 | 3.11× faster |
| Output reuse: isfinite | 8 × 3, float64 | 207.1 | 66.6 | 3.11× faster |
| greater equal | 3 elements | 253.3 | 81.4 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 785.5 | 252.3 | 3.11× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,032.9 | 1,616.1 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.5 | 224.6 | 3.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 699.2 | 224.3 | 3.12× faster |
| integer operator.positive | 3 elements, int64 | 242.6 | 77.8 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 748.2 | 239.9 | 3.12× faster |
| 3D vector component-wise division | pre-existing rows | 259.5 | 83.2 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.9 | 708.0 | 3.12× faster |
| not equal | 3 elements | 253.4 | 81.2 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.1 | 708.0 | 3.12× faster |
| greater | 3 elements | 254.1 | 81.4 | 3.12× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,172.7 | 1,016.3 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.8 | 224.4 | 3.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,334.0 | 3.12× faster |
| Output reuse: isnan | 8 × 3, float64 | 206.7 | 66.1 | 3.12× faster |
| Output reuse: invert | 8 × 3, int64 | 200.2 | 64.1 | 3.13× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 773.4 | 247.4 | 3.13× faster |
| Arguments: ones dtype | 512 × 3, int64 | 820.8 | 262.5 | 3.13× faster |
| Output reuse: positive | 8 × 3, float64 | 209.9 | 67.1 | 3.13× faster |
| vstack | 1,024 elements | 1,482.0 | 473.6 | 3.13× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 788.4 | 252.0 | 3.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,006.3 | 3,195.8 | 3.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 645.7 | 206.1 | 3.13× faster |
| equal | 3 elements | 253.6 | 80.9 | 3.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,845.7 | 2,822.1 | 3.13× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 43,531.8 | 13,886.3 | 3.13× faster |
| Output reuse: floor | 8 × 3, float64 | 204.5 | 65.2 | 3.14× faster |
| broadcast arrays | 3 elements | 755.2 | 240.8 | 3.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 204.9 | 65.3 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,235.5 | 712.5 | 3.14× faster |
| operator.right shift | 3 elements | 261.4 | 83.3 | 3.14× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,766.0 | 2,153.6 | 3.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,685.5 | 1,173.0 | 3.14× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 778.4 | 247.5 | 3.15× faster |
| random.uniform | 1,024 elements | 5,091.9 | 1,618.9 | 3.15× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 623.5 | 198.1 | 3.15× faster |
| Arguments: full like dtype | 512 × 3, int64 | 970.9 | 308.4 | 3.15× faster |
| less | 3 elements | 254.8 | 80.9 | 3.15× faster |
| Output reuse: sign | 8 × 3, float64 | 213.0 | 67.6 | 3.15× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,882.3 | 596.2 | 3.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,816.6 | 575.0 | 3.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,708.3 | 8,764.0 | 3.16× faster |
| less equal | 3 elements | 256.1 | 81.0 | 3.16× faster |
| Output reuse: abs | 8 × 3, float64 | 205.9 | 65.1 | 3.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,611.4 | 8,722.1 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,625.0 | 8,722.0 | 3.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,583.4 | 8,708.3 | 3.17× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,701.1 | 852.7 | 3.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,717.2 | 1,173.2 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,919.2 | 5,020.8 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,611.3 | 8,708.3 | 3.17× faster |
| random.rand | 3 elements | 359.7 | 113.4 | 3.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,115.0 | 666.8 | 3.17× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,894.3 | 597.1 | 3.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,114.5 | 666.5 | 3.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,861.1 | 8,777.6 | 3.17× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,947.7 | 5,023.1 | 3.17× faster |
| 2D vector subtraction | pre-existing rows | 266.4 | 83.9 | 3.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,239.1 | 704.8 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,249.8 | 708.0 | 3.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,762.1 | 41,141.2 | 3.18× faster |
| Arguments: repeat counts | 8 × 3, float64 | 561.0 | 176.5 | 3.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 204.7 | 64.4 | 3.18× faster |
| Output reuse: negative | 8 × 3, float64 | 206.4 | 64.9 | 3.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,847.0 | 8,750.0 | 3.18× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,997.9 | 1,570.4 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,666.6 | 4,292.0 | 3.18× faster |
| eye | 32 × 32 | 979.0 | 307.3 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,879.7 | 41,064.9 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 660.2 | 207.0 | 3.19× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,734.5 | 1,171.1 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,292.0 | 4,167.0 | 3.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.9 | 83.6 | 3.19× faster |
| Output reuse: logical not | 8 × 3, float64 | 210.1 | 65.8 | 3.19× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,014.3 | 1,570.7 | 3.19× faster |
| linalg.norm | 1,024 elements | 802.7 | 251.4 | 3.19× faster |
| integer operator.subtract | 3 elements, int64 | 263.1 | 82.4 | 3.19× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,565.6 | 803.4 | 3.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,846.5 | 2,769.0 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,831.0 | 95,695.2 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.4 | 207.2 | 3.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,768.6 | 95,557.7 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.1 | 208.2 | 3.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,750.0 | 8,666.7 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.9 | 207.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.9 | 207.4 | 3.21× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,768.4 | 1,174.4 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,375.0 | 4,166.0 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 613.0 | 190.9 | 3.21× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,259.2 | 95,678.5 | 3.21× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,407.0 | 749.4 | 3.21× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,991.1 | 3,420.2 | 3.21× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,313.0 | 95,616.6 | 3.21× faster |
| 2D vector addition | pre-existing rows | 268.8 | 83.6 | 3.21× faster |
| integer divmod | 3 elements, int64 | 591.5 | 183.9 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 80,972.0 | 25,166.7 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,125.0 | 25,208.3 | 3.22× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,396.2 | 744.2 | 3.22× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 142,041.7 | 44,111.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 528.4 | 164.1 | 3.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,069.6 | 25,153.0 | 3.22× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,842.0 | 3,362.6 | 3.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.5 | 82.6 | 3.22× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 668.3 | 207.2 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,222.3 | 25,180.6 | 3.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,097.0 | 25,139.0 | 3.23× faster |
| operator.left shift | 3 elements | 265.6 | 82.3 | 3.23× faster |
| Output reuse: clip | 512 × 3, float64 | 2,127.3 | 659.1 | 3.23× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,843.3 | 3,358.9 | 3.23× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,402.6 | 744.2 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 80,986.3 | 25,083.3 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 616.5 | 190.9 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.4 | 205.7 | 3.23× faster |
| diff | 1,024 elements | 1,360.1 | 421.1 | 3.23× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 141,958.3 | 43,944.4 | 3.23× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,660.4 | 3,300.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.9 | 916.0 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.3 | 190.1 | 3.23× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.4 | 190.1 | 3.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.0 | 205.7 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.2 | 205.7 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 668.6 | 206.7 | 3.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 81,152.7 | 25,083.3 | 3.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 385.9 | 119.3 | 3.24× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,902.9 | 588.1 | 3.24× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,418.6 | 746.8 | 3.24× faster |
| Output reuse: any | 512 × 3, float64 | 4,012.4 | 1,238.3 | 3.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.3 | 82.5 | 3.24× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 143,055.6 | 44,138.6 | 3.24× faster |
| 3D vector subtraction | pre-existing rows | 268.2 | 82.7 | 3.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 669.1 | 206.4 | 3.24× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 142,708.3 | 44,013.7 | 3.24× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,424.4 | 747.4 | 3.24× faster |
| Arguments: full like array fill | 8 × 3, float64 | 579.4 | 178.5 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 190.4 | 3.25× faster |
| integer operator.add | 3 elements, int64 | 267.1 | 82.3 | 3.25× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,905.1 | 3,359.0 | 3.25× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,689.6 | 3,291.7 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,543.7 | 783.3 | 3.25× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,429.5 | 748.1 | 3.25× faster |
| integer operator.multiply | 3 elements, int64 | 267.2 | 82.3 | 3.25× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.3 | 136.8 | 3.25× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,418.0 | 744.2 | 3.25× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,294.1 | 6,550.6 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 190.1 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,272.9 | 6,542.3 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 672.2 | 206.7 | 3.25× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,433.3 | 748.1 | 3.25× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,406.4 | 739.8 | 3.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.3 | 82.5 | 3.25× faster |
| array | 1,024 elements | 19,657.5 | 6,036.9 | 3.26× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,117.5 | 4,334.1 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,438.1 | 4,124.8 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,320.2 | 6,539.4 | 3.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,728.0 | 1,143.2 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 446.5 | 136.9 | 3.26× faster |
| operator.xor | 3 elements | 268.3 | 82.3 | 3.26× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,873.3 | 880.6 | 3.26× faster |
| 3D vector addition | pre-existing rows | 269.5 | 82.5 | 3.27× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,431.9 | 6,557.4 | 3.27× faster |
| Output reuse: fabs | 8 × 3, float64 | 221.7 | 67.8 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.1 | 854.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,236.5 | 683.3 | 3.27× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,873.5 | 877.5 | 3.27× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,437.8 | 744.2 | 3.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,129.2 | 650.0 | 3.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 677.7 | 206.7 | 3.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,815.5 | 3,297.7 | 3.28× faster |
| positive | 1,024 elements | 619.2 | 188.7 | 3.28× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,333.0 | 1,625.0 | 3.28× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,471.7 | 1,970.8 | 3.28× faster |
| cumprod | 1,024 elements | 4,395.8 | 1,338.2 | 3.28× faster |
| trace | 32 × 32 | 703.1 | 213.9 | 3.29× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,863.0 | 3,303.6 | 3.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,005.8 | 3,345.3 | 3.29× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,750.0 | 12,986.1 | 3.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,112.5 | 641.7 | 3.29× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,498.5 | 1,971.5 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 680.8 | 206.4 | 3.30× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,669.8 | 505.2 | 3.31× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,479.4 | 749.9 | 3.31× faster |
| in-place floor divide | 1,024 elements | 1,792.1 | 542.0 | 3.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,928.6 | 3,303.6 | 3.31× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,704.6 | 515.2 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 13,793.3 | 4,165.6 | 3.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.8 | 208.0 | 3.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.8 | 208.0 | 3.31× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,848.5 | 6,291.7 | 3.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,809.4 | 3,262.0 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 324.2 | 97.7 | 3.32× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,095.5 | 1,234.4 | 3.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,300.3 | 41,078.5 | 3.32× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,476.7 | 746.4 | 3.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 313.5 | 94.5 | 3.32× faster |
| trace | 1 × 3 | 693.1 | 208.8 | 3.32× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.5 | 130.5 | 3.32× faster |
| frombuffer.offset | 3 elements | 324.1 | 97.5 | 3.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 295.8 | 3.32× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,897.8 | 570.4 | 3.33× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,454.2 | 41,000.5 | 3.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,765.2 | 6,234.9 | 3.33× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,824.2 | 6,550.8 | 3.33× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,765.2 | 6,231.0 | 3.33× faster |
| copy | 3 elements | 288.1 | 86.5 | 3.33× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,686.7 | 505.6 | 3.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,023.7 | 3,303.6 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,763.5 | 1,127.3 | 3.34× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,093.7 | 1,225.7 | 3.34× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 444.6 | 133.0 | 3.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,922.6 | 3,267.8 | 3.34× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 21,965.4 | 6,562.6 | 3.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,898.7 | 3,256.0 | 3.35× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,887.0 | 563.6 | 3.35× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,818.2 | 6,215.9 | 3.35× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 360,816.6 | 107,716.6 | 3.35× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,590.0 | 2,862.5 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,981.6 | 591.5 | 3.35× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,391.2 | 1,608.7 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.1 | 833.1 | 3.35× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,533.4 | 1,054.2 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,234.4 | 6,927.1 | 3.35× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,910.7 | 569.6 | 3.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,107.1 | 1,222.2 | 3.36× faster |
| where | 3 elements | 510.8 | 151.9 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,348.9 | 6,932.4 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,458.4 | 6,963.6 | 3.37× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,170.1 | 1,237.9 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 729.6 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,354.1 | 6,927.1 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.1 | 667.1 | 3.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.1 | 666.9 | 3.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,712.5 | 1,100.0 | 3.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,071.4 | 1,206.3 | 3.38× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,185.8 | 1,239.6 | 3.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 608.4 | 180.1 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,260.4 | 6,880.3 | 3.38× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,120.4 | 6,538.4 | 3.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,296.9 | 6,880.1 | 3.39× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,178.2 | 6,539.3 | 3.39× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,800.0 | 530.6 | 3.39× faster |
| integer operator.less | 3 elements, int64 | 267.0 | 78.7 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,484.4 | 6,921.9 | 3.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,042.0 | 2,959.0 | 3.39× faster |
| round | 1,024 elements | 751.5 | 221.2 | 3.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,359.4 | 6,875.0 | 3.40× faster |
| integer operator.equal | 3 elements, int64 | 266.9 | 78.5 | 3.40× faster |
| integer operator.not equal | 3 elements, int64 | 266.9 | 78.5 | 3.40× faster |
| integer operator.greater equal | 3 elements, int64 | 268.4 | 78.9 | 3.40× faster |
| greater equal | 1,024 elements | 649.3 | 190.5 | 3.41× faster |
| integer operator.greater | 3 elements, int64 | 268.6 | 78.8 | 3.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 466.1 | 136.7 | 3.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 466.8 | 136.8 | 3.41× faster |
| less | 1,024 elements | 649.3 | 190.2 | 3.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.9 | 708.0 | 3.41× faster |
| greater | 1,024 elements | 650.2 | 190.5 | 3.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,103.9 | 2,959.0 | 3.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,014.0 | 19,916.7 | 3.41× faster |
| equal | 1,024 elements | 650.8 | 190.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,166.7 | 19,944.3 | 3.42× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 78.4 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,125.0 | 19,930.7 | 3.42× faster |
| less equal | 1,024 elements | 651.1 | 190.4 | 3.42× faster |
| not equal | 1,024 elements | 651.0 | 190.4 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 692.5 | 202.5 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,138.7 | 19,916.6 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,152.6 | 19,916.6 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,333.3 | 19,958.4 | 3.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,184.5 | 1,222.2 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,152.6 | 19,903.1 | 3.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,130.9 | 1,206.3 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,333.3 | 19,944.4 | 3.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,291.7 | 1,252.0 | 3.43× faster |
| rollaxis | 1 × 3 | 394.4 | 115.0 | 3.43× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,569.5 | 1,623.0 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,577.4 | 1,625.0 | 3.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,250.0 | 1,238.1 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.1 | 667.1 | 3.43× faster |
| eye | 2 × 2 | 671.0 | 195.2 | 3.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,784.7 | 2,845.9 | 3.44× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,589.3 | 1,625.0 | 3.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,095.3 | 318.3 | 3.44× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,571.4 | 1,619.0 | 3.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,166.7 | 1,210.3 | 3.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,096.5 | 1,480.3 | 3.44× faster |
| intp | scalar 3 | 189.8 | 55.1 | 3.44× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 1,291.7 | 3.45× faster |
| rollaxis | 16 × 64 | 395.6 | 114.8 | 3.45× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,006.2 | 3,483.3 | 3.45× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,581.3 | 1,619.0 | 3.45× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,556.0 | 741.0 | 3.45× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,135.2 | 1,488.3 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,875.0 | 833.1 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 833.1 | 3.45× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,100.5 | 608.6 | 3.45× faster |
| Contour: column slice add | 40 × 2, float64 | 562.3 | 162.9 | 3.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,214.3 | 1,220.2 | 3.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,783.5 | 1,963.7 | 3.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,775.8 | 1,960.2 | 3.46× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,583.3 | 1,615.1 | 3.46× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,764.0 | 6,291.7 | 3.46× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,607.1 | 1,619.0 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,845.2 | 2,842.4 | 3.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 279,150.0 | 80,583.4 | 3.46× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,100.7 | 606.2 | 3.47× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 664.6 | 191.7 | 3.47× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 279,491.6 | 80,600.0 | 3.47× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,629.0 | 1,623.1 | 3.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 708.5 | 3.47× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,712.5 | 3,375.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 708.0 | 3.47× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,720.8 | 3,375.0 | 3.47× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,697.0 | 488.6 | 3.47× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,283.4 | 82,708.2 | 3.47× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,177.6 | 1,489.0 | 3.48× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 191.7 | 3.48× faster |
| clip | 1,024 elements | 1,846.9 | 530.9 | 3.48× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 2,037.5 | 3.48× faster |
| intp | scalar 1,024 | 190.9 | 54.8 | 3.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.4 | 275.0 | 3.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,672.8 | 1,914.1 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,454.3 | 2,424.5 | 3.49× faster |
| around | 1,024 elements | 784.2 | 224.8 | 3.49× faster |
| int64 | scalar 1,024 | 191.3 | 54.8 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,134.0 | 611.2 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,518.0 | 2,435.2 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,062.4 | 875.0 | 3.50× faster |
| Output reuse: all | 512 × 3, float64 | 4,336.1 | 1,238.8 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.4 | 832.8 | 3.50× faster |
| int64 | scalar 3 | 191.1 | 54.5 | 3.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,033.4 | 2,859.4 | 3.51× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,792.5 | 794.2 | 3.52× faster |
| full like | 1,024 elements | 757.5 | 215.4 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,665.5 | 473.3 | 3.52× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,795.0 | 792.5 | 3.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.9 | 190.8 | 3.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 933.4 | 264.5 | 3.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,239.5 | 6,583.3 | 3.53× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 275.0 | 3.53× faster |
| logical xor | 1,024 elements | 945.7 | 267.8 | 3.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.1 | 542.0 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,175,883.4 | 614,816.8 | 3.54× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 568,037.0 | 160,492.5 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,302.1 | 6,583.4 | 3.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,338.5 | 6,588.5 | 3.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,432.4 | 6,614.6 | 3.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.5 | 189.8 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,176,691.6 | 614,100.0 | 3.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,224.2 | 2,601.2 | 3.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,354.0 | 2,917.1 | 3.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 674.8 | 190.1 | 3.55× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,825.0 | 795.8 | 3.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.1 | 2,957.9 | 3.55× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,884.0 | 530.5 | 3.55× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,337.3 | 1,783.8 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 676.8 | 190.4 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,665.9 | 749.9 | 3.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,470.5 | 975.6 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,224.0 | 6,520.9 | 3.56× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,916.6 | 2,784.1 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,472.4 | 974.4 | 3.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 676.4 | 189.8 | 3.56× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 668,057.0 | 187,382.3 | 3.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,291.9 | 3,167.2 | 3.57× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,888.3 | 529.6 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,196.4 | 2,579.3 | 3.57× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,594.3 | 727.3 | 3.57× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,946.9 | 2,787.8 | 3.57× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,947.0 | 2,787.8 | 3.57× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,924.3 | 2,780.3 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,390.6 | 6,552.1 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,406.8 | 2,634.9 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.1 | 875.0 | 3.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,324.7 | 650.9 | 3.57× faster |
| Contour: assign row | 40 × 2, float64 | 165.2 | 46.2 | 3.57× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,120.6 | 1,433.5 | 3.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 677.4 | 189.6 | 3.57× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,890.9 | 529.2 | 3.57× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,372.7 | 1,782.1 | 3.58× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,969.7 | 2,787.9 | 3.58× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,132.3 | 1,434.9 | 3.58× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,903.8 | 532.2 | 3.58× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 824.0 | 230.2 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,322.9 | 6,515.6 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,286.5 | 6,505.1 | 3.58× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,981.1 | 2,787.8 | 3.58× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,591.4 | 723.7 | 3.58× faster |
| isclose | 1,024 elements | 9,750.2 | 2,720.0 | 3.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,329.4 | 2,601.2 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,301.6 | 2,593.2 | 3.59× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,962.2 | 2,776.5 | 3.59× faster |
| Array method: min | 3 elements | 369.1 | 102.9 | 3.59× faster |
| repeat | 1,024 elements | 1,257.5 | 350.4 | 3.59× faster |
| flatnonzero | 3 elements | 586.1 | 163.3 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,386.9 | 2,615.1 | 3.59× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 980,558.4 | 272,950.0 | 3.59× faster |
| ones | 1,024 elements | 685.8 | 190.8 | 3.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,027.7 | 18,916.6 | 3.60× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 868.5 | 241.5 | 3.60× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,988.6 | 2,776.5 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,273.8 | 2,575.4 | 3.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.1 | 3,250.1 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,291.6 | 18,944.7 | 3.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 977.1 | 270.9 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,236.4 | 18,916.6 | 3.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,138.7 | 18,889.0 | 3.61× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,890.5 | 524.1 | 3.61× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,910.7 | 529.6 | 3.61× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,272.3 | 906.5 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.1 | 749.9 | 3.61× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,736.0 | 11,833.4 | 3.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,653.8 | 1,010.3 | 3.62× faster |
| Arguments: take clip | 8 × 3, float64 | 697.9 | 192.9 | 3.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,657.0 | 1,010.3 | 3.62× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 842.1 | 232.5 | 3.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,548.7 | 979.5 | 3.62× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,259.4 | 2,830.7 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,299.6 | 2,565.5 | 3.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,180.3 | 18,805.7 | 3.63× faster |
| Output reuse: positive | 512 × 3, float64 | 732.6 | 202.0 | 3.63× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,544.2 | 976.9 | 3.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,111.0 | 18,764.0 | 3.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,291.7 | 18,805.3 | 3.63× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 860.6 | 236.5 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,250.0 | 18,750.0 | 3.64× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,871.6 | 1,062.5 | 3.64× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,076.5 | 4,958.3 | 3.65× faster |
| Array method: max | 3 elements | 368.1 | 100.9 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,578.8 | 980.8 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,466.0 | 949.4 | 3.65× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,694.6 | 4,296.0 | 3.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 3,125.1 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,469.2 | 949.4 | 3.65× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,222.2 | 4,986.2 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,573.7 | 977.6 | 3.66× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 874.4 | 239.2 | 3.66× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,257.0 | 4,993.0 | 3.66× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,243.0 | 4,979.2 | 3.66× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 458.2 | 125.0 | 3.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,630.0 | 9,982.9 | 3.67× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,222.3 | 4,965.2 | 3.67× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 458.9 | 125.0 | 3.67× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.1 | 125.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 524.0 | 142.6 | 3.67× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,298.7 | 4,979.2 | 3.68× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,685.4 | 9,980.8 | 3.68× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,003.4 | 272.7 | 3.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 880.2 | 239.1 | 3.68× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,257.0 | 4,958.4 | 3.68× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,284.7 | 4,958.3 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| in-place mod | 1,024 elements | 2,000.0 | 542.0 | 3.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,310.7 | 2,792.2 | 3.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,542.1 | 3,124.8 | 3.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,509.4 | 2,844.7 | 3.69× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,871.1 | 776.5 | 3.70× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,750.0 | 5,875.0 | 3.70× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,766.7 | 745.8 | 3.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,535.3 | 952.6 | 3.71× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,163.8 | 1,389.6 | 3.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,647.4 | 981.4 | 3.72× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,168.1 | 1,390.4 | 3.72× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 237.5 | 3.72× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,535.3 | 950.0 | 3.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 749.9 | 3.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,656.4 | 981.4 | 3.73× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,975.7 | 1,335.1 | 3.73× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,979.2 | 1,335.1 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,562.8 | 953.8 | 3.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,201.8 | 1,392.5 | 3.74× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,977.4 | 1,331.6 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.5 | 142.1 | 3.74× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,201.0 | 1,389.6 | 3.74× faster |
| Array method: sum | 3 elements | 373.6 | 99.8 | 3.74× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,637.5 | 704.1 | 3.75× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,987.9 | 1,331.6 | 3.75× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,975.7 | 1,328.1 | 3.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,565.4 | 951.3 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.9 | 133.3 | 3.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,291.6 | 3,540.9 | 3.75× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,987.8 | 1,328.1 | 3.76× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,001.7 | 1,331.6 | 3.76× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 970.8 | 258.4 | 3.76× faster |
| Arguments: identity dtype | 8 × 8, int64 | 966.5 | 257.2 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.1 | 1,208.0 | 3.76× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,989.6 | 1,326.4 | 3.76× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,600.2 | 690.1 | 3.77× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,333.3 | 4,854.2 | 3.78× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,361.1 | 4,861.2 | 3.78× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,381.8 | 4,861.2 | 3.78× faster |
| mean: empty rows | 10,000 elements | 6,096.7 | 1,610.8 | 3.78× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,890.7 | 4,462.4 | 3.79× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,347.2 | 4,847.1 | 3.79× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 880.2 | 232.5 | 3.79× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,062.5 | 1,072.9 | 3.79× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,381.8 | 4,854.2 | 3.79× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,340.3 | 4,840.4 | 3.79× faster |
| logical not | 1,024 elements | 619.8 | 163.6 | 3.79× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 571.6 | 150.8 | 3.79× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,606.7 | 687.9 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,319.3 | 4,833.3 | 3.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,943.8 | 1,304.2 | 3.79× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,954.3 | 4,470.9 | 3.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,702.7 | 1,767.3 | 3.79× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,368.2 | 4,840.2 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.9 | 417.0 | 3.80× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 983.3 | 258.4 | 3.81× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 850.6 | 223.3 | 3.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.5 | 3,500.1 | 3.81× faster |
| Output reuse: fmin | 8 × 3, float64 | 350.0 | 91.9 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 541.8 | 142.1 | 3.81× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,764.6 | 987.5 | 3.81× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 894.4 | 234.4 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.3 | 141.5 | 3.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.2 | 187.2 | 3.82× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,760.4 | 983.4 | 3.82× faster |
| logical and | 1,024 elements | 1,029.1 | 268.8 | 3.83× faster |
| identity | 32 × 32 | 1,224.4 | 319.8 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,624.9 | 1,207.9 | 3.83× faster |
| logical or | 1,024 elements | 1,029.7 | 268.9 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 749.9 | 3.83× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,181.0 | 1,609.4 | 3.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,292.3 | 5,017.9 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.9 | 140.8 | 3.85× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,714.5 | 4,338.9 | 3.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.6 | 140.5 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,350.0 | 5,019.6 | 3.85× faster |
| Output reuse: fmax | 8 × 3, float64 | 349.8 | 90.7 | 3.86× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 856.5 | 222.1 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.5 | 134.2 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 542.6 | 140.6 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.4 | 131.3 | 3.86× faster |
| Output reuse: take | 8 × 3, float64 | 947.9 | 245.1 | 3.87× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 925.2 | 239.2 | 3.87× faster |
| allclose | 1,024 elements | 10,782.1 | 2,786.7 | 3.87× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 925.6 | 239.0 | 3.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,729.4 | 3,541.0 | 3.88× faster |
| Arguments: interp period | 512 elements | 9,354.2 | 2,408.3 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 427.4 | 110.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,700.3 | 951.6 | 3.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,457.8 | 3,458.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 518.4 | 133.2 | 3.89× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,323.8 | 340.0 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 673.7 | 173.0 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 778.4 | 199.8 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,624.9 | 417.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.2 | 138.9 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,801.6 | 718.8 | 3.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 429.0 | 110.0 | 3.90× faster |
| Contour: add row in-place | 31 × 3, float64 | 632.3 | 162.1 | 3.90× faster |
| Arguments: argsort axis | 512 × 3, float64 | 37,862.5 | 9,704.1 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.5 | 133.4 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.7 | 132.4 | 3.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 427.7 | 109.4 | 3.91× faster |
| interp | 3 elements | 499.9 | 127.7 | 3.91× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,923.6 | 746.5 | 3.92× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 428.4 | 109.4 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,720.4 | 694.5 | 3.92× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 2,997.8 | 765.0 | 3.92× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,326.3 | 2,889.0 | 3.92× faster |
| vecdot | 3 elements | 477.5 | 121.7 | 3.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 353.2 | 90.0 | 3.92× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,064.8 | 271.3 | 3.93× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,930.6 | 746.5 | 3.93× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,862.5 | 729.1 | 3.93× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 652.5 | 166.0 | 3.93× faster |
| interp.unordered | 3 elements | 503.1 | 128.0 | 3.93× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 818.7 | 208.3 | 3.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 352.9 | 89.7 | 3.93× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,472.9 | 374.3 | 3.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 426.8 | 108.4 | 3.94× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,941.0 | 746.5 | 3.94× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,072.7 | 272.3 | 3.94× faster |
| array equal | 3 elements | 795.0 | 201.8 | 3.94× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,927.1 | 742.2 | 3.94× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,941.8 | 745.7 | 3.95× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,928.8 | 742.2 | 3.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.1 | 791.9 | 3.95× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 907.9 | 230.0 | 3.95× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,936.6 | 743.9 | 3.95× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,924.8 | 2,007.5 | 3.95× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 427.1 | 108.1 | 3.95× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 906.5 | 229.4 | 3.95× faster |
| Output reuse: divide | 8 × 3, float64 | 339.1 | 85.7 | 3.96× faster |
| Contour: add row in-place | 32 × 3, float64 | 637.1 | 161.0 | 3.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,232.1 | 2,333.3 | 3.96× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,940.1 | 743.1 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 518.7 | 131.1 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.1 | 131.3 | 3.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 925.2 | 233.4 | 3.96× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,008.4 | 254.2 | 3.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,373.1 | 2,361.1 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.4 | 792.1 | 3.97× faster |
| Arguments: full dtype | 8 × 3, int64 | 601.2 | 151.2 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,436.5 | 2,373.0 | 3.98× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,460.3 | 869.9 | 3.98× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,323.3 | 583.1 | 3.98× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,460.9 | 868.6 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,321.4 | 2,339.3 | 3.98× faster |
| Output reuse: copysign | 8 × 3, float64 | 343.0 | 86.0 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 417.4 | 104.6 | 3.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,186.5 | 2,299.6 | 3.99× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,339.3 | 2,337.3 | 4.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 125.0 | 4.00× faster |
| in-place subtract | 3 elements | 499.9 | 125.0 | 4.00× faster |
| in-place floor divide | 3 elements | 499.9 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 499.9 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 499.9 | 125.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place add | 3 elements | 500.1 | 125.0 | 4.00× faster |
| ptp | 1,024 elements | 1,527.7 | 381.7 | 4.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,246.0 | 2,309.5 | 4.00× faster |
| 2D vector cross product | pre-existing rows | 293.4 | 73.2 | 4.01× faster |
| in-place left shift | 3 elements | 500.0 | 124.8 | 4.01× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,086.2 | 769.4 | 4.01× faster |
| Output reuse: logical not | 512 × 3, float64 | 733.9 | 182.9 | 4.01× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,949,091.6 | 485,500.0 | 4.01× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 968,550.0 | 240,733.4 | 4.02× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,433.2 | 355.9 | 4.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,303.6 | 2,305.6 | 4.04× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 190,966.8 | 47,316.8 | 4.04× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,606.3 | 5,601.0 | 4.04× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,325.0 | 47,358.4 | 4.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,455.8 | 855.1 | 4.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,455.8 | 854.5 | 4.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 344.7 | 85.0 | 4.06× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,811.0 | 6,117.2 | 4.06× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,566.6 | 338,325.0 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,623.0 | 1,137.7 | 4.06× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,552.1 | 382.0 | 4.06× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,531.2 | 376.7 | 4.06× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,491.6 | 47,341.6 | 4.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 344.8 | 84.8 | 4.07× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,433.4 | 47,308.4 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,115.4 | 15,515.2 | 4.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 971.4 | 238.6 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 695.1 | 170.7 | 4.07× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,046.0 | 256.9 | 4.07× faster |
| array equal | 1,024 elements | 1,259.5 | 309.0 | 4.08× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,543.4 | 378.5 | 4.08× faster |
| stack | 1,024 elements | 1,518.4 | 372.3 | 4.08× faster |
| Output reuse: add | 8 × 3, float64 | 346.8 | 85.0 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 696.6 | 170.7 | 4.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,208.9 | 2,499.9 | 4.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,971.0 | 972.4 | 4.08× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,857.4 | 6,817.5 | 4.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 974.3 | 238.3 | 4.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,267.3 | 554.4 | 4.09× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,059.4 | 259.0 | 4.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,266.6 | 554.0 | 4.09× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,660.5 | 1,136.2 | 4.10× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,087.3 | 265.0 | 4.10× faster |
| diff | 3 elements | 1,154.0 | 280.8 | 4.11× faster |
| column stack | 3 elements | 1,068.1 | 259.8 | 4.11× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,089.4 | 264.0 | 4.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,282.6 | 552.9 | 4.13× faster |
| Arguments: full like dtype | 8 × 3, int64 | 737.2 | 178.3 | 4.13× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,600.0 | 110,916.8 | 4.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,529.5 | 369.8 | 4.14× faster |
| Contour: add row in-place | 36 × 2, float64 | 630.4 | 152.1 | 4.15× faster |
| Arguments: searchsorted right | 8 elements | 615.7 | 148.3 | 4.15× faster |
| argsort | 3 elements, non-monotonic | 707.6 | 170.4 | 4.15× faster |
| Contour: add row in-place | 47 × 2, float64 | 676.3 | 162.7 | 4.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,592.1 | 1,582.9 | 4.16× faster |
| Contour: add row in-place | 40 × 2, float64 | 646.9 | 155.2 | 4.17× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,609.4 | 6,619.9 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.1 | 180.8 | 4.18× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,635.4 | 6,593.8 | 4.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,593.7 | 6,583.4 | 4.19× faster |
| cumsum | 1,024 elements | 4,470.3 | 1,065.2 | 4.20× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,619.8 | 6,578.1 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,206.4 | 525.1 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,206.5 | 525.1 | 4.20× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,498.3 | 1,784.2 | 4.20× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 394.1 | 93.8 | 4.20× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 172,241.8 | 40,925.0 | 4.21× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,599.2 | 1,092.5 | 4.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,218.8 | 9,312.5 | 4.21× faster |
| Contour: add row in-place | 48 × 2, float64 | 680.0 | 161.5 | 4.21× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,014.6 | 10,685.4 | 4.21× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,302.0 | 9,328.1 | 4.21× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,600.1 | 1,090.5 | 4.22× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,187.5 | 9,281.3 | 4.22× faster |
| Output reuse: not equal | 512 × 3, float64 | 897.4 | 212.3 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 663.3 | 156.9 | 4.23× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,133.2 | 40,883.2 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,354.0 | 319.6 | 4.24× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 397.3 | 93.8 | 4.24× faster |
| argwhere | 1,024 elements | 3,664.9 | 864.5 | 4.24× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,014.6 | 239.3 | 4.24× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,359.4 | 9,281.3 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 665.7 | 156.7 | 4.25× faster |
| full | 3 elements | 493.4 | 116.1 | 4.25× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,479.4 | 583.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.7 | 107.0 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 780.0 | 183.1 | 4.26× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 316,535.5 | 74,309.3 | 4.26× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,305.6 | 2,652.8 | 4.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,733.6 | 406.6 | 4.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,281.7 | 300.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 431.9 | 101.1 | 4.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,802.1 | 40,166.7 | 4.28× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 433,433.2 | 101,291.6 | 4.28× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,166.3 | 2,374.9 | 4.28× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,347.0 | 313.8 | 4.29× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,694.6 | 860.2 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,336.4 | 311.0 | 4.30× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,470.4 | 1,504.4 | 4.30× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 609.0 | 141.6 | 4.30× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,591.4 | 602.3 | 4.30× faster |
| array equiv | 1,024 elements | 1,393.6 | 323.5 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 469.7 | 109.0 | 4.31× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 618.7 | 143.6 | 4.31× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 611.7 | 141.6 | 4.32× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,205.1 | 509.7 | 4.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,091.7 | 483.3 | 4.33× faster |
| interp.unordered | 1,024 elements | 51,914.8 | 11,986.0 | 4.33× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,639.6 | 608.4 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.6 | 105.4 | 4.34× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,018.3 | 1,847.3 | 4.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 1,287.5 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 619.3 | 142.6 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,102.0 | 483.4 | 4.35× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,597.9 | 597.2 | 4.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,855.4 | 1,575.6 | 4.35× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 282,566.6 | 64,941.6 | 4.35× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 739.4 | 169.8 | 4.35× faster |
| identity | 2 × 2 | 911.2 | 209.1 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 497.9 | 4.36× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 740.9 | 169.8 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 622.6 | 142.6 | 4.37× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 458.0 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.1 | 101.8 | 4.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,808.4 | 412.5 | 4.38× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 847,741.6 | 193,308.4 | 4.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 274,816.8 | 62,608.4 | 4.39× faster |
| array equiv | 3 elements | 929.3 | 211.7 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.4 | 98.4 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 614.6 | 139.8 | 4.40× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 848,608.2 | 192,908.4 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 783.9 | 178.1 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as right operand | 467.0 | 106.1 | 4.40× faster |
| indices | 32 × 32 | 2,072.8 | 470.8 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.9 | 106.9 | 4.40× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,257.6 | 1,420.5 | 4.41× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,084,500.0 | 246,158.4 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,468.1 | 787.0 | 4.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 275,891.8 | 62,583.4 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 607.6 | 137.7 | 4.41× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,086,533.4 | 246,183.2 | 4.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.7 | 100.7 | 4.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,465.3 | 784.8 | 4.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 499.9 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 616.9 | 139.6 | 4.42× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,850.8 | 871.2 | 4.42× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 892,233.4 | 201,658.2 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.2 | 106.0 | 4.43× faster |
| Contour: multiply row | 31 × 3, float64 | 693.3 | 156.7 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 446.0 | 100.7 | 4.43× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,858.7 | 870.6 | 4.43× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,166.7 | 4,550.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 489.5 | 4.43× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 551,200.6 | 124,225.5 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 621.1 | 139.8 | 4.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,184,050.0 | 491,516.6 | 4.44× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,043.9 | 63,465.0 | 4.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,185,000.0 | 491,625.0 | 4.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,583.1 | 7,540.2 | 4.45× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,724,508.2 | 387,108.2 | 4.45× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,721,341.6 | 386,275.0 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,446.5 | 773.1 | 4.46× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,042.2 | 458.0 | 4.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,585.4 | 355.4 | 4.46× faster |
| 2D vector subtraction | existing row, tuple as right operand | 441.8 | 99.0 | 4.46× faster |
| 3D vector addition | existing row, tuple as right operand | 466.2 | 104.5 | 4.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,119.1 | 474.1 | 4.47× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,913.6 | 63,272.8 | 4.47× faster |
| Contour: multiply row | 32 × 3, float64 | 700.2 | 156.5 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 467.0 | 104.2 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 653.2 | 145.5 | 4.49× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,146.2 | 1,146.2 | 4.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,806.0 | 8,194.0 | 4.49× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 749.9 | 166.9 | 4.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,784.8 | 8,184.6 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 417.0 | 4.50× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 53,791.6 | 11,958.3 | 4.50× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,061.9 | 458.0 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.1 | 479.8 | 4.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 442.6 | 98.2 | 4.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,668.7 | 62,880.3 | 4.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,159.8 | 478.7 | 4.51× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,589.4 | 6,553.7 | 4.51× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,544.2 | 6,540.8 | 4.52× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,142.5 | 1,138.2 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 666.3 | 147.5 | 4.52× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 750.2 | 166.0 | 4.52× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,359.6 | 63,140.2 | 4.52× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 479.4 | 4.52× faster |
| 2D vector addition | existing row, tuple as right operand | 444.0 | 98.2 | 4.52× faster |
| Output reuse: greater equal | 512 × 3, float64 | 898.4 | 198.4 | 4.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 667.0 | 147.3 | 4.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,567.1 | 786.9 | 4.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,095.1 | 241.5 | 4.54× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,082.9 | 458.0 | 4.55× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 362.5 | 4.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,396,066.8 | 306,666.6 | 4.55× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,581.1 | 566.5 | 4.56× faster |
| Output reuse: less | 512 × 3, float64 | 896.3 | 196.7 | 4.56× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 391,781.2 | 85,965.1 | 4.56× faster |
| Output reuse: greater | 512 × 3, float64 | 898.0 | 197.0 | 4.56× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,399,625.0 | 306,941.6 | 4.56× faster |
| Output reuse: equal | 512 × 3, float64 | 898.0 | 196.7 | 4.57× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,142.5 | 1,125.0 | 4.57× faster |
| Output reuse: less equal | 512 × 3, float64 | 897.4 | 196.3 | 4.57× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,000.0 | 12,027.7 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 613.4 | 134.1 | 4.57× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,005.2 | 1,750.0 | 4.57× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,041.7 | 12,027.6 | 4.58× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,585.5 | 564.3 | 4.58× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 54,986.0 | 12,000.0 | 4.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 499.9 | 4.58× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 54,972.3 | 11,986.3 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,111.0 | 12,014.0 | 4.59× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,027.7 | 11,986.3 | 4.59× faster |
| ones like | 1,024 elements | 882.1 | 191.9 | 4.60× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,135.2 | 1,117.0 | 4.60× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 54,986.0 | 11,958.3 | 4.60× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,080.7 | 2,843.7 | 4.60× faster |
| full like | 3 elements | 599.2 | 130.2 | 4.60× faster |
| Arguments: ones dtype | 8 × 3, int64 | 606.1 | 131.5 | 4.61× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 770.6 | 166.9 | 4.62× faster |
| Output reuse: greater | 8 × 3, float64 | 356.6 | 77.1 | 4.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.1 | 332.9 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,327.5 | 4,172.9 | 4.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 356.1 | 76.9 | 4.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,341.7 | 4,172.9 | 4.64× faster |
| Output reuse: greater equal | 8 × 3, float64 | 357.3 | 77.1 | 4.64× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.6 | 166.0 | 4.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 417.0 | 4.65× faster |
| Output reuse: equal | 8 × 3, float64 | 356.9 | 76.8 | 4.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 356.8 | 76.7 | 4.65× faster |
| Output reuse: less | 8 × 3, float64 | 357.1 | 76.7 | 4.66× faster |
| vstack | 3 elements | 1,144.4 | 245.5 | 4.66× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,187.5 | 254.2 | 4.67× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 546.8 | 117.0 | 4.67× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,807.9 | 386.7 | 4.68× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,457.6 | 311.4 | 4.68× faster |
| around | 3 elements | 597.8 | 127.5 | 4.69× faster |
| Contour: multiply row | 36 × 2, float64 | 688.3 | 146.7 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 717.3 | 152.5 | 4.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,797.9 | 3,356.3 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 718.3 | 152.5 | 4.71× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,621.0 | 767.9 | 4.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,838.5 | 3,357.1 | 4.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 459.0 | 4.72× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,812.1 | 383.8 | 4.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 414.2 | 87.7 | 4.72× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,135.8 | 3,831.7 | 4.73× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,006.2 | 212.5 | 4.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.1 | 959.0 | 4.74× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 790.9 | 166.9 | 4.74× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 790.9 | 166.9 | 4.74× faster |
| Output reuse: left shift | 8 × 3, int64 | 411.8 | 86.9 | 4.74× faster |
| vector norm: ord=1, axis=0 | 8 elements | 929.1 | 195.9 | 4.74× faster |
| Contour: multiply row | 40 × 2, float64 | 707.9 | 149.2 | 4.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 555.9 | 117.1 | 4.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 555.0 | 116.9 | 4.75× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 791.2 | 166.5 | 4.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.8 | 589.0 | 4.75× faster |
| Contour: multiply row | 47 × 2, float64 | 734.4 | 154.4 | 4.76× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,095.8 | 1,070.8 | 4.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 412.0 | 86.6 | 4.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 412.3 | 86.6 | 4.76× faster |
| repeat | 3 elements | 571.1 | 119.9 | 4.76× faster |
| Output reuse: round | 8 × 3, float64 | 552.0 | 115.8 | 4.77× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,478.5 | 3,457.3 | 4.77× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 791.4 | 166.0 | 4.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.2 | 587.1 | 4.77× faster |
| Output reuse: right shift | 8 × 3, int64 | 411.4 | 86.1 | 4.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 958.1 | 4.78× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,812.1 | 378.8 | 4.78× faster |
| in-place multiply | 3 elements | 499.9 | 104.4 | 4.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.5 | 1,104.4 | 4.79× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,277.8 | 684.0 | 4.79× faster |
| ptp | 3 elements | 1,337.9 | 279.2 | 4.79× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,803.3 | 376.2 | 4.79× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 53,875.0 | 11,236.0 | 4.79× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 417.0 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.1 | 667.1 | 4.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 415.8 | 4.81× faster |
| Contour: multiply row | 48 × 2, float64 | 742.3 | 154.2 | 4.81× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,053.8 | 218.9 | 4.81× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 53,791.6 | 11,166.6 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 395.5 | 4.84× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,514.9 | 8,144.6 | 4.85× faster |
| Arguments: fromiter count | 512 Python integers | 6,087.5 | 1,254.2 | 4.85× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,073.0 | 220.9 | 4.86× faster |
| moveaxis | 1 × 3 | 1,562.8 | 321.6 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,783.3 | 366.7 | 4.86× faster |
| moveaxis | 16 × 64 | 1,564.1 | 321.6 | 4.86× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 47,222.0 | 9,694.4 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.1 | 667.1 | 4.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,467.9 | 2,548.8 | 4.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,997.9 | 408.3 | 4.89× faster |
| Array protocol: iter | 1,024 int64 elements | 19,460.4 | 3,975.1 | 4.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,978.7 | 404.0 | 4.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 692.4 | 141.3 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.1 | 458.0 | 4.91× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,315.4 | 674.4 | 4.92× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,302.5 | 671.7 | 4.92× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,514.2 | 307.9 | 4.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,422.0 | 288.9 | 4.92× faster |
| zeros like | 1,024 elements | 795.1 | 161.5 | 4.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,224.6 | 3,903.5 | 4.92× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 93,722.0 | 19,013.6 | 4.93× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 93,694.4 | 19,000.0 | 4.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,056.2 | 416.7 | 4.94× faster |
| meshgrid | two 32-element vectors | 6,417.8 | 1,299.4 | 4.94× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,776.6 | 1,776.6 | 4.94× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,944.7 | 9,500.0 | 4.94× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,799.3 | 1,780.3 | 4.94× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,972.0 | 9,500.0 | 4.94× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,166.7 | 9,736.0 | 4.95× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,264.0 | 9,750.0 | 4.95× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,055.3 | 9,500.0 | 4.95× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,180.3 | 9,722.0 | 4.96× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,194.7 | 9,722.3 | 4.96× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 93,708.4 | 18,902.7 | 4.96× faster |
| Array method: any | 3 elements | 744.7 | 150.2 | 4.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,083.4 | 9,486.4 | 4.96× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 93,611.0 | 18,847.3 | 4.97× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,986.0 | 9,458.4 | 4.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,678.5 | 740.4 | 4.97× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,517.9 | 305.4 | 4.97× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 46,944.6 | 9,444.3 | 4.97× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,308.9 | 263.3 | 4.97× faster |
| fromiter | 1,024 elements | 11,773.1 | 2,366.9 | 4.97× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 93,625.0 | 18,819.6 | 4.97× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,000.0 | 9,444.6 | 4.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,689.7 | 741.1 | 4.98× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 93,638.7 | 18,805.7 | 4.98× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,530.0 | 307.1 | 4.98× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,166.6 | 9,666.7 | 4.98× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,166.7 | 9,666.7 | 4.98× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,069.7 | 9,444.3 | 4.98× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,519.2 | 304.6 | 4.99× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 93,750.0 | 18,791.6 | 4.99× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,166.7 | 9,652.7 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 459.1 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 458.9 | 4.99× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,085.4 | 5,820.8 | 5.00× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 93,583.3 | 18,722.4 | 5.00× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 767,097.0 | 153,236.0 | 5.01× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,270.8 | 652.8 | 5.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,087.5 | 6,397.9 | 5.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,380,008.4 | 275,050.0 | 5.02× faster |
| Contour: bound column add | 40 × 2, float64 | 333.5 | 66.5 | 5.02× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 775,944.7 | 154,444.3 | 5.02× faster |
| round | 3 elements | 577.6 | 115.0 | 5.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,381,591.6 | 274,483.4 | 5.03× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 767,250.0 | 152,430.7 | 5.03× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 772,638.9 | 153,403.0 | 5.04× faster |
| zeros like: dtype=float | 512 elements | 818.7 | 162.5 | 5.04× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 770,916.7 | 152,944.3 | 5.04× faster |
| tile | 1,024 elements | 1,877.0 | 372.0 | 5.05× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 773,666.7 | 153,277.7 | 5.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,041.4 | 2,583.0 | 5.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,041.5 | 2,583.0 | 5.05× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,458.3 | 288.7 | 5.05× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 776,347.3 | 153,625.0 | 5.05× faster |
| Output reuse: sum | 512 × 3, float64 | 4,052.7 | 800.9 | 5.06× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 379,944.6 | 75,069.3 | 5.06× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,725.0 | 41,033.4 | 5.06× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,519.2 | 300.0 | 5.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,381.7 | 5,407.1 | 5.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,983.3 | 391.6 | 5.06× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,416.8 | 40,958.4 | 5.06× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,779,300.0 | 548,541.6 | 5.07× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,518.3 | 299.6 | 5.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,778,841.6 | 548,208.2 | 5.07× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,766.8 | 40,975.0 | 5.07× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,246.2 | 1,231.1 | 5.07× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 379,722.3 | 74,805.3 | 5.08× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 772,791.6 | 152,222.3 | 5.08× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,632.7 | 321.2 | 5.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,516.9 | 1,280.8 | 5.09× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,248.3 | 1,816.9 | 5.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,822.9 | 553.7 | 5.10× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,291.7 | 74,583.3 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,824.7 | 553.7 | 5.10× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 379,486.3 | 74,361.0 | 5.10× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,591.5 | 703.2 | 5.11× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 379,500.1 | 74,291.6 | 5.11× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,774.9 | 2,891.7 | 5.11× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 190,264.0 | 37,236.0 | 5.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,452.0 | 479.8 | 5.11× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,236.0 | 37,222.3 | 5.11× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 190,375.1 | 37,236.0 | 5.11× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 190,347.3 | 37,222.4 | 5.11× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 379,403.0 | 74,180.7 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,658.0 | 715.0 | 5.12× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 379,458.3 | 74,083.4 | 5.12× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,722.5 | 336.3 | 5.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,839.8 | 554.4 | 5.12× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,524.2 | 297.5 | 5.12× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,283.4 | 40,633.4 | 5.13× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 190,403.0 | 37,139.0 | 5.13× faster |
| zeros like: dtype=int | 512 elements | 822.9 | 160.4 | 5.13× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 190,250.0 | 37,083.3 | 5.13× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,236.4 | 37,069.4 | 5.13× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 190,319.3 | 37,055.7 | 5.14× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 379,638.7 | 73,916.7 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 916.5 | 5.14× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,524.6 | 296.7 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,142.8 | 1,777.8 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,136.9 | 1,775.8 | 5.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,848.0 | 941.7 | 5.15× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,811.3 | 351.2 | 5.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,131.0 | 1,769.8 | 5.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,444.3 | 473.6 | 5.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,448.2 | 474.3 | 5.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,446.8 | 473.6 | 5.17× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,285.4 | 829.0 | 5.17× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,276.9 | 827.3 | 5.17× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,811.7 | 350.4 | 5.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,150.8 | 1,769.8 | 5.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 916.9 | 5.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 2,541.1 | 5.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,374.9 | 458.0 | 5.19× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,202.6 | 2,156.3 | 5.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,458.0 | 2,582.9 | 5.21× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,805.0 | 346.2 | 5.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,360.4 | 4,479.1 | 5.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,673.1 | 8,947.3 | 5.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,685.8 | 8,945.4 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,484.3 | 858.1 | 5.23× faster |
| integer divide | 1,024 elements, int64 | 1,541.8 | 294.7 | 5.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 391.7 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,679.1 | 320.8 | 5.23× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,326.6 | 825.9 | 5.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,435.4 | 4,470.8 | 5.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,222.9 | 233.3 | 5.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,760.5 | 1,287.5 | 5.25× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,444.7 | 21,208.4 | 5.25× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,208.3 | 21,153.0 | 5.26× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,191.5 | 986.8 | 5.26× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,180.6 | 984.6 | 5.26× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,162.3 | 980.3 | 5.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,689.6 | 320.8 | 5.27× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,076.7 | 774.0 | 5.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,402.7 | 21,139.0 | 5.27× faster |
| integer true divide | 1,024 elements, int64 | 1,553.5 | 294.7 | 5.27× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,163.7 | 979.5 | 5.27× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,814.6 | 344.2 | 5.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.1 | 458.0 | 5.28× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,636.1 | 688.9 | 5.28× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,095.8 | 2,479.1 | 5.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.0 | 687.8 | 5.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,247.8 | 803.1 | 5.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,636.2 | 686.6 | 5.30× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,097.3 | 20,972.3 | 5.30× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,586.0 | 7,846.3 | 5.30× faster |
| Array method: all | 1,024 elements | 1,049.7 | 197.9 | 5.30× faster |
| inner | 3 elements | 472.8 | 89.0 | 5.32× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,138.5 | 50,217.6 | 5.32× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,973.1 | 370.6 | 5.32× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,360.6 | 1,194.2 | 5.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,640.2 | 682.9 | 5.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,441.7 | 1,020.8 | 5.33× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,223.5 | 50,116.6 | 5.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 250.1 | 5.33× faster |
| Output reuse: nanmin | 512 × 3, float64 | 6,918.9 | 1,297.4 | 5.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,900.0 | 4,479.2 | 5.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,777.5 | 1,269.4 | 5.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 266,495.1 | 49,875.9 | 5.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.4 | 417.0 | 5.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,948.0 | 4,475.0 | 5.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,487.5 | 1,025.0 | 5.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 459.0 | 5.35× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,414.0 | 37,212.2 | 5.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 458.6 | 5.36× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,856.5 | 37,266.7 | 5.36× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 113,763.9 | 21,208.3 | 5.36× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 113,833.3 | 21,208.3 | 5.37× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,174.7 | 962.7 | 5.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,454.9 | 828.4 | 5.38× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 113,750.0 | 21,125.0 | 5.38× faster |
| searchsorted | 3 elements | 581.4 | 107.9 | 5.39× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 113,819.3 | 21,125.0 | 5.39× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,147.7 | 954.7 | 5.39× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,191.5 | 962.7 | 5.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,272.9 | 791.6 | 5.40× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,159.4 | 954.7 | 5.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,649.4 | 675.0 | 5.41× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,556.5 | 287.9 | 5.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,468.6 | 641.0 | 5.41× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,468.7 | 1,010.5 | 5.41× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,282.3 | 790.6 | 5.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,083.3 | 200.0 | 5.42× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.9 | 679.8 | 5.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,025.1 | 1,295.8 | 5.42× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,685.3 | 679.2 | 5.43× faster |
| 3D vector dot product | pre-existing rows | 355.4 | 65.4 | 5.43× faster |
| dot | 3 elements | 356.6 | 65.6 | 5.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,446.3 | 450.2 | 5.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 291.0 | 5.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.9 | 291.0 | 5.44× faster |
| zeros like: dtype=bool | 8 elements | 704.2 | 129.2 | 5.45× faster |
| random.randint | 1,024 elements | 8,485.3 | 1,556.2 | 5.45× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,649.4 | 4,520.0 | 5.45× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,642.9 | 4,516.2 | 5.46× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,305.3 | 8,846.9 | 5.46× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,980.5 | 362.7 | 5.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,927.3 | 49,776.6 | 5.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,446.4 | 447.3 | 5.47× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,138.9 | 208.1 | 5.47× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,442.8 | 263.5 | 5.47× faster |
| Arguments: index range | 8 × 3, float64 | 1,235.7 | 225.5 | 5.48× faster |
| 2D vector dot product | pre-existing rows | 355.3 | 64.8 | 5.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,604.6 | 292.1 | 5.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 417.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.1 | 250.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.1 | 249.8 | 5.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,631.3 | 4,466.7 | 5.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,979.0 | 1,083.9 | 5.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,546.8 | 643.0 | 5.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,125.0 | 5.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,209.0 | 1,125.0 | 5.52× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 916.4 | 166.0 | 5.52× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,430.7 | 65,055.7 | 5.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 24,808.4 | 4,479.1 | 5.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 358,416.6 | 64,616.8 | 5.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,577.6 | 643.6 | 5.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,887.5 | 4,470.8 | 5.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 332.9 | 5.57× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,577.3 | 641.9 | 5.57× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 71,865.5 | 12,871.6 | 5.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,201.9 | 1,289.6 | 5.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 342,058.2 | 61,233.4 | 5.59× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,305.8 | 233.7 | 5.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 792.6 | 141.6 | 5.60× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,672.4 | 654.9 | 5.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,100.0 | 4,475.0 | 5.61× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,652.7 | 32,000.0 | 5.61× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,670.2 | 653.1 | 5.62× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,615.1 | 642.9 | 5.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 343,525.0 | 61,075.0 | 5.62× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,569.7 | 31,889.0 | 5.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,462.0 | 968.3 | 5.64× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 345,441.6 | 61,233.2 | 5.64× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,396.7 | 247.5 | 5.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,361.7 | 772.5 | 5.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,467.3 | 614.1 | 5.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,641.7 | 644.9 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 706.2 | 125.0 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,461.8 | 258.5 | 5.65× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,166.7 | 15,944.3 | 5.66× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 822.1 | 145.3 | 5.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,453.3 | 785.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 249.8 | 5.67× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,399.2 | 246.7 | 5.67× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 261,520.3 | 46,048.5 | 5.68× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,239.3 | 746.0 | 5.68× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,072.9 | 6,698.0 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,499.9 | 790.9 | 5.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,299.2 | 755.5 | 5.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,447.7 | 780.6 | 5.70× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,958.4 | 4,555.6 | 5.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,354.0 | 1,289.6 | 5.70× faster |
| take | 3 elements | 596.5 | 104.6 | 5.70× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,277.7 | 8,458.3 | 5.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,229.9 | 740.9 | 5.71× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 550.6 | 96.4 | 5.71× faster |
| Array method: mean | 1,024 elements | 1,418.2 | 248.0 | 5.72× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,458.3 | 62,847.0 | 5.72× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,180.7 | 15,764.0 | 5.72× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 265,736.1 | 46,446.6 | 5.72× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 263,317.7 | 45,935.1 | 5.73× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 266,397.3 | 46,445.2 | 5.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,546.8 | 617.3 | 5.75× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,603.1 | 1,149.1 | 5.75× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,046.9 | 6,619.8 | 5.75× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,944.6 | 4,514.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 249.9 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 249.9 | 5.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,204.2 | 904.2 | 5.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 261,122.8 | 45,329.8 | 5.76× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,208.3 | 4,028.0 | 5.76× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 265,570.6 | 46,076.0 | 5.76× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 271,068.4 | 46,989.6 | 5.77× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,689.5 | 46,923.3 | 5.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,564.8 | 616.7 | 5.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 261,958.3 | 45,260.5 | 5.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,213.9 | 555.0 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.0 | 791.0 | 5.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,213.1 | 554.5 | 5.79× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 253,787.3 | 43,749.8 | 5.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 263,850.2 | 45,447.5 | 5.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,255.5 | 43,789.3 | 5.81× faster |
| zeros like: dtype=float | 8 elements | 702.1 | 120.9 | 5.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,637.3 | 626.1 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 854.8 | 147.1 | 5.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.3 | 627.1 | 5.81× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,406.5 | 586.1 | 5.81× faster |
| hstack | 3 elements | 801.9 | 138.0 | 5.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,636.6 | 625.6 | 5.81× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,004.6 | 860.0 | 5.82× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,392.0 | 925.6 | 5.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,466.0 | 251.5 | 5.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 500.1 | 5.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,171.9 | 3,974.0 | 5.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,171.9 | 3,973.9 | 5.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.1 | 500.1 | 5.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.1 | 500.1 | 5.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 858.4 | 147.1 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.9 | 250.1 | 5.83× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,274.4 | 732.6 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.1 | 250.1 | 5.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.9 | 249.9 | 5.84× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 129.2 | 5.84× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.7 | 249.8 | 5.84× faster |
| Output reuse: mean | 512 × 3, float64 | 5,064.7 | 867.3 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.9 | 249.8 | 5.84× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,634.4 | 622.3 | 5.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,577.1 | 5,062.5 | 5.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 839.2 | 143.6 | 5.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.4 | 258.3 | 5.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 839.5 | 143.6 | 5.85× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,247.8 | 45,866.2 | 5.85× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,865.7 | 660.8 | 5.85× faster |
| Output reuse: amax | 512 × 3, float64 | 6,436.5 | 1,099.9 | 5.85× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,430.7 | 585.9 | 5.86× faster |
| Output reuse: amin | 512 × 3, float64 | 6,440.9 | 1,100.0 | 5.86× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,402.9 | 239.6 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,171.9 | 3,953.1 | 5.86× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,750.0 | 3,708.4 | 5.87× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,871.3 | 660.0 | 5.87× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,727.1 | 635.2 | 5.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,208.4 | 3,953.1 | 5.87× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,726.0 | 634.6 | 5.87× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,309.1 | 904.2 | 5.87× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,778.0 | 3,708.4 | 5.87× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,603.1 | 1,124.3 | 5.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,316.9 | 904.9 | 5.88× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,419.6 | 241.2 | 5.88× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,350.9 | 738.6 | 5.89× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 359,925.0 | 61,066.8 | 5.89× faster |
| unique: return index | 8 elements | 2,579.1 | 437.5 | 5.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,955.8 | 839.5 | 5.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,581.9 | 1,284.0 | 5.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,592.3 | 1,285.4 | 5.91× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 753.7 | 127.5 | 5.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,059.1 | 36,710.1 | 5.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 500.1 | 5.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,520.7 | 43,845.5 | 5.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 249.9 | 5.92× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,650.0 | 51,941.6 | 5.92× faster |
| integer divide | 3 elements, int64 | 521.4 | 88.0 | 5.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,977.6 | 43,711.4 | 5.92× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 218,308.1 | 36,845.9 | 5.92× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,736.0 | 7,208.3 | 5.93× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,750.0 | 7,208.4 | 5.93× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,180.7 | 3,902.7 | 5.94× faster |
| in-place bitwise and | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise or | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place bitwise xor | 3 elements | 499.9 | 84.1 | 5.95× faster |
| in-place true divide | 3 elements | 500.1 | 84.1 | 5.95× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 306,308.2 | 51,458.4 | 5.95× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,747.2 | 45,426.8 | 5.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,499.3 | 753.6 | 5.97× faster |
| linspace: dtype=int64 | 512 samples | 3,683.3 | 616.7 | 5.97× faster |
| Arguments: flip axis | 512 × 3, float64 | 895.9 | 150.0 | 5.97× faster |
| ones | 3 elements | 529.9 | 88.7 | 5.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 306,625.0 | 51,250.0 | 5.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,138.7 | 11,375.0 | 5.99× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 308,100.0 | 51,400.0 | 5.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,499.9 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 250.1 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 250.1 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 249.8 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,499.9 | 249.8 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 249.8 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 249.8 | 6.00× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,410.5 | 1,233.4 | 6.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.1 | 416.0 | 6.01× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,414.6 | 1,233.4 | 6.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,347.3 | 11,347.3 | 6.02× faster |
| integer true divide | 3 elements, int64 | 530.4 | 88.0 | 6.03× faster |
| sum | 1,024 elements | 1,026.9 | 170.0 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,872.5 | 968.3 | 6.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,541.7 | 254.2 | 6.06× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,266.9 | 701.9 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.6 | 250.1 | 6.08× faster |
| broadcast shapes | 1,024 elements | 760.9 | 125.1 | 6.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.4 | 208.6 | 6.09× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,194.4 | 3,805.4 | 6.10× faster |
| Output reuse: stack | 8 × 3, float64 | 1,445.1 | 237.1 | 6.10× faster |
| broadcast shapes | 3 elements | 764.6 | 125.4 | 6.10× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,413.2 | 35,656.8 | 6.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,180.7 | 11,180.6 | 6.10× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 587,491.6 | 96,225.0 | 6.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,194.6 | 11,166.6 | 6.11× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,633.3 | 267.3 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,584.0 | 749.9 | 6.11× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 218,424.4 | 35,734.3 | 6.11× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 676,842.7 | 110,702.8 | 6.11× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,129.0 | 184.6 | 6.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,523.3 | 738.9 | 6.12× faster |
| Arguments: sort axis | 512 × 3, float64 | 52,995.9 | 8,650.0 | 6.13× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,789.7 | 781.4 | 6.13× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,194.4 | 3,777.7 | 6.14× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,258.6 | 692.7 | 6.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,565.4 | 254.5 | 6.15× faster |
| degrees | 1,024 elements | 1,245.9 | 202.5 | 6.15× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 210,230.8 | 34,166.6 | 6.15× faster |
| unique: return counts | 512 elements | 7,337.5 | 1,191.7 | 6.16× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,215.3 | 847.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.6 | 250.1 | 6.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,542.0 | 249.8 | 6.17× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,566.5 | 253.6 | 6.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 2,125.0 | 6.18× faster |
| Output reuse: std | 512 × 3, float64 | 13,162.6 | 2,130.8 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 209.1 | 6.18× faster |
| deg2rad | 1,024 elements | 1,247.0 | 201.7 | 6.18× faster |
| meshgrid | two 3-element vectors | 5,914.6 | 956.3 | 6.19× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,083.3 | 58,041.7 | 6.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,017.9 | 648.8 | 6.19× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,939.0 | 797.5 | 6.19× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,469.2 | 1,203.5 | 6.21× faster |
| rad2deg | 1,024 elements | 1,245.6 | 200.7 | 6.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,754.2 | 443.8 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.2 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.1 | 208.2 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 207.9 | 6.21× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,225.9 | 840.3 | 6.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,453.6 | 554.8 | 6.22× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,318.2 | 692.8 | 6.23× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,166.6 | 14,458.3 | 6.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,417.5 | 227.0 | 6.25× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,208.4 | 14,430.7 | 6.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,219.6 | 515.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.4 | 249.8 | 6.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,227.9 | 516.1 | 6.25× faster |
| Arguments: flip axis | 8 × 3, float64 | 897.0 | 143.3 | 6.26× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,625.0 | 28,653.0 | 6.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 252,395.3 | 40,260.3 | 6.27× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,704.2 | 750.0 | 6.27× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,568.6 | 250.0 | 6.27× faster |
| integer operator.matmul | 3 elements, int64 | 486.5 | 77.5 | 6.28× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 251,852.9 | 40,118.5 | 6.28× faster |
| radians | 1,024 elements | 1,245.1 | 198.0 | 6.29× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,443.4 | 33,765.2 | 6.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,132.7 | 497.7 | 6.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,654.2 | 262.5 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,144.6 | 33,601.7 | 6.31× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,451.9 | 2,130.5 | 6.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,167.0 | 2,082.9 | 6.32× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,937.4 | 40,938.3 | 6.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,320.7 | 40,831.8 | 6.33× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,742.6 | 40,867.2 | 6.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,983.6 | 40,265.8 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.9 | 250.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.9 | 250.1 | 6.33× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,793.5 | 34,206.4 | 6.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,824.7 | 40,171.3 | 6.34× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,469.9 | 40,903.4 | 6.34× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,872.6 | 924.5 | 6.35× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,944.3 | 4,083.4 | 6.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.1 | 229.5 | 6.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,015.9 | 631.0 | 6.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.1 | 458.0 | 6.37× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,590.9 | 249.7 | 6.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.1 | 209.1 | 6.38× faster |
| integer operator.true divide | 3 elements, int64 | 528.4 | 82.9 | 6.38× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,409.7 | 534.6 | 6.38× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 25,958.4 | 4,069.3 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 209.1 | 6.38× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,006.8 | 1,881.8 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.8 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.1 | 208.8 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 208.8 | 6.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.6 | 6.39× faster |
| isneginf | 1,024 elements | 1,170.8 | 183.2 | 6.39× faster |
| amin | 1,024 elements | 891.0 | 139.4 | 6.39× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,250.1 | 33,182.5 | 6.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 256,893.3 | 40,154.6 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 208.5 | 6.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.2 | 6.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,039.9 | 786.9 | 6.40× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,429.3 | 535.3 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.1 | 208.2 | 6.41× faster |
| fabs | 1,024 elements | 1,292.1 | 201.6 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 207.9 | 6.41× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,084.6 | 33,229.2 | 6.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,041.2 | 785.7 | 6.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.0 | 249.9 | 6.42× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,007.0 | 1,868.0 | 6.43× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,208.4 | 33,169.6 | 6.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,396.4 | 33,804.0 | 6.43× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,960.1 | 304.7 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,562.4 | 709.1 | 6.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,417.1 | 2,083.6 | 6.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,637.5 | 254.1 | 6.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.4 | 417.0 | 6.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 229.5 | 6.45× faster |
| Output reuse: var | 512 × 3, float64 | 12,666.0 | 1,963.3 | 6.45× faster |
| argmax | 1,024 elements | 1,293.3 | 200.2 | 6.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,616.7 | 250.0 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,455.9 | 40,275.5 | 6.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,007.3 | 40,202.2 | 6.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,566.6 | 2,095.9 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,728.4 | 33,324.7 | 6.47× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,864.1 | 596.8 | 6.47× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,354.5 | 209.1 | 6.48× faster |
| amax | 1,024 elements | 895.4 | 138.2 | 6.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,472.9 | 2,079.2 | 6.48× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,065.1 | 40,274.2 | 6.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,459.0 | 533.3 | 6.49× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 6,277.6 | 967.7 | 6.49× faster |
| cross | 1,024 × 3 | 14,584.6 | 2,248.2 | 6.49× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,305.7 | 7,444.3 | 6.49× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,311.2 | 972.1 | 6.49× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,016.6 | 47,583.4 | 6.49× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,870.2 | 595.8 | 6.50× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 6,285.5 | 967.3 | 6.50× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,793.4 | 737.3 | 6.50× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,750.0 | 55,333.4 | 6.50× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,408.3 | 831.8 | 6.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,441.7 | 2,066.7 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.4 | 208.2 | 6.51× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,278.1 | 7,416.7 | 6.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.4 | 208.0 | 6.51× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 308,550.0 | 47,358.4 | 6.52× faster |
| diagflat | 32 elements | 2,489.8 | 382.1 | 6.52× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,088.7 | 474.0 | 6.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,859.0 | 33,243.0 | 6.52× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,345.3 | 972.0 | 6.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 229.5 | 6.54× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,458.4 | 47,291.8 | 6.54× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,831.5 | 32,978.7 | 6.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,999.9 | 458.0 | 6.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 375.1 | 6.55× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,208.4 | 47,333.2 | 6.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,666.5 | 2,083.1 | 6.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.1 | 292.0 | 6.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,350.7 | 967.3 | 6.57× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,919.9 | 749.3 | 6.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.2 | 482.1 | 6.57× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,211.4 | 793.2 | 6.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,141.0 | 782.2 | 6.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,030.7 | 50,357.7 | 6.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,913.6 | 32,988.2 | 6.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,146.8 | 782.7 | 6.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,643.2 | 554.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.1 | 209.1 | 6.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,374.9 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 208.8 | 6.58× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,178.3 | 50,303.2 | 6.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 208.8 | 6.58× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 194,747.7 | 29,574.5 | 6.58× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,305.5 | 1,715.1 | 6.59× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,341.4 | 810.2 | 6.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 417.0 | 6.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 458.0 | 6.60× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,477.0 | 678.6 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.1 | 208.2 | 6.61× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,863.3 | 736.0 | 6.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.5 | 479.2 | 6.61× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,299.7 | 952.9 | 6.61× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,611.0 | 27,166.6 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,374.9 | 207.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.1 | 207.9 | 6.61× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,336.0 | 958.0 | 6.61× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,306.9 | 953.5 | 6.61× faster |
| unique: return index | 512 elements | 13,339.6 | 2,016.6 | 6.61× faster |
| ones like | 3 elements | 714.9 | 108.0 | 6.62× faster |
| Arguments: split axis | 512 × 3, float64 | 3,562.5 | 537.5 | 6.63× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,326.4 | 1,708.3 | 6.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,178.6 | 479.2 | 6.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,167.3 | 477.0 | 6.64× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 196,524.1 | 29,569.9 | 6.65× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,366.6 | 957.7 | 6.65× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,804.8 | 420.8 | 6.66× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,841.8 | 725.0 | 6.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,877.8 | 430.7 | 6.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,697.4 | 553.1 | 6.69× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,556.6 | 681.3 | 6.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,458.3 | 516.7 | 6.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,396.1 | 208.5 | 6.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,562.5 | 681.0 | 6.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,159.7 | 322.3 | 6.70× faster |
| Output reuse: clip | 8 × 3, float64 | 1,134.0 | 169.1 | 6.71× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,812.7 | 1,609.2 | 6.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.1 | 458.0 | 6.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,894.7 | 429.5 | 6.74× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,276.6 | 189.1 | 6.75× faster |
| Arguments: var correction | 512 × 3, float64 | 12,970.9 | 1,916.7 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,415.8 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.1 | 209.0 | 6.78× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,717.1 | 400.9 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 209.1 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 209.0 | 6.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 479.4 | 6.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,054.2 | 1,925.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 208.8 | 6.78× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,644.6 | 537.0 | 6.79× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,553.5 | 523.5 | 6.79× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,282.1 | 188.9 | 6.79× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,214.6 | 5,481.7 | 6.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,935.4 | 1,904.1 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| clip | 3 elements | 1,130.1 | 166.2 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 208.2 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.2 | 6.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 208.2 | 6.81× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,305.4 | 191.6 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 207.9 | 6.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 207.9 | 6.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,634.5 | 972.2 | 6.82× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,305.0 | 191.2 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 250.1 | 6.83× faster |
| mean: empty rows | 576 elements | 3,394.4 | 496.2 | 6.84× faster |
| linspace: dtype=bool | 512 samples | 3,337.5 | 487.5 | 6.85× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,639.6 | 968.6 | 6.86× faster |
| linspace: dtype=int64 | 8 samples | 2,943.7 | 429.2 | 6.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 209.1 | 6.88× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,767.9 | 693.3 | 6.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,363.0 | 925.1 | 6.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.2 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 207.9 | 6.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,164.6 | 168.3 | 6.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 1,354.5 | 6.92× faster |
| argmax | 3 elements | 614.7 | 88.8 | 6.93× faster |
| matmul | 3 elements | 505.5 | 72.8 | 6.94× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,621.4 | 953.9 | 6.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 437.5 | 6.95× faster |
| Output reuse: stack | 512 × 3, float64 | 5,965.6 | 858.2 | 6.95× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,598.7 | 661.0 | 6.96× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,335.7 | 479.1 | 6.96× faster |
| outer | 3 elements | 1,079.9 | 155.0 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 209.1 | 6.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.1 | 209.1 | 6.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.1 | 209.1 | 6.97× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,638.9 | 951.8 | 6.98× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 209.1 | 6.98× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.9 | 209.1 | 6.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 208.8 | 6.98× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.9 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 208.8 | 6.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 208.8 | 6.99× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,367.5 | 482.0 | 6.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 208.6 | 6.99× faster |
| Arguments: index range | 512 × 3, float64 | 17,104.1 | 2,445.8 | 6.99× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,944.2 | 707.0 | 6.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.9 | 208.5 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,180.3 | 168.6 | 7.00× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,376.4 | 482.1 | 7.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 208.2 | 7.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.1 | 458.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.1 | 208.2 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 208.2 | 7.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.1 | 458.0 | 7.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.6 | 208.2 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,896.2 | 270.5 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.9 | 208.2 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.9 | 208.2 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 207.9 | 7.01× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,256.7 | 749.6 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 207.9 | 7.02× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,389.7 | 340.3 | 7.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,417.1 | 1,625.2 | 7.03× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,007.0 | 1,708.3 | 7.03× faster |
| argmin | 3 elements | 624.6 | 88.8 | 7.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,395.5 | 1,333.2 | 7.05× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 11,986.0 | 1,694.5 | 7.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,079.9 | 435.2 | 7.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 459.0 | 7.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.8 | 435.4 | 7.08× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,635.2 | 1,077.9 | 7.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,520.6 | 1,625.2 | 7.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.7 | 1,665.9 | 7.09× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.4 | 208.6 | 7.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 208.5 | 7.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,732.9 | 526.0 | 7.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.4 | 208.2 | 7.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 208.2 | 7.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.9 | 1,375.1 | 7.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,584.0 | 1,624.9 | 7.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.1 | 1,209.1 | 7.13× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,386.9 | 1,315.5 | 7.14× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,026.9 | 143.9 | 7.14× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,987.8 | 418.4 | 7.14× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,505.2 | 490.0 | 7.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,520.9 | 212.5 | 7.16× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,775.0 | 247.9 | 7.16× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,771.5 | 386.9 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 209.1 | 7.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.1 | 209.1 | 7.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,076.3 | 428.7 | 7.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,090.5 | 430.7 | 7.18× faster |
| operator.matmul | 3 elements | 508.4 | 70.8 | 7.18× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 208.8 | 7.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.1 | 208.8 | 7.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,583.1 | 1,334.1 | 7.18× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,709.0 | 376.9 | 7.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,687.4 | 1,208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,499.9 | 208.5 | 7.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 208.5 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 208.2 | 7.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 208.2 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,499.9 | 208.2 | 7.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 208.2 | 7.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 208.2 | 7.21× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,461.1 | 480.2 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 208.0 | 7.21× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,200.4 | 1,275.8 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 207.9 | 7.22× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,632.7 | 226.3 | 7.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,424.4 | 50,347.9 | 7.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,269.9 | 1,283.7 | 7.22× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,542.2 | 50,304.1 | 7.23× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,539.5 | 904.1 | 7.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,295.6 | 1,283.7 | 7.24× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,789.2 | 247.1 | 7.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,059,483.2 | 559,941.6 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,173.5 | 161.8 | 7.25× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,537.0 | 211.7 | 7.26× faster |
| squared length | 3 elements | 372.4 | 51.2 | 7.27× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,641.7 | 225.6 | 7.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.6 | 208.8 | 7.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,389.6 | 1,700.0 | 7.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,281.2 | 450.0 | 7.29× faster |
| broadcast to | 3 elements | 1,402.2 | 192.1 | 7.30× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,054.5 | 828.9 | 7.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 208.2 | 7.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.6 | 208.2 | 7.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,521.0 | 208.2 | 7.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.6 | 1,207.9 | 7.31× faster |
| expand dims | 1,024 elements | 924.1 | 126.4 | 7.31× faster |
| broadcast to | 1,024 elements | 1,403.4 | 191.8 | 7.32× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,072.9 | 283.1 | 7.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,416.7 | 1,285.7 | 7.32× faster |
| 3D vector squared length | pre-existing rows | 376.2 | 51.3 | 7.33× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 916.9 | 125.0 | 7.33× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,362.5 | 731.3 | 7.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,620.9 | 220.8 | 7.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,846.8 | 523.8 | 7.34× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,303.8 | 177.5 | 7.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,326.3 | 180.5 | 7.35× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,902.0 | 667.0 | 7.35× faster |
| outer | 1,024 elements | 8,655.5 | 1,177.2 | 7.35× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,035,191.8 | 276,766.6 | 7.35× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,823.5 | 655.6 | 7.36× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,188.5 | 1,248.0 | 7.36× faster |
| Array method: all | 3 elements | 637.6 | 86.6 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.1 | 209.1 | 7.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.1 | 209.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 208.8 | 7.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 208.6 | 7.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 208.6 | 7.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 208.6 | 7.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,540.9 | 208.5 | 7.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,044.0 | 546.9 | 7.39× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,514.6 | 475.0 | 7.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.1 | 1,542.0 | 7.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.6 | 208.2 | 7.41× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,267.9 | 441.2 | 7.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,057.2 | 142.7 | 7.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,416.5 | 1,541.1 | 7.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,959.1 | 1,208.6 | 7.41× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 438,007.4 | 59,077.8 | 7.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 207.9 | 7.42× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,553.4 | 343.6 | 7.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,113.1 | 553.1 | 7.44× faster |
| 2D vector squared length | pre-existing rows | 375.3 | 50.4 | 7.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,295.7 | 1,248.0 | 7.45× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 808.0 | 108.4 | 7.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,248.2 | 435.9 | 7.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,347.2 | 1,253.9 | 7.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,199.2 | 160.5 | 7.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,424.8 | 190.5 | 7.48× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,078.1 | 1,213.6 | 7.48× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,968.7 | 263.0 | 7.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,240.2 | 432.5 | 7.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 250.1 | 7.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 250.1 | 7.50× faster |
| split | 1,024 elements | 3,867.4 | 515.7 | 7.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 208.2 | 7.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.4 | 433.3 | 7.52× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,976.6 | 262.2 | 7.54× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,288.7 | 1,497.1 | 7.54× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,083.4 | 1,203.1 | 7.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,184.9 | 156.9 | 7.55× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,660.3 | 29,744.8 | 7.55× faster |
| Array method: mean | 3 elements | 1,189.3 | 157.4 | 7.56× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,555.0 | 29,703.4 | 7.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,170.7 | 551.6 | 7.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 209.0 | 7.58× faster |
| Arguments: split axis | 8 × 3, float64 | 3,585.4 | 473.1 | 7.58× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,263.9 | 826.3 | 7.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,187.0 | 156.6 | 7.58× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,592.4 | 736.0 | 7.60× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,762.2 | 363.0 | 7.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,166.7 | 8,958.3 | 7.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 208.0 | 7.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,416.7 | 8,986.0 | 7.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,749.9 | 1,542.0 | 7.62× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,575.8 | 206.8 | 7.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 316,633.7 | 41,530.1 | 7.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,208.4 | 8,944.3 | 7.63× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,553.6 | 203.6 | 7.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,194.3 | 8,930.6 | 7.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,189.6 | 1,595.8 | 7.64× faster |
| Array method: any | 1,024 elements | 1,147.8 | 150.1 | 7.65× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,008.7 | 131.9 | 7.65× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,683.0 | 350.6 | 7.65× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,298.6 | 822.9 | 7.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,361.3 | 8,930.7 | 7.65× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,679.8 | 349.8 | 7.66× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,567.6 | 204.6 | 7.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.2 | 250.1 | 7.66× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,490.0 | 455.4 | 7.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,125.0 | 8,889.0 | 7.66× faster |
| array split | 1,024 elements | 3,547.8 | 462.8 | 7.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,185.4 | 1,589.6 | 7.67× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,015.0 | 132.4 | 7.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,758.4 | 229.2 | 7.67× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,674.0 | 218.1 | 7.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,542.0 | 1,500.1 | 7.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,319.3 | 8,875.0 | 7.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,888.6 | 8,930.7 | 7.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,411.5 | 3,031.3 | 7.72× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,582.5 | 204.9 | 7.72× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,710.3 | 1,774.7 | 7.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,158.4 | 6,487.5 | 7.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,763.3 | 357.1 | 7.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,937.5 | 250.1 | 7.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,218.8 | 2,994.9 | 7.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,307.4 | 3,005.2 | 7.76× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,098.3 | 4,520.2 | 7.76× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 230,763.2 | 29,688.1 | 7.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,328.1 | 3,000.0 | 7.78× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,521.0 | 195.5 | 7.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,624.9 | 208.5 | 7.79× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 230,483.9 | 29,567.2 | 7.80× faster |
| all | 1,024 elements | 1,428.5 | 183.2 | 7.80× faster |
| cumsum | 3 elements | 837.7 | 107.4 | 7.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,726.7 | 477.5 | 7.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,404.3 | 436.2 | 7.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,349.8 | 429.0 | 7.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.3 | 480.3 | 7.81× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 290,630.8 | 37,214.2 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,148.7 | 147.0 | 7.81× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 195,690.5 | 25,018.1 | 7.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,395.8 | 2,989.6 | 7.83× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,586.0 | 202.5 | 7.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.1 | 249.8 | 7.84× faster |
| isneginf | 3 elements | 818.2 | 104.3 | 7.85× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,807.5 | 8,630.4 | 7.86× faster |
| Arguments: unique options | 512 elements | 20,272.9 | 2,579.2 | 7.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,775.7 | 480.0 | 7.87× faster |
| Output reuse: radians | 512 × 3, float64 | 1,681.0 | 213.4 | 7.88× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,229.1 | 2,947.9 | 7.88× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 293,692.1 | 37,267.0 | 7.88× faster |
| linspace | 1,024 elements | 2,916.9 | 370.0 | 7.88× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 292,324.6 | 37,070.7 | 7.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,276.1 | 2,948.0 | 7.90× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,933.3 | 25,061.4 | 7.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,766.1 | 50,344.5 | 7.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,333.4 | 2,953.1 | 7.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,839.4 | 50,351.4 | 7.90× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,350.6 | 676.5 | 7.91× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 292,944.3 | 37,027.3 | 7.91× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,617.1 | 456.3 | 7.93× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,088.5 | 137.3 | 7.93× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,357.3 | 675.2 | 7.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,762.4 | 25,036.5 | 7.94× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,087.9 | 137.0 | 7.94× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,358.3 | 673.8 | 7.95× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,371.1 | 4,193.1 | 7.96× faster |
| random.uniform | 3 elements | 1,078.7 | 135.5 | 7.96× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,351.5 | 672.1 | 7.96× faster |
| sum | 16,384 values, packed bool | 4,613.5 | 578.6 | 7.97× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,438.3 | 430.7 | 7.98× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,526.0 | 441.0 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 250.1 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,510.9 | 188.7 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 208.2 | 8.01× faster |
| coplanar: integer points | 10,000 elements | 89,135.1 | 11,130.8 | 8.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,512.0 | 188.8 | 8.01× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,270.8 | 408.0 | 8.02× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,726.9 | 24,779.7 | 8.02× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,276.0 | 408.0 | 8.03× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 199,128.4 | 24,796.6 | 8.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,246.2 | 776.5 | 8.04× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,595.2 | 695.1 | 8.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,546.2 | 191.9 | 8.06× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,131.5 | 24,809.9 | 8.07× faster |
| linspace: endpoint=False | 512 samples | 2,589.6 | 320.9 | 8.07× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 199,423.6 | 24,709.6 | 8.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,841.5 | 475.9 | 8.07× faster |
| prod | 3 elements | 839.6 | 104.0 | 8.08× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,681.7 | 208.1 | 8.08× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,246.2 | 772.7 | 8.08× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,508,425.0 | 557,466.8 | 8.09× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,617.0 | 446.4 | 8.10× faster |
| squared distance | 3 elements | 606.9 | 74.8 | 8.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,522.9 | 3,266.7 | 8.12× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,190.8 | 18,736.9 | 8.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,321.1 | 162.4 | 8.13× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,300.1 | 18,711.6 | 8.14× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 271,521.6 | 33,279.3 | 8.16× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,732.5 | 334.6 | 8.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,497.7 | 428.2 | 8.17× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,493.6 | 427.7 | 8.17× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,549.7 | 312.1 | 8.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,288.2 | 157.6 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 612.9 | 74.9 | 8.18× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 272,206.8 | 33,260.1 | 8.18× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,744.7 | 334.7 | 8.20× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 273,107.0 | 33,261.6 | 8.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.1 | 208.0 | 8.22× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,714.0 | 451.4 | 8.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,270,366.6 | 275,908.2 | 8.23× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,371.8 | 166.7 | 8.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,200.1 | 388.3 | 8.24× faster |
| isposinf | 1,024 elements | 1,507.2 | 182.6 | 8.25× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 274,086.5 | 33,157.6 | 8.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,109.2 | 495.6 | 8.29× faster |
| logical and: int64 / float scalar | 576 elements | 997.9 | 120.3 | 8.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,947.8 | 475.9 | 8.30× faster |
| expand dims | 3 elements | 925.1 | 111.4 | 8.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,077.1 | 250.0 | 8.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,082.9 | 250.1 | 8.33× faster |
| mean | 1,024 elements | 1,589.1 | 190.7 | 8.33× faster |
| stack | 3 elements | 1,218.6 | 146.1 | 8.34× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,406.2 | 408.3 | 8.34× faster |
| logical and: int64 / float scalar first | 576 elements | 1,000.7 | 119.9 | 8.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,850.9 | 461.3 | 8.35× faster |
| indices | 2 × 2 | 1,508.7 | 180.2 | 8.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,154.1 | 3,004.1 | 8.37× faster |
| split | 3 elements | 3,417.3 | 407.6 | 8.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,683.9 | 200.8 | 8.38× faster |
| linspace: dtype=bool | 8 samples | 2,725.0 | 325.0 | 8.38× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,216.7 | 3,245.9 | 8.39× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,108.2 | 489.5 | 8.39× faster |
| diagflat | 3 elements | 2,188.0 | 260.6 | 8.40× faster |
| unique: axis=0, return counts | 512 × 2 | 123,281.2 | 14,641.7 | 8.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,799.9 | 3,179.2 | 8.43× faster |
| linspace: retstep=True | 512 samples | 2,820.9 | 333.4 | 8.46× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,628.1 | 192.4 | 8.46× faster |
| zeros like | 3 elements | 626.1 | 73.9 | 8.47× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,065.8 | 479.7 | 8.48× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,225.0 | 262.5 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,628.1 | 192.1 | 8.48× faster |
| 2D vector squared distance | pre-existing rows | 612.6 | 72.2 | 8.48× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,169.4 | 489.5 | 8.52× faster |
| Arguments: interp period | 8 elements | 5,219.5 | 612.0 | 8.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,783.3 | 3,020.8 | 8.54× faster |
| Output reuse: any | 8 × 3, float64 | 1,078.4 | 126.3 | 8.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,147.9 | 3,175.0 | 8.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,666.7 | 4,519.8 | 8.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,851.9 | 450.2 | 8.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,081.8 | 126.3 | 8.57× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,779.7 | 1,256.0 | 8.58× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,100.0 | 3,491.7 | 8.62× faster |
| logical and: int64 / int scalar | 576 elements | 1,074.6 | 124.3 | 8.65× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,064.6 | 816.7 | 8.65× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,064.4 | 238.6 | 8.65× faster |
| logical and: int64 / int scalar first | 576 elements | 1,073.6 | 124.0 | 8.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 250.1 | 8.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 250.1 | 8.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,682.3 | 8,616.0 | 8.67× faster |
| array split | 3 elements | 3,079.9 | 355.2 | 8.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,554.2 | 2,943.7 | 8.68× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,093.8 | 1,046.9 | 8.69× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,104.1 | 1,046.9 | 8.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,545.8 | 3,508.4 | 8.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 229.5 | 8.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.4 | 250.1 | 8.75× faster |
| argmin | 1,024 elements | 1,298.6 | 148.4 | 8.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.8 | 170.9 | 8.75× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,835.5 | 437.5 | 8.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.5 | 208.6 | 8.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,924.0 | 218.8 | 8.80× faster |
| linalg.det | 3 × 3 | 1,421.7 | 161.4 | 8.81× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,919.7 | 217.9 | 8.81× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,779.7 | 1,220.3 | 8.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,073.0 | 2,950.0 | 8.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,166.0 | 583.0 | 8.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,978.7 | 448.4 | 8.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 332.9 | 8.89× faster |
| determinant | 3 × 3 | 1,433.4 | 161.2 | 8.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,998.9 | 449.2 | 8.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,078.0 | 121.0 | 8.91× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,765.8 | 645.2 | 8.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,084.5 | 121.4 | 8.94× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,765.2 | 644.8 | 8.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.1 | 959.0 | 8.95× faster |
| unique: axis=0, return index | 512 × 2 | 130,579.2 | 14,579.2 | 8.96× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,253.5 | 697.9 | 8.96× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,052.7 | 228.9 | 8.97× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,785.4 | 644.4 | 8.98× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,298.6 | 701.3 | 8.98× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,786.9 | 644.2 | 8.98× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,574.8 | 397.8 | 8.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 208.2 | 9.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,955.1 | 549.6 | 9.02× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 168,849.8 | 18,664.5 | 9.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,062.5 | 1,000.0 | 9.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,940.5 | 545.0 | 9.07× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,702.3 | 21,691.4 | 9.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 208.8 | 9.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.6 | 208.2 | 9.11× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,907.1 | 318.2 | 9.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,183.6 | 238.6 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,183.8 | 238.6 | 9.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,668.8 | 2,362.5 | 9.17× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,225.2 | 133.3 | 9.19× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,791.7 | 412.5 | 9.19× faster |
| linspace: dtype=float64 | 512 samples | 2,950.0 | 320.9 | 9.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 333.1 | 9.20× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,030.4 | 546.6 | 9.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 208.2 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.2 | 374.9 | 9.23× faster |
| distance | 3 elements | 928.1 | 100.4 | 9.24× faster |
| amin | 3 elements | 802.9 | 86.9 | 9.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,118.8 | 229.1 | 9.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,082.9 | 332.9 | 9.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,590.5 | 171.7 | 9.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 138,187.5 | 14,910.5 | 9.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,364.5 | 254.2 | 9.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,916.9 | 957.9 | 9.31× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,062.5 | 435.8 | 9.32× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,055.6 | 220.4 | 9.33× faster |
| 3D vector distance | pre-existing rows | 941.5 | 100.7 | 9.35× faster |
| interp.periodic | 3 elements | 5,259.6 | 561.8 | 9.36× faster |
| linspace: endpoint=False | 8 samples | 2,187.5 | 233.3 | 9.38× faster |
| cumprod | 3 elements | 803.5 | 85.7 | 9.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,124.9 | 332.9 | 9.39× faster |
| roll | 1,024 elements | 3,512.7 | 373.5 | 9.40× faster |
| amax | 3 elements | 802.8 | 85.3 | 9.41× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,029.1 | 3,500.0 | 9.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.9 | 375.1 | 9.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,125.1 | 542.0 | 9.46× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,521.0 | 583.5 | 9.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,729.5 | 917.1 | 9.52× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,029.3 | 108.1 | 9.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,055.6 | 425.4 | 9.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,289.7 | 554.7 | 9.54× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 218,108.0 | 22,860.4 | 9.54× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,506.3 | 262.5 | 9.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 291.0 | 9.59× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,705.0 | 177.1 | 9.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 250.1 | 9.67× faster |
| 2D vector distance | pre-existing rows | 937.6 | 97.0 | 9.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,377.2 | 555.8 | 9.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 249.8 | 9.67× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 196,725.0 | 20,306.5 | 9.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,624.9 | 270.5 | 9.70× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,729.2 | 22,910.3 | 9.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,041.9 | 209.1 | 9.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,708.5 | 583.0 | 9.79× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,957.3 | 300.8 | 9.83× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 196,488.6 | 19,972.2 | 9.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,675.6 | 575.8 | 9.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,905.2 | 494.5 | 9.92× faster |
| linspace: retstep=True | 8 samples | 2,397.9 | 241.7 | 9.92× faster |
| sum | 3 elements | 834.4 | 83.8 | 9.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.6 | 209.1 | 9.97× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 193,592.3 | 19,379.0 | 9.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,582.9 | 458.6 | 9.99× faster |
| Output reuse: logical and | 8 × 3, float64 | 855.9 | 85.6 | 10.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 846.7 | 84.7 | 10.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,367.1 | 736.9 | 10.00× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,398.4 | 5,936.9 | 10.00× faster |
| Arguments: unique equal nan | 8 elements | 4,201.7 | 419.9 | 10.01× faster |
| isposinf | 3 elements | 1,042.5 | 104.1 | 10.02× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,767.0 | 176.3 | 10.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,604.5 | 458.0 | 10.05× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,773.0 | 176.3 | 10.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 292.0 | 10.06× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,692.5 | 19,525.3 | 10.07× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,991.7 | 495.1 | 10.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,143.3 | 113.3 | 10.09× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,328.9 | 19,459.0 | 10.09× faster |
| Output reuse: amax | 8 × 3, float64 | 1,142.0 | 113.1 | 10.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 854.5 | 84.6 | 10.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,666.6 | 2,736.3 | 10.11× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,124.2 | 19,396.3 | 10.11× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,672.4 | 165.0 | 10.14× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,227.3 | 712.5 | 10.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,871.4 | 577.4 | 10.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 249.8 | 10.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,458.5 | 1,125.0 | 10.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.1 | 1,165.9 | 10.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,522.9 | 738.1 | 10.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,611.3 | 2,708.4 | 10.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 1,125.0 | 10.22× faster |
| nanmax | 1,024 elements, finite/NaN | 1,645.5 | 160.6 | 10.24× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,052.2 | 1,466.4 | 10.27× faster |
| nanmin | 1,024 elements, finite/NaN | 1,647.1 | 160.4 | 10.27× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,503.4 | 438.4 | 10.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 292.0 | 10.28× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,807.9 | 467.3 | 10.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,996.7 | 485.3 | 10.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 250.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 250.1 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 249.9 | 10.34× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,022.7 | 678.0 | 10.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.1 | 312.6 | 10.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,616.5 | 731.0 | 10.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,068.1 | 486.4 | 10.42× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,583.3 | 727.1 | 10.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,807.6 | 555.5 | 10.45× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,723.5 | 450.6 | 10.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.2 | 250.1 | 10.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,499.9 | 332.9 | 10.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,832.9 | 1,124.8 | 10.52× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,178.0 | 9,386.6 | 10.57× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,385.4 | 225.0 | 10.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,311.1 | 500.8 | 10.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,802.6 | 543.5 | 10.68× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,137.5 | 200.0 | 10.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 270.4 | 10.78× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,319.3 | 7,514.0 | 10.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,707.9 | 250.1 | 10.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,707.9 | 250.1 | 10.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,707.9 | 250.1 | 10.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 292.0 | 10.85× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,465.7 | 134.1 | 10.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 750.2 | 68.5 | 10.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,270.8 | 662.5 | 10.97× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,474.6 | 498.1 | 10.99× faster |
| tile | 3 elements | 1,633.7 | 148.5 | 11.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,278.0 | 7,388.7 | 11.00× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,120.1 | 191.9 | 11.05× faster |
| argwhere | 3 elements | 1,241.0 | 112.0 | 11.08× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,011.4 | 632.5 | 11.08× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,573.4 | 231.8 | 11.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 292.0 | 11.13× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,333.4 | 838.5 | 11.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.1 | 292.0 | 11.13× faster |
| linspace: dtype=float64 | 8 samples | 2,552.0 | 229.2 | 11.13× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,597.8 | 143.2 | 11.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 375.1 | 11.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,966.5 | 529.7 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.2 | 11.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,832.9 | 250.1 | 11.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,701.4 | 501.7 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.1 | 208.8 | 11.37× faster |
| linalg.norm | 3 elements | 658.9 | 57.7 | 11.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.1 | 207.9 | 11.42× faster |
| 3D vector length (norm) | pre-existing rows | 660.0 | 57.7 | 11.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 250.1 | 11.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,620.9 | 1,270.8 | 11.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 208.2 | 11.51× faster |
| Arguments: size axis | 512 × 3, float64 | 1,247.9 | 108.3 | 11.52× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,636.0 | 920.7 | 11.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 208.8 | 11.57× faster |
| any | 3 elements | 1,090.0 | 94.1 | 11.59× faster |
| 2D vector length (norm) | pre-existing rows | 659.3 | 56.7 | 11.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.1 | 354.5 | 11.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,172.2 | 530.3 | 11.64× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 240,768.0 | 20,633.2 | 11.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 208.8 | 11.67× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,317.6 | 796.9 | 11.69× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,155.5 | 98.3 | 11.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 242,833.2 | 20,634.9 | 11.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,133.0 | 773.8 | 11.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,760.5 | 233.4 | 11.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 250.1 | 11.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 242,827.3 | 20,411.5 | 11.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,479.5 | 292.0 | 11.92× faster |
| var | 1,024 elements | 5,225.7 | 436.0 | 11.98× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 213,148.2 | 17,759.7 | 12.00× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 214,005.0 | 17,825.5 | 12.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,148.8 | 761.9 | 12.01× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 246,009.6 | 20,460.0 | 12.02× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 151,976.6 | 12,620.5 | 12.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,484.1 | 20,381.1 | 12.04× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,379.6 | 12,639.7 | 12.06× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,120.7 | 20,339.8 | 12.15× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,218.3 | 12,518.7 | 12.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.9 | 250.1 | 12.16× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,094.3 | 12,498.4 | 12.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.1 | 291.0 | 12.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,234.4 | 12,503.2 | 12.18× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,241.9 | 12,502.9 | 12.18× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,945.9 | 241.7 | 12.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,395.9 | 195.8 | 12.24× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,980.1 | 161.5 | 12.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.4 | 208.2 | 12.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 209.1 | 12.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 209.1 | 12.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 209.1 | 12.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,060.0 | 85.6 | 12.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 208.5 | 12.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 208.2 | 12.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 208.2 | 12.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 208.2 | 12.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,604.0 | 208.5 | 12.49× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,070.1 | 85.4 | 12.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 209.1 | 12.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 209.1 | 12.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.2 | 209.0 | 12.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,554.2 | 600.0 | 12.59× faster |
| std | 1,024 elements | 5,499.3 | 436.2 | 12.61× faster |
| roll | 3 elements | 3,296.4 | 261.4 | 12.61× faster |
| Arguments: size axis | 8 × 3, float64 | 1,276.7 | 100.4 | 12.71× faster |
| unique: return counts | 8 elements | 4,304.2 | 337.5 | 12.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,354.5 | 416.0 | 12.87× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 360,341.6 | 27,908.4 | 12.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,249.9 | 250.1 | 13.00× faster |
| Arguments: unique options | 8 elements | 7,465.4 | 572.7 | 13.04× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 364,675.0 | 27,925.0 | 13.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 365,400.0 | 27,958.4 | 13.07× faster |
| linspace | 3 elements | 2,245.8 | 171.8 | 13.07× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,958.3 | 3,125.0 | 13.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 250.1 | 13.16× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,316.7 | 858.9 | 13.18× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,166.1 | 764.3 | 13.30× faster |
| random.randint | 3 elements | 2,219.6 | 166.1 | 13.36× faster |
| mean | 3 elements | 1,378.2 | 102.8 | 13.41× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 375,100.0 | 27,950.0 | 13.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,847.3 | 3,041.7 | 13.43× faster |
| nansum | 1,024 elements, finite/NaN | 4,158.3 | 309.1 | 13.45× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 138,575.0 | 10,200.0 | 13.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 312,283.2 | 22,762.2 | 13.72× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 283,940.8 | 20,580.5 | 13.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 285,328.1 | 20,664.2 | 13.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.4 | 250.1 | 13.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,813.0 | 415.8 | 13.98× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,264.6 | 233.3 | 13.99× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 318,723.9 | 22,711.4 | 14.03× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 291,752.8 | 20,778.4 | 14.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 294,619.2 | 20,908.3 | 14.09× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,714.4 | 11,605.7 | 14.11× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 413,958.4 | 29,316.8 | 14.12× faster |
| all | 3 elements | 1,020.0 | 72.1 | 14.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 209.1 | 14.15× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,752.4 | 11,574.5 | 14.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 974.3 | 68.4 | 14.24× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 325,333.3 | 22,763.4 | 14.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 374.9 | 14.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 302,978.0 | 20,915.1 | 14.49× faster |
| normalize | 3 elements | 1,050.5 | 72.4 | 14.50× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 302,754.4 | 20,752.6 | 14.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,082.9 | 416.1 | 14.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,103.6 | 22,742.7 | 14.65× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 303,151.5 | 20,659.1 | 14.67× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,323.0 | 3,487.5 | 14.72× faster |
| nanmax | 3 elements, finite/NaN | 1,545.5 | 104.8 | 14.75× faster |
| nanmin | 3 elements, finite/NaN | 1,550.3 | 104.9 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 417.0 | 14.79× faster |
| 3D vector normalization | pre-existing rows | 1,081.4 | 72.8 | 14.85× faster |
| 2D vector normalization | pre-existing rows | 1,075.7 | 72.4 | 14.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 309,154.1 | 20,645.0 | 14.97× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,791.1 | 20,458.2 | 15.14× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,384.9 | 91.5 | 15.14× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,890.8 | 20,357.8 | 15.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,770.5 | 375.1 | 15.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,771.1 | 375.1 | 15.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,417.0 | 417.0 | 15.39× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,100.0 | 1,300.0 | 15.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 374.9 | 15.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,937.5 | 375.0 | 15.83× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,728.4 | 171.9 | 15.87× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,862.5 | 179.2 | 15.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,667.1 | 354.5 | 15.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 334.1 | 16.03× faster |
| sum | 128 values, packed bool | 1,198.7 | 74.7 | 16.05× faster |
| any | 1,024 elements | 1,484.5 | 92.2 | 16.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,310.9 | 20,991.3 | 16.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,266.6 | 3,541.8 | 16.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,602.4 | 20,964.4 | 16.20× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,691.6 | 165.7 | 16.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.4 | 375.1 | 16.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,479.1 | 332.9 | 16.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.6 | 375.1 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,209.1 | 375.0 | 16.56× faster |
| Output reuse: var | 8 × 3, float64 | 4,881.5 | 289.0 | 16.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,625.0 | 332.9 | 16.89× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,077.4 | 238.4 | 17.10× faster |
| Output reuse: mean | 8 × 3, float64 | 1,955.5 | 114.3 | 17.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 332.9 | 17.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.0 | 375.1 | 17.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,521.0 | 375.1 | 17.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,792.1 | 332.9 | 17.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,032.4 | 289.0 | 17.42× faster |
| Arguments: var correction | 8 × 3, float64 | 4,986.3 | 285.8 | 17.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,839.4 | 20,947.4 | 17.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,105.8 | 20,951.9 | 17.62× faster |
| Output reuse: std | 8 × 3, float64 | 5,212.3 | 290.9 | 17.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,754.2 | 375.0 | 18.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,208.4 | 1,286.5 | 18.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,197.9 | 1,281.2 | 18.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,932.4 | 271.1 | 18.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,082.9 | 332.9 | 18.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.1 | 334.1 | 18.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.4 | 332.9 | 18.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.6 | 292.0 | 18.34× faster |
| Arguments: std correction | 8 × 3, float64 | 5,258.6 | 286.5 | 18.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.1 | 292.2 | 18.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,374.9 | 292.0 | 18.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,145.4 | 332.9 | 18.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 334.0 | 18.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.4 | 292.1 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 332.9 | 18.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,166.5 | 332.9 | 18.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,167.0 | 332.9 | 18.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 332.9 | 18.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,343.1 | 288.2 | 18.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.1 | 312.6 | 18.66× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,376.7 | 1,436.8 | 19.05× faster |
| Array protocol: contains | 3 int64 elements | 960.7 | 50.4 | 19.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,375.1 | 333.1 | 19.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,213.1 | 271.5 | 19.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,396.1 | 332.9 | 19.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,645.4 | 292.2 | 19.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.4 | 332.9 | 19.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.4 | 292.2 | 19.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.1 | 292.0 | 19.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,541.5 | 334.1 | 19.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 312.5 | 19.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,791.0 | 292.1 | 19.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,874.4 | 292.0 | 20.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,895.5 | 292.1 | 20.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,468.8 | 121.3 | 20.36× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,325.0 | 654.2 | 20.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 292.0 | 20.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 312.6 | 20.66× faster |
| nansum | 3 elements, finite/NaN | 2,136.8 | 100.9 | 21.17× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,091.6 | 1,308.2 | 21.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,180.7 | 3,041.6 | 22.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,222.0 | 3,014.0 | 22.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,229.8 | 93.1 | 23.94× faster |
| unique | 3 elements | 3,666.8 | 143.7 | 25.52× faster |
| random.seed | seed value | 1,524.2 | 57.9 | 26.32× faster |
| coplanar: integer points | 576 elements | 18,342.4 | 677.7 | 27.07× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,411.9 | 303.3 | 27.73× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,408.7 | 302.8 | 27.77× faster |
| unique: axis=0, return counts | 8 × 2 | 14,435.4 | 516.7 | 27.94× faster |
| unique: axis=0, return index | 8 × 2 | 12,789.6 | 454.2 | 28.16× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,094.7 | 144.3 | 28.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,706.2 | 622.9 | 28.42× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,330.3 | 327.7 | 28.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,428.1 | 522.4 | 29.53× faster |
| allclose | 3 elements | 8,505.1 | 270.2 | 31.48× faster |
| var | 3 elements | 4,454.0 | 139.1 | 32.03× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,550.4 | 226.2 | 33.37× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,534.3 | 225.4 | 33.42× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,470.7 | 249.5 | 33.95× faster |
| std | 3 elements | 4,775.1 | 140.0 | 34.11× faster |
| isclose | 3 elements | 7,557.5 | 203.2 | 37.19× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 59,527.9 | 1,280.6 | 46.48× faster |
| Array protocol: repr | 3 int64 elements | 9,812.7 | 80.2 | 122.41× faster |
| 3D vector cross product | pre-existing rows | 9,347.9 | 71.2 | 131.26× faster |
| cross | 3 elements | 9,304.0 | 70.8 | 131.45× faster |
| coplanar | 4 points | 11,721.2 | 64.1 | 182.97× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 24,778.3 | 133.1 | 186.13× faster |
| coplanar | 1,024 points | 703,758.9 | 1,089.5 | 645.96× faster |
| get vector math | Python setting | — | 40.7 | — |
| set vector math | Python setting | — | 36.2 | — |
| vector math | Python setting | — | 743.3 | — |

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

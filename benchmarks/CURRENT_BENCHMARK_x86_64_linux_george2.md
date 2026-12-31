# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-30 17:58 MST on **george2**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4656/4936**
Output reuse at or above 2.0× NumPy: **854/1372**
Median nvarray vs NumPy: **2.94× faster** · Average nvarray vs NumPy: **4.55× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,824.2 | 57,297.6 | 1.92× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,150.4 | 57,216.2 | 1.90× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 396.4 | 722.2 | 1.82× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,227.3 | 269,018.7 | 1.80× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,029.7 | 268,436.0 | 1.80× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,186.7 | 266,554.3 | 1.80× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,704.7 | 266,672.3 | 1.79× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,227.7 | 16,462.2 | 1.78× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,389.6 | 50,519.2 | 1.78× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,419.0 | 50,300.2 | 1.77× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,226.5 | 16,283.5 | 1.76× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 387.7 | 680.5 | 1.76× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,222.6 | 35,481.4 | 1.75× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 92,837.8 | 162,800.8 | 1.75× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,545.7 | 72,442.6 | 1.74× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,083.7 | 268,949.3 | 1.73× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,477.5 | 19,826.8 | 1.73× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,454.7 | 268,382.0 | 1.73× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,858.8 | 35,917.2 | 1.72× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,658.9 | 16,535.2 | 1.71× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,610.0 | 19,657.8 | 1.69× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,789.4 | 16,562.2 | 1.69× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,585.6 | 35,977.8 | 1.67× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,421.6 | 36,859.8 | 1.64× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,614.8 | 33,200.2 | 1.61× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,968.6 | 35,238.0 | 1.60× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,626.0 | 37,650.4 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,564.4 | 37,550.4 | 1.59× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,129.0 | 34,890.6 | 1.58× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,559.2 | 36,821.0 | 1.56× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,189.8 | 32,970.8 | 1.56× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,514.6 | 36,468.4 | 1.55× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,499.0 | 32,680.0 | 1.52× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,636.0 | 32,585.0 | 1.51× slower |
| interp **NumPy wins** | 1,024 elements | 7,451.7 | 11,162.6 | 1.50× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,826.8 | 32,599.8 | 1.49× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,023.4 | 38,760.2 | 1.49× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 104,773.0 | 155,644.4 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,734.2 | 38,075.8 | 1.48× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,192.8 | 38,384.2 | 1.47× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,571.2 | 34,340.6 | 1.46× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,848.8 | 34,589.0 | 1.45× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,515.0 | 33,988.8 | 1.45× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,042.6 | 37,604.6 | 1.44× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,365.8 | 32,076.0 | 1.43× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,927.6 | 34,068.2 | 1.42× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,547.6 | 36,329.8 | 1.42× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,635.6 | 36,303.0 | 1.42× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,532.4 | 26,022.6 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,910.6 | 41,361.4 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,459.2 | 36,328.8 | 1.37× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,982.6 | 35,462.6 | 1.36× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,002.6 | 38,131.6 | 1.36× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 341,687.0 | 462,672.3 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,485.6 | 41,051.2 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,570.6 | 24,884.6 | 1.34× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,923.2 | 37,343.6 | 1.34× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,434.4 | 25,975.4 | 1.34× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 353,881.2 | 472,961.5 | 1.34× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,360.0 | 39,213.0 | 1.34× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 41,484.0 | 54,346.4 | 1.31× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,260.4 | 39,527.6 | 1.31× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,984.8 | 38,860.6 | 1.30× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,760.7 | 48,844.0 | 1.29× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,302.7 | 49,186.0 | 1.28× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,663.8 | 24,904.8 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,563.8 | 38,666.8 | 1.27× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,381.4 | 25,734.0 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,868.8 | 35,076.4 | 1.26× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,882.4 | 35,055.0 | 1.26× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.0 | 69.8 | 1.25× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 399,272.3 | 496,077.6 | 1.24× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,334.6 | 36,427.8 | 1.24× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,472.6 | 29,042.2 | 1.24× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 56.5 | 69.4 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,807.8 | 22,861.6 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,172.4 | 28,082.6 | 1.21× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,375.2 | 23,439.6 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,289.6 | 36,495.2 | 1.20× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 382,016.5 | 459,724.6 | 1.20× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,229.3 | 1,472.3 | 1.20× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,135.6 | 27,664.2 | 1.20× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,271.0 | 27,712.0 | 1.19× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,432.2 | 25,518.6 | 1.19× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,785.4 | 24,633.4 | 1.19× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,005.4 | 27,146.2 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,064.8 | 27,189.0 | 1.18× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,885.4 | 28,064.8 | 1.17× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,688.3 | 10,208.4 | 1.17× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,701.3 | 10,174.9 | 1.17× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,076.4 | 24,304.8 | 1.15× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,110.6 | 26,612.0 | 1.15× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,335.0 | 27,756.6 | 1.14× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,330.0 | 27,727.6 | 1.14× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,754.7 | 4,278.9 | 1.14× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,645.0 | 25,780.0 | 1.14× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,075.4 | 26,110.0 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,255.4 | 26,303.4 | 1.13× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,822.6 | 22,420.2 | 1.13× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,018.4 | 22,586.0 | 1.13× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,676.2 | 9,716.5 | 1.12× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,240.0 | 26,018.8 | 1.12× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,550.0 | 28,602.6 | 1.12× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,196.0 | 25,961.2 | 1.12× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,672.3 | 9,671.0 | 1.12× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,417.6 | 28,339.2 | 1.11× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,973.0 | 28,945.2 | 1.11× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,678.9 | 9,662.8 | 1.11× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,695.4 | 27,480.2 | 1.11× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,716.6 | 9,672.4 | 1.11× slower |
| squared length **NumPy wins** | 16,384 values, stepped bool | 5,841.9 | 6,475.0 | 1.11× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,983.8 | 6,624.4 | 1.11× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,496.6 | 71,294.6 | 1.11× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 51,899.2 | 57,041.4 | 1.10× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,875.4 | 26,230.4 | 1.10× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,639.8 | 22,504.4 | 1.09× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,333.2 | 28,690.8 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,636.1 | 3,961.2 | 1.09× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,594.4 | 7,171.6 | 1.09× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 696.7 | 757.3 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,676.6 | 22,466.8 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,384.0 | 31,926.0 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,333.2 | 46,960.4 | 1.08× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,814.8 | 25,745.2 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,810.2 | 32,196.2 | 1.08× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,524.5 | 2,722.4 | 1.08× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,513.0 | 7,023.3 | 1.08× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 676,924.0 | 729,912.9 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,153.2 | 35,710.2 | 1.08× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,040.3 | 6,504.2 | 1.08× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,501.6 | 6,988.7 | 1.07× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 671,020.1 | 720,949.3 | 1.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,560.4 | 69,310.0 | 1.07× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,528.0 | 31,694.6 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,358.8 | 31,493.2 | 1.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,397.4 | 27,242.6 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,041.2 | 34,368.8 | 1.07× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 739.9 | 792.8 | 1.07× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 538,000.2 | 576,390.7 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 52,451.6 | 56,148.0 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 737.2 | 789.0 | 1.07× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,616.3 | 7,079.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 83.2 | 89.0 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 704.4 | 752.7 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 704.1 | 751.7 | 1.07× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,979.5 | 17,053.5 | 1.07× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,691.9 | 10,343.1 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 83.4 | 88.8 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,789.8 | 27,435.2 | 1.06× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 66,874.2 | 71,137.4 | 1.06× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 68,544.6 | 72,911.6 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.8 | 787.5 | 1.06× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,933.4 | 24,375.4 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,670.2 | 27,264.4 | 1.06× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 536,179.5 | 569,418.2 | 1.06× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,321.0 | 64,044.8 | 1.06× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 65,205.6 | 69,210.0 | 1.06× slower |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,181.3 | 22,475.6 | 1.06× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 780.5 | 827.4 | 1.06× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,027.2 | 24,401.4 | 1.06× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 68,480.6 | 72,552.4 | 1.06× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 771.0 | 816.6 | 1.06× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,549.6 | 10,108.9 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 751,002.4 | 794,762.8 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,371.6 | 22,598.6 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,481.8 | 45,871.0 | 1.05× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,237.0 | 25,567.2 | 1.05× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 69,389.6 | 73,178.2 | 1.05× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,041.0 | 11,628.5 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 69,372.6 | 73,046.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 87.8 | 1.05× slower |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,170.7 | 22,270.0 | 1.05× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,159.3 | 8,579.2 | 1.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,771.6 | 30,247.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.2 | 88.4 | 1.05× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,435.6 | 24,563.8 | 1.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,871.0 | 27,089.6 | 1.05× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 837,874.6 | 876,948.6 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,747.4 | 24,848.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 48,085.4 | 50,304.8 | 1.05× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,426.2 | 45,425.6 | 1.05× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 513.5 | 537.1 | 1.05× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 539,810.2 | 564,498.3 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,070.6 | 34,569.0 | 1.05× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,808.6 | 48,902.8 | 1.04× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 843,176.5 | 880,396.8 | 1.04× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,068.8 | 11,553.1 | 1.04× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,305.2 | 30,575.4 | 1.04× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 544,293.9 | 567,344.5 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,446.5 | 17,141.5 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 774.4 | 806.5 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 789.4 | 820.8 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,016.6 | 21,813.2 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,713.8 | 55,726.8 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,649.2 | 30,714.2 | 1.04× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,248.5 | 6,471.0 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 47,039.0 | 48,705.2 | 1.04× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,044.3 | 11,431.5 | 1.04× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 4,080.4 | 4,220.6 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,392.2 | 34,519.8 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,876.2 | 46,370.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,912.0 | 76,289.7 | 1.03× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 773.2 | 797.3 | 1.03× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,674.3 | 8,942.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,553.7 | 76,822.7 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 47,896.0 | 49,322.6 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,441.4 | 30,309.4 | 1.03× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,246.4 | 11,572.2 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 51,026.8 | 52,479.6 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,314.7 | 75,318.0 | 1.03× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 165,503.0 | 169,875.4 | 1.03× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,934.7 | 7,117.5 | 1.03× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,708.0 | 8,933.6 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,498.3 | 75,365.0 | 1.03× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 52,663.4 | 53,992.0 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,035.8 | 25,659.6 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 759.1 | 777.9 | 1.02× slower |
| stack: rank 3, int64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 103,393.0 | 105,950.3 | 1.02× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 23,250.0 | 23,821.2 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,040.0 | 76,802.0 | 1.02× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 163,980.9 | 167,752.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,644.3 | 75,298.0 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 766.1 | 783.0 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 839,748.9 | 857,497.8 | 1.02× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,258.8 | 11,495.0 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 711.4 | 725.4 | 1.02× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,072.4 | 11,284.8 | 1.02× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,099.1 | 11,304.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,756.7 | 75,118.3 | 1.02× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,401.1 | 11,611.1 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 847,453.3 | 862,666.8 | 1.02× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,258.2 | 32,829.2 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 155,795.2 | 158,519.4 | 1.02× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,274.7 | 11,464.1 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 5,689.9 | 5,782.4 | 1.02× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,793.2 | 8,935.2 | 1.02× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 47,744.4 | 48,507.2 | 1.02× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,023.0 | 40,656.0 | 1.02× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,248.8 | 11,423.2 | 1.02× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,777.7 | 40,391.0 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 786.8 | 798.1 | 1.01× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,394.1 | 11,554.1 | 1.01× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,417.0 | 83,555.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,229.3 | 75,247.3 | 1.01× slower |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,173.7 | 22,477.5 | 1.01× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 242,540.0 | 245,755.4 | 1.01× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 239,571.2 | 242,640.4 | 1.01× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,126.4 | 11,265.5 | 1.01× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 756,114.4 | 765,531.2 | 1.01× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,810.8 | 8,919.6 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 51,335.6 | 51,953.4 | 1.01× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 122,042.1 | 123,503.2 | 1.01× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,980.1 | 11,106.4 | 1.01× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,682.8 | 8,781.4 | 1.01× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,374.3 | 11,496.1 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 55,203.0 | 55,787.0 | 1.01× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 515.1 | 520.3 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 172,466.1 | 174,174.8 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,583.9 | 14,719.4 | 1.01× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,914.2 | 16,055.4 | 1.01× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 724,094.2 | 730,053.4 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,266.8 | 11,350.0 | 1.01× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,298.9 | 3,316.4 | 1.01× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,662.0 | 39,870.0 | 1.01× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 782,010.4 | 786,090.3 | 1.01× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,246.7 | 11,302.1 | 1.00× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 53,749.0 | 54,007.0 | 1.00× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 772.6 | 776.0 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,959.8 | 33,102.6 | 1.00× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,377.8 | 11,424.3 | 1.00× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,184.3 | 82,516.0 | 1.00× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,962.0 | 40,100.0 | 1.00× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 163,936.2 | 164,493.8 | 1.00× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,229.3 | 40,357.7 | 1.00× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,699.7 | 8,725.0 | 1.00× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 48,496.0 | 48,627.3 | 1.00× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 165,148.0 | 165,511.4 | 1.00× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 60,522.6 | 60,596.6 | 1.00× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,116.4 | 11,126.5 | 1.00× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,082.3 | 40,089.3 | 1.00× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,433.0 | 11,432.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 57.3 | 57.3 | 1.00× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,970.0 | 10,951.3 | 1.00× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 11,296.3 | 11,276.0 | 1.00× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 99,891.7 | 99,634.0 | 1.00× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 122,862.6 | 122,536.7 | 1.00× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 162,744.1 | 162,123.6 | 1.00× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,568.7 | 11,523.7 | 1.00× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 180,562.8 | 179,857.1 | 1.00× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 700.9 | 697.9 | 1.00× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 122,870.8 | 122,266.6 | 1.00× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,848.8 | 61,520.8 | 1.01× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,177.3 | 39,949.3 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,253.3 | 4,226.1 | 1.01× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 122,603.2 | 121,714.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.5 | 52.1 | 1.01× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 123,874.9 | 122,931.7 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,265.3 | 4,231.6 | 1.01× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 165,665.3 | 164,338.1 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 60,623.6 | 60,136.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 171,406.5 | 170,010.2 | 1.01× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 736.8 | 730.8 | 1.01× faster |
| tan | 1,024 elements | 8,629.4 | 8,549.8 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 123,302.1 | 122,097.2 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 60,276.0 | 59,667.6 | 1.01× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 164,504.4 | 162,813.2 | 1.01× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 71,311.3 | 70,542.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 36,962.5 | 36,558.0 | 1.01× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 83,545.7 | 82,617.3 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 180,215.8 | 178,131.3 | 1.01× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,827.3 | 14,646.8 | 1.01× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 761.8 | 752.1 | 1.01× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,363,212.8 | 1,345,850.8 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 179,781.2 | 177,413.7 | 1.01× faster |
| Contour: column slice add | 10,000 × 2, float64 | 3,735.6 | 3,683.6 | 1.01× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,183.8 | 60,329.8 | 1.01× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 164,472.0 | 162,158.9 | 1.01× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 62,064.6 | 61,187.2 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,112.4 | 10,954.2 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 24,996.4 | 24,640.0 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 169,937.2 | 167,503.7 | 1.01× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,939.3 | 48,201.3 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,951.8 | 10,780.8 | 1.02× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 80,337.5 | 79,064.3 | 1.02× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 61,300.2 | 60,326.4 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,077.7 | 10,901.3 | 1.02× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 123,936.1 | 121,917.6 | 1.02× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,972.0 | 81,611.0 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,900.5 | 14,654.7 | 1.02× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 162,836.6 | 160,120.8 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,673.6 | 11,476.9 | 1.02× faster |
| Contour: read-only buffer | 36 × 2, float64 | 510.1 | 501.5 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 72,008.7 | 70,750.7 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,014.0 | 114,964.2 | 1.02× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 64,777.3 | 63,640.3 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 773.4 | 759.5 | 1.02× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 711.0 | 698.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,540.0 | 32,928.0 | 1.02× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 64,643.0 | 63,457.7 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,089.3 | 40,320.0 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,030.5 | 12,782.8 | 1.02× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,884.7 | 40,076.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 702.7 | 688.6 | 1.02× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 182,514.9 | 178,819.8 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,045.8 | 12,779.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,596.5 | 45,635.0 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,067.7 | 12,790.4 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,524.0 | 23,022.0 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,057.2 | 12,778.4 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,611.3 | 7,446.9 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 712.0 | 696.4 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,937.6 | 24,379.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,380.0 | 36,535.5 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 123,663.9 | 120,867.8 | 1.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 168,285.9 | 164,479.6 | 1.02× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 64,904.0 | 63,430.3 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 117,680.2 | 115,007.8 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,941.3 | 24,370.0 | 1.02× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 172,184.5 | 168,214.6 | 1.02× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 64,918.3 | 63,391.0 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 118,141.2 | 115,358.6 | 1.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,107.0 | 62,594.0 | 1.02× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,522.0 | 7,344.1 | 1.02× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 48,424.3 | 47,260.7 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,179.4 | 32,365.4 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 749.3 | 730.8 | 1.03× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,157.7 | 9,903.9 | 1.03× faster |
| sinh | 1,024 elements | 12,709.2 | 12,389.4 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 182,848.3 | 177,977.8 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,700.5 | 23,066.5 | 1.03× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,450.3 | 3,357.9 | 1.03× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,877.5 | 14,476.2 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,046.4 | 14,634.3 | 1.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,714.7 | 62,928.7 | 1.03× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,030.7 | 14,605.4 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,599.2 | 11,270.5 | 1.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,520.7 | 48,093.0 | 1.03× faster |
| arctan2 | 1,024 elements | 16,695.6 | 16,213.1 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 9,886.6 | 9,600.6 | 1.03× faster |
| arcsinh | 1,024 elements | 15,965.2 | 15,499.6 | 1.03× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,447.7 | 63,532.7 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 291,451.6 | 282,920.8 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 122,909.1 | 119,251.6 | 1.03× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 15,062.9 | 14,612.7 | 1.03× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,298.0 | 9,019.3 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,994.5 | 45,568.5 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 13,254.2 | 12,847.3 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 19,557.0 | 18,954.2 | 1.03× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,357,578.4 | 1,314,929.4 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 126,698.0 | 122,655.5 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,936.0 | 16,393.4 | 1.03× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,491.5 | 1,443.1 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,921.3 | 24,110.4 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,602.5 | 18,959.5 | 1.03× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 51,593.3 | 49,875.7 | 1.03× faster |
| pow | 1,024 elements | 16,639.7 | 16,081.3 | 1.03× faster |
| power | 1,024 elements | 16,634.1 | 16,075.0 | 1.03× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,377.7 | 9,059.2 | 1.04× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,736.0 | 14,229.1 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 116,872.8 | 112,783.8 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 117,358.6 | 113,246.8 | 1.04× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,250.8 | 1,206.4 | 1.04× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 778.0 | 750.3 | 1.04× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,998.7 | 12,528.3 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 14,425.8 | 13,903.7 | 1.04× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 109,584.0 | 105,553.7 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,014.3 | 12,535.3 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,881.8 | 120,258.0 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 118,499.6 | 114,054.6 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,174.9 | 9,792.8 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,808.5 | 14,250.3 | 1.04× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 14,535.4 | 13,981.6 | 1.04× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,023.1 | 12,525.2 | 1.04× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,829.7 | 11,375.1 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,892.1 | 14,318.8 | 1.04× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,022.8 | 12,519.3 | 1.04× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,062.4 | 14,476.6 | 1.04× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 65,495.7 | 62,932.7 | 1.04× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 14,936.9 | 14,336.9 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,396.2 | 120,313.6 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 65,437.7 | 62,777.3 | 1.04× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,943.3 | 14,332.9 | 1.04× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,989.4 | 14,369.7 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,057.4 | 14,432.6 | 1.04× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,041.1 | 14,415.7 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,718.2 | 14,104.5 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,496.4 | 120,040.8 | 1.05× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,680.3 | 10,207.1 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,895.3 | 14,231.4 | 1.05× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 171,396.5 | 163,722.1 | 1.05× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,119.2 | 12,524.8 | 1.05× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,384,968.4 | 1,322,084.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,851.7 | 14,175.6 | 1.05× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,255.4 | 80,412.3 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,200.6 | 12,596.6 | 1.05× faster |
| ravel multi index | 3 elements | 1,003.3 | 957.3 | 1.05× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,117.2 | 12,512.4 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,391,502.6 | 1,327,088.4 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,538.0 | 20,528.5 | 1.05× faster |
| Contour: read-only buffer | 12 × 2, float64 | 513.2 | 488.8 | 1.05× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,788.5 | 9,319.7 | 1.05× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,814.1 | 10,295.6 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 134,554.4 | 128,054.4 | 1.05× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,870.1 | 10,340.2 | 1.05× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,991.3 | 14,259.7 | 1.05× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 65,995.3 | 62,773.0 | 1.05× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 706.2 | 671.6 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,901.6 | 121,594.8 | 1.05× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,364,558.8 | 1,296,414.4 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,890.8 | 14,144.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,530.2 | 119,176.6 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 780.5 | 740.8 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,273.3 | 62,904.0 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,803.2 | 14,048.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 108,669.3 | 103,120.3 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,079.5 | 10,512.2 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,766.0 | 61,355.0 | 1.06× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,061.6 | 1,003.7 | 1.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,202.3 | 61,641.3 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,069.5 | 18,970.0 | 1.06× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 126,064.6 | 119,120.6 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 126,757.0 | 119,714.6 | 1.06× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,607.6 | 9,063.5 | 1.06× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 30,164.6 | 28,450.8 | 1.06× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,249.4 | 21,927.3 | 1.06× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,383,379.8 | 1,304,140.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,664.7 | 29,844.7 | 1.06× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,628.7 | 61,806.7 | 1.06× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 126,994.4 | 119,497.5 | 1.06× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 503.6 | 473.8 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,052.5 | 17,910.0 | 1.06× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,350.2 | 21,949.7 | 1.06× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,181.1 | 36,828.7 | 1.06× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,448.9 | 16,390.1 | 1.06× faster |
| sin | 1,024 elements | 6,805.6 | 6,387.0 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 29,497.5 | 27,662.5 | 1.07× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,831.5 | 8,279.7 | 1.07× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,106,259.0 | 1,037,094.6 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,049.8 | 118,972.8 | 1.07× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 14,967.0 | 13,993.0 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,811.0 | 8,232.9 | 1.07× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,735.2 | 10,017.9 | 1.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,314.6 | 21,747.6 | 1.07× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,034.0 | 9,357.4 | 1.07× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,127.4 | 9,441.5 | 1.07× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,687.0 | 9,030.6 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 14,930.3 | 13,910.2 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,970.9 | 14,871.7 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,702.3 | 29,513.0 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,839.0 | 15,669.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,992.0 | 24,178.2 | 1.08× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,713.7 | 9,033.3 | 1.08× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 15,039.6 | 13,968.8 | 1.08× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 723.7 | 672.2 | 1.08× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,817.5 | 8,187.9 | 1.08× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,045.4 | 9,327.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 82,523.7 | 76,613.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 14,576.7 | 13,522.0 | 1.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,304.0 | 20,688.5 | 1.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,116,658.2 | 1,034,827.8 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 29,885.5 | 27,683.5 | 1.08× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 89,362.7 | 82,771.0 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 759.9 | 703.2 | 1.08× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 15,085.3 | 13,957.4 | 1.08× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,122,485.0 | 1,038,468.4 | 1.08× faster |
| Contour: minimum identical | 16,384 elements | 5,032.1 | 4,652.4 | 1.08× faster |
| cos | 1,024 elements | 6,747.0 | 6,237.3 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,360.5 | 17,890.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,001.5 | 17,535.0 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,018.7 | 8,315.2 | 1.08× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 33,122.7 | 30,538.3 | 1.08× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,174.5 | 9,378.9 | 1.08× faster |
| log1p | 1,024 elements | 7,369.0 | 6,791.6 | 1.09× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,770.7 | 89,111.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 33,307.7 | 30,656.3 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,266.5 | 17,722.0 | 1.09× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,869.4 | 9,077.9 | 1.09× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,794.1 | 4,406.4 | 1.09× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,150.9 | 9,324.5 | 1.09× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 90,457.3 | 83,011.3 | 1.09× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,140,258.6 | 1,046,174.6 | 1.09× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,882.9 | 9,059.6 | 1.09× faster |
| bincount | 1,024 elements | 1,321.1 | 1,211.0 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,250.1 | 15,805.6 | 1.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,610.6 | 21,610.7 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,600.0 | 17,929.0 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 4,005.5 | 3,659.2 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,686.5 | 1,540.5 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 762.5 | 696.4 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 222.4 | 203.1 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 83,284.7 | 75,981.7 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,705.0 | 17,970.5 | 1.10× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 769.6 | 701.5 | 1.10× faster |
| log10 | 1,024 elements | 10,031.3 | 9,134.2 | 1.10× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,473.4 | 24,091.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,464.1 | 15,884.3 | 1.10× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,933.9 | 10,837.3 | 1.10× faster |
| arcsin | 1,024 elements | 6,458.3 | 5,858.2 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,315.0 | 15,694.5 | 1.10× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,668.9 | 28,687.3 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,456.5 | 1,319.0 | 1.10× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 763.0 | 690.9 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,966.6 | 66,888.8 | 1.11× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,668.3 | 4,217.7 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,535.7 | 3,191.4 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,542.7 | 67,231.7 | 1.11× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,906.9 | 20,655.5 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,551.3 | 3,201.1 | 1.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,207.0 | 19,111.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 98,445.7 | 88,676.7 | 1.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,270.3 | 29,067.7 | 1.11× faster |
| arctan | 1,024 elements | 6,770.4 | 6,098.3 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 13,056.7 | 11,749.2 | 1.11× faster |
| Arguments: tobytes order | 512 × 3, float64 | 938.6 | 844.0 | 1.11× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,961.5 | 16,144.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 125.7 | 1.11× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,393.6 | 9,327.6 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,177,755.4 | 1,056,807.4 | 1.11× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 25,171.5 | 22,580.1 | 1.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,135.0 | 22,542.7 | 1.11× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 35,321.7 | 31,651.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 856.5 | 767.0 | 1.12× faster |
| Array method: tolist | 3 elements | 130.5 | 116.8 | 1.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,679.0 | 19,395.5 | 1.12× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,474.1 | 1,318.4 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,031.4 | 24,173.8 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,471.1 | 20,950.7 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 835.7 | 745.8 | 1.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 24,379.3 | 21,722.3 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 270.3 | 240.6 | 1.12× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 9,225.1 | 8,203.6 | 1.12× faster |
| expm1 | 1,024 elements | 5,950.4 | 5,291.5 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 25,930.1 | 23,036.3 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.3 | 115.6 | 1.13× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,432.0 | 3,045.1 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,749.0 | 2,435.3 | 1.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,894.7 | 22,923.3 | 1.13× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 542,417.0 | 479,913.6 | 1.13× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 837.8 | 740.9 | 1.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,914.0 | 22,882.3 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 24,922.3 | 22,006.7 | 1.13× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 130,114.6 | 114,852.8 | 1.13× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,933.9 | 9,639.4 | 1.13× faster |
| Contour: minimum identical | 10,000 elements | 3,008.3 | 2,650.3 | 1.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 354.0 | 311.3 | 1.14× faster |
| in-place power | 1,024 elements | 787.0 | 692.0 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 729.1 | 640.2 | 1.14× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,758.3 | 9,444.6 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,218,414.4 | 1,069,609.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 236.9 | 207.9 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,509.9 | 20,624.5 | 1.14× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 26,231.7 | 23,001.7 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 143.8 | 126.0 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.4 | 125.4 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 827.7 | 722.4 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 18,548.5 | 16,180.0 | 1.15× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,052.0 | 21,843.0 | 1.15× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,608.9 | 3,145.1 | 1.15× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,220,682.2 | 1,062,847.4 | 1.15× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,993.9 | 23,493.7 | 1.15× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,287.9 | 22,866.8 | 1.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,069.0 | 929.5 | 1.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,026.3 | 21,755.7 | 1.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,951.6 | 19,946.2 | 1.15× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 15,931.5 | 13,841.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 133.6 | 116.1 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,222.1 | 1,929.9 | 1.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,199,035.0 | 1,041,190.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.7 | 153.1 | 1.15× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,253.0 | 1,082.0 | 1.16× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,240.6 | 1,934.7 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 23,547.7 | 20,331.7 | 1.16× faster |
| log | 1,024 elements | 6,405.3 | 5,521.4 | 1.16× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 604,630.6 | 521,128.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 14,204.9 | 12,231.9 | 1.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,541.3 | 21,989.7 | 1.16× faster |
| Array method: reshape | 1,024 elements | 208.9 | 179.6 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 984.0 | 843.5 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,773.3 | 2,376.6 | 1.17× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 605,951.6 | 519,019.2 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 280.0 | 239.8 | 1.17× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,762.4 | 11,772.0 | 1.17× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,759.7 | 11,768.4 | 1.17× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 752.4 | 643.2 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 25,943.0 | 22,176.0 | 1.17× faster |
| arccos | 1,024 elements | 7,284.8 | 6,221.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,893.7 | 22,091.7 | 1.17× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,049.7 | 23,907.0 | 1.17× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 831.0 | 708.3 | 1.17× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,027.5 | 11,942.5 | 1.17× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,577.9 | 11,552.2 | 1.18× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,036.8 | 60,413.8 | 1.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,446.7 | 20,790.7 | 1.18× faster |
| Array method: transpose | 3 elements | 243.4 | 207.0 | 1.18× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,269.2 | 59,709.6 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,267.3 | 21,452.7 | 1.18× faster |
| take | 1,024 elements | 2,348.3 | 1,993.0 | 1.18× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 162,227.4 | 137,427.8 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 26,363.7 | 22,299.7 | 1.18× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 934.5 | 790.0 | 1.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,231.4 | 2,730.2 | 1.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,749.1 | 2,322.2 | 1.18× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,398.3 | 2,867.1 | 1.19× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,210.8 | 11,982.7 | 1.19× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,277.2 | 1,920.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,409.7 | 21,422.7 | 1.19× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,447.2 | 18,080.3 | 1.19× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,652.8 | 6,449.6 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,734.6 | 11,534.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,941.5 | 12,545.1 | 1.19× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,253.8 | 11,966.6 | 1.19× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,350.0 | 48,145.3 | 1.19× faster |
| Array method: tobytes | 3 elements | 109.6 | 92.0 | 1.19× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,346.8 | 1,968.3 | 1.19× faster |
| Contour: minimum identical | 4,096 elements | 1,288.5 | 1,080.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,976.9 | 12,540.3 | 1.19× faster |
| Array method: ravel | 1,024 elements | 142.2 | 119.0 | 1.20× faster |
| Array method: ravel | 3 elements | 141.9 | 118.7 | 1.20× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,348.2 | 1,964.3 | 1.20× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,151.9 | 12,656.8 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,065.8 | 14,242.5 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,597.1 | 13,851.1 | 1.20× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,281.5 | 8,573.6 | 1.20× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,010.7 | 28,357.6 | 1.20× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,966.6 | 11,644.5 | 1.20× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,309.0 | 1,923.5 | 1.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,088.9 | 8,393.6 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 922.0 | 767.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 26,149.7 | 21,751.7 | 1.20× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,675.2 | 1,393.3 | 1.20× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,156.4 | 8,443.5 | 1.20× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,390.8 | 12,775.8 | 1.20× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,124.5 | 11,721.5 | 1.21× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,750.2 | 6,428.6 | 1.21× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,274.0 | 8,520.6 | 1.21× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,075.3 | 8,349.6 | 1.21× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,156.5 | 11,731.1 | 1.21× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,132.9 | 8,389.9 | 1.21× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 576,810.6 | 477,468.8 | 1.21× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,358.3 | 47,380.0 | 1.21× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,136.2 | 29,001.4 | 1.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 24,273.3 | 20,034.0 | 1.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,224.6 | 11,732.6 | 1.21× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 692.2 | 570.8 | 1.21× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,594.2 | 1,312.9 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 435.1 | 357.8 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 954.0 | 784.5 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 26,013.3 | 21,377.7 | 1.22× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,552.0 | 11,956.9 | 1.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,012.4 | 11,512.4 | 1.22× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,861.5 | 6,456.1 | 1.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,231.9 | 11,682.6 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 72,992.3 | 59,915.3 | 1.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,216.4 | 8,369.9 | 1.22× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 20,125.7 | 16,453.6 | 1.22× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,173.1 | 11,584.6 | 1.22× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 588,947.0 | 481,320.0 | 1.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,414.0 | 2,788.6 | 1.22× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 18,780.3 | 15,336.8 | 1.22× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,902.9 | 8,900.5 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,117.8 | 9,879.6 | 1.23× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,011.6 | 9,782.2 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,031.7 | 59,476.0 | 1.23× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,482.6 | 11,767.5 | 1.23× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 743.1 | 603.4 | 1.23× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,295.8 | 6,733.9 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,060.7 | 13,834.0 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 56,974.7 | 46,178.7 | 1.23× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,196.7 | 10,679.5 | 1.24× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,459.1 | 11,687.6 | 1.24× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,162.3 | 46,172.7 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,751.8 | 3,030.4 | 1.24× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,073.5 | 10,539.9 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,253.4 | 9,869.6 | 1.24× faster |
| searchsorted | 1,024 elements | 13,738.4 | 11,064.5 | 1.24× faster |
| Arguments: identity dtype | 512 × 512, int64 | 47,229.9 | 37,990.9 | 1.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,998.9 | 9,644.7 | 1.24× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,732.1 | 11,840.0 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,498.6 | 8,433.4 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 812.0 | 1.25× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,364.3 | 6,715.7 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 834.0 | 669.0 | 1.25× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,367.8 | 6,712.0 | 1.25× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,754.4 | 11,833.0 | 1.25× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 217,911.2 | 174,695.9 | 1.25× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 591,320.0 | 473,942.8 | 1.25× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,789.0 | 8,632.6 | 1.25× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,397.5 | 6,713.7 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 948.5 | 758.0 | 1.25× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,390.6 | 11,496.0 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,019.5 | 52,576.9 | 1.26× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,635.5 | 8,466.2 | 1.26× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 730.7 | 581.4 | 1.26× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,004.3 | 9,522.4 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 922.5 | 731.0 | 1.26× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,769.7 | 3,777.3 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,410.1 | 8,234.3 | 1.26× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,757.4 | 6,125.4 | 1.27× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,332.0 | 16,049.9 | 1.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,141.8 | 29,313.0 | 1.27× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,721.6 | 8,460.5 | 1.27× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,728.3 | 6,094.5 | 1.27× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 744.1 | 586.6 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,415.5 | 9,777.1 | 1.27× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,553.4 | 16,177.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,380.7 | 8,170.3 | 1.27× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,990.9 | 9,435.7 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,515.5 | 8,272.9 | 1.27× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,712.7 | 3,706.8 | 1.27× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,788.3 | 2,978.7 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,441.1 | 9,781.2 | 1.27× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 23,764.8 | 18,682.8 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,430.6 | 8,198.5 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,622.5 | 1,275.0 | 1.27× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,671.8 | 8,380.9 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 3,164.5 | 2,481.2 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,672.5 | 6,012.7 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,164.7 | 2,478.1 | 1.28× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 742.0 | 580.8 | 1.28× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,817.8 | 8,464.1 | 1.28× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 529,390.2 | 413,968.6 | 1.28× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,628.4 | 10,655.7 | 1.28× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,704.9 | 6,022.7 | 1.28× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 5,201.5 | 4,062.4 | 1.28× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,140.0 | 5,569.5 | 1.28× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,834.5 | 13,905.4 | 1.28× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 213,961.0 | 165,766.7 | 1.29× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,540.9 | 16,651.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,453.0 | 19,626.7 | 1.30× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 543,995.4 | 418,331.8 | 1.30× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 206,051.0 | 158,308.0 | 1.30× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 223,252.1 | 171,394.7 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,011.5 | 9,217.5 | 1.30× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,550.6 | 9,629.9 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,942.9 | 6,858.0 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,339.8 | 9,458.5 | 1.30× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,880.0 | 1,439.4 | 1.31× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 213,151.7 | 162,816.0 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,079.5 | 9,226.0 | 1.31× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 221,276.6 | 168,920.6 | 1.31× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,172.0 | 1,656.4 | 1.31× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,692.2 | 2,049.3 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 758.7 | 577.5 | 1.31× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 270.4 | 205.6 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.8 | 121.6 | 1.32× faster |
| Arguments: ravel multi index modes | 8 elements | 976.4 | 742.1 | 1.32× faster |
| Arguments: empty dtype | 8 × 3, int64 | 267.8 | 203.5 | 1.32× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,422.3 | 10,958.0 | 1.32× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,424.2 | 10,948.4 | 1.32× faster |
| Array method: reshape | 3 elements | 208.7 | 158.4 | 1.32× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,764.7 | 10,444.0 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,584.5 | 8,787.3 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,104.0 | 1,595.0 | 1.32× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 11,150.2 | 8,451.2 | 1.32× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 223,005.2 | 168,970.7 | 1.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 549,162.2 | 415,465.6 | 1.32× faster |
| Arguments: bincount minlength | 512 elements | 940.3 | 709.1 | 1.33× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 51,100.1 | 38,527.5 | 1.33× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 69,505.0 | 52,394.6 | 1.33× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 207,770.3 | 156,471.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,229.3 | 56,571.7 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,206.7 | 2,411.0 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,021.0 | 6,029.1 | 1.33× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 77,133.3 | 57,936.7 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 19,509.5 | 14,623.0 | 1.33× faster |
| sqrt | 1,024 elements | 1,181.4 | 885.0 | 1.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,584.9 | 7,923.7 | 1.34× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,207.6 | 6,135.7 | 1.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,508.1 | 7,854.5 | 1.34× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,525.3 | 4,876.7 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,400.6 | 7,019.1 | 1.34× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,009.3 | 55,979.7 | 1.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,239.2 | 6,888.9 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,076.4 | 2,292.7 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,159.5 | 2,354.4 | 1.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,313.0 | 55,350.3 | 1.34× faster |
| Array method: totuples | 1,024 × 3 float64 | 74,101.3 | 55,138.2 | 1.34× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,930.8 | 8,129.9 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,139.4 | 2,331.3 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 149.6 | 111.1 | 1.35× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,306.7 | 52,171.0 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,991.0 | 51,894.7 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 70,029.3 | 51,886.3 | 1.35× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,011.1 | 7,415.2 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 9,004.5 | 6,665.9 | 1.35× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,830.3 | 51,629.0 | 1.35× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,275.7 | 16,459.0 | 1.35× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,814.5 | 7,989.0 | 1.35× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 72,812.4 | 53,689.6 | 1.36× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 4,350.5 | 3,202.1 | 1.36× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,594.5 | 4,837.1 | 1.36× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,582.1 | 2,622.8 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,827.2 | 7,924.4 | 1.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 20,085.0 | 14,698.5 | 1.37× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 434.4 | 317.6 | 1.37× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 554,448.2 | 404,180.2 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 948.0 | 691.0 | 1.37× faster |
| log2 | 1,024 elements | 6,908.5 | 5,032.3 | 1.37× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,039.6 | 757.1 | 1.37× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,993.0 | 8,004.9 | 1.37× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 679.1 | 494.4 | 1.37× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,314.5 | 51,886.8 | 1.37× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,770.0 | 7,832.2 | 1.38× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 622.6 | 452.0 | 1.38× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,058.4 | 768.2 | 1.38× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,184.4 | 6,658.1 | 1.38× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,059.9 | 767.1 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,371.6 | 1,714.7 | 1.38× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,023.9 | 16,644.7 | 1.38× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,640.3 | 7,682.1 | 1.39× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,898.2 | 9,311.9 | 1.39× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,582.3 | 7,639.7 | 1.39× faster |
| Array method: astype | 1,024 elements | 798.1 | 576.1 | 1.39× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,654.1 | 6,965.0 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,057.9 | 762.2 | 1.39× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.1 | 791.6 | 1.39× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,697.5 | 4,816.3 | 1.39× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,883.0 | 1,354.0 | 1.39× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,326.7 | 15,988.7 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,743.6 | 7,673.5 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,326.3 | 2,375.1 | 1.40× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,893.9 | 9,206.2 | 1.40× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 735.0 | 524.7 | 1.40× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 735.2 | 524.7 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,403.7 | 3,851.6 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,725.6 | 1,228.1 | 1.41× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 669.3 | 476.0 | 1.41× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.4 | 526.2 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,397.9 | 3,830.4 | 1.41× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 740.5 | 525.3 | 1.41× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 740.1 | 524.5 | 1.41× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,564.0 | 7,478.7 | 1.41× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,313.4 | 10,837.9 | 1.41× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 697.5 | 493.4 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,403.6 | 2,405.7 | 1.41× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,037.1 | 732.9 | 1.41× faster |
| where(condition): 1d | 8 elements | 376.8 | 266.1 | 1.42× faster |
| float64 | scalar 3 | 130.5 | 92.2 | 1.42× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,269.6 | 10,752.4 | 1.42× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,561.7 | 4,619.3 | 1.42× faster |
| float64 | scalar 1,024 | 131.2 | 92.4 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,356.3 | 2,360.7 | 1.42× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,239.2 | 1,574.8 | 1.42× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 745.3 | 524.1 | 1.42× faster |
| zeros | 1,024 elements | 274.5 | 192.1 | 1.43× faster |
| hypot | 1,024 elements | 9,700.4 | 6,783.5 | 1.43× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,794.0 | 4,748.7 | 1.43× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,200.8 | 109,061.8 | 1.43× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 26,288.3 | 18,333.5 | 1.43× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,016.0 | 706.4 | 1.44× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,066.3 | 741.2 | 1.44× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,258.6 | 108,486.3 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 347.2 | 240.5 | 1.44× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,353.5 | 3,698.2 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,054.2 | 727.8 | 1.45× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 761.6 | 525.5 | 1.45× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,472.1 | 5,838.8 | 1.45× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,336.0 | 13,994.8 | 1.45× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,106.7 | 7,633.3 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,294.3 | 889.4 | 1.46× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,014.8 | 696.5 | 1.46× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 858,965.6 | 588,685.4 | 1.46× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,395.4 | 952.5 | 1.46× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,423.1 | 970.8 | 1.47× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,079.6 | 736.3 | 1.47× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,381.2 | 13,896.2 | 1.47× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,380.9 | 5,713.3 | 1.47× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,007.1 | 686.5 | 1.47× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,572.2 | 5,837.1 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,027.4 | 6,143.4 | 1.47× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,445.1 | 5,740.4 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,205.1 | 2,855.9 | 1.47× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,257.0 | 3,569.2 | 1.47× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,587.0 | 4,470.8 | 1.47× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 882.1 | 598.6 | 1.47× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 590.9 | 400.8 | 1.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,192.9 | 5,551.3 | 1.48× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 329.6 | 223.2 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,154.1 | 2,806.5 | 1.48× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 80,263.0 | 54,120.7 | 1.48× faster |
| integer power | 1,024 elements, int64 | 2,401.5 | 1,617.8 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,077.4 | 6,114.0 | 1.48× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,495.1 | 13,795.2 | 1.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,379.0 | 4,291.3 | 1.49× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,687.7 | 1,134.2 | 1.49× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,787.4 | 3,216.0 | 1.49× faster |
| integer pow | 1,024 elements, int64 | 2,405.0 | 1,615.3 | 1.49× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,637.6 | 13,841.1 | 1.49× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,852.6 | 8,613.5 | 1.49× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 795.5 | 532.0 | 1.50× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,009.4 | 674.9 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,079.8 | 6,068.6 | 1.50× faster |
| sqrt out **Below 2.0×** | 512 elements | 796.1 | 531.9 | 1.50× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 663.3 | 442.6 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,683.5 | 1,122.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,234.3 | 6,132.4 | 1.51× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,409.8 | 935.8 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,369.1 | 6,216.5 | 1.51× faster |
| integer operator.power | 1,024 elements, int64 | 2,421.5 | 1,606.4 | 1.51× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,004.1 | 665.0 | 1.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,216.2 | 5,439.9 | 1.51× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 668.7 | 442.4 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,086.6 | 6,010.8 | 1.51× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 715.5 | 473.3 | 1.51× faster |
| integer pow | 3 elements, int64 | 364.3 | 240.8 | 1.51× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,373.2 | 907.1 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 908.4 | 599.6 | 1.51× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,685,425.2 | 7,046,811.2 | 1.52× faster |
| arange: bool | 1 elements | 318.3 | 209.9 | 1.52× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,581.0 | 54,394.0 | 1.52× faster |
| Arguments: empty dtype | 512 × 3, int64 | 327.0 | 215.3 | 1.52× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,482.0 | 975.5 | 1.52× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 719.3 | 473.4 | 1.52× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,038.3 | 683.3 | 1.52× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 719.9 | 473.7 | 1.52× faster |
| unique | 1,024 elements | 10,948.0 | 7,195.4 | 1.52× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,375.4 | 12,733.1 | 1.52× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 720.9 | 473.6 | 1.52× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,396.0 | 12,735.0 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,136.4 | 5,995.9 | 1.52× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,646.0 | 3,048.3 | 1.52× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 859.4 | 562.9 | 1.53× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 373,733.6 | 244,602.7 | 1.53× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 724.2 | 473.4 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,167.3 | 5,990.4 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 864.9 | 564.5 | 1.53× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,677.2 | 3,051.2 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,187,894.6 | 3,382,555.8 | 1.53× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 910.2 | 593.4 | 1.53× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,722.3 | 3,078.7 | 1.53× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,628.4 | 1,713.4 | 1.53× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 78,204.7 | 50,953.7 | 1.53× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,680.5 | 3,049.5 | 1.53× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 165,955.8 | 108,046.3 | 1.54× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 868.2 | 564.9 | 1.54× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 727.5 | 473.2 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 668.0 | 434.3 | 1.54× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 760.4 | 493.8 | 1.54× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 378,307.5 | 245,567.3 | 1.54× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 527.8 | 342.5 | 1.54× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,735.9 | 68,618.0 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 892.0 | 578.9 | 1.54× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,506.1 | 5,519.1 | 1.54× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 570.1 | 369.8 | 1.54× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 763.6 | 494.9 | 1.54× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,983.1 | 2,579.5 | 1.54× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 765.1 | 495.2 | 1.54× faster |
| fmin | 1,024 elements | 832.1 | 538.6 | 1.55× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.9 | 970.7 | 1.55× faster |
| true divide | 1,024 elements | 990.6 | 641.1 | 1.55× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,759.3 | 3,077.2 | 1.55× faster |
| fmax | 1,024 elements | 820.3 | 530.0 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,432.0 | 925.0 | 1.55× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,996.3 | 2,579.1 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,032.6 | 1,956.7 | 1.55× faster |
| divide | 1,024 elements | 996.0 | 642.6 | 1.55× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,048.8 | 676.5 | 1.55× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,776.7 | 3,080.9 | 1.55× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 733.5 | 472.9 | 1.55× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,283.4 | 827.5 | 1.55× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 873.0 | 562.5 | 1.55× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 65,689.9 | 42,294.2 | 1.55× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 521.8 | 335.8 | 1.55× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 492.5 | 316.9 | 1.55× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,631.0 | 2,336.0 | 1.55× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 898.8 | 577.7 | 1.56× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 768.0 | 493.6 | 1.56× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,788.2 | 3,073.0 | 1.56× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 508.5 | 326.3 | 1.56× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 396,919.0 | 254,601.4 | 1.56× faster |
| arange: bool | 2 elements | 327.4 | 210.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,133.8 | 2,006.2 | 1.56× faster |
| signbit | 1,024 elements | 582.4 | 372.6 | 1.56× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,843.2 | 68,987.8 | 1.56× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 774.1 | 495.1 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 890.0 | 568.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,986.4 | 1,907.6 | 1.57× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,225.6 | 7,807.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,077.9 | 1,964.2 | 1.57× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,771.5 | 3,041.5 | 1.57× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 508.2 | 323.9 | 1.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,052.1 | 7,677.9 | 1.57× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,131.3 | 23,002.3 | 1.57× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,565.4 | 996.5 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,519.5 | 966.5 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 912.9 | 580.4 | 1.57× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,179.0 | 1,383.7 | 1.57× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,143.0 | 22,949.3 | 1.57× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,321.0 | 7,818.7 | 1.58× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 785.5 | 498.1 | 1.58× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,052.0 | 666.5 | 1.58× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,197.6 | 1,390.4 | 1.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,037.2 | 8,880.4 | 1.58× faster |
| power | 3 elements | 412.4 | 260.6 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,199.5 | 7,706.4 | 1.58× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,217.3 | 2,031.0 | 1.58× faster |
| integer power | 3 elements, int64 | 381.0 | 240.3 | 1.59× faster |
| Contour: bound column add | 1,000 × 2, float64 | 788.0 | 496.9 | 1.59× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 376,225.1 | 237,086.7 | 1.59× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,385.2 | 235,739.1 | 1.59× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,789.7 | 3,643.2 | 1.59× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 854.9 | 537.8 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 538.4 | 338.5 | 1.59× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,460.6 | 918.0 | 1.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,342.0 | 2,728.9 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 517.9 | 325.1 | 1.59× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,061.5 | 3,801.3 | 1.59× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,142.3 | 12,625.8 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 495.8 | 310.4 | 1.60× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 15,072.4 | 9,435.4 | 1.60× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,214.8 | 12,645.7 | 1.60× faster |
| fmin.different | 1,024 elements | 804.4 | 502.9 | 1.60× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 71,076.7 | 44,430.0 | 1.60× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,246.7 | 22,629.3 | 1.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,324.0 | 2,699.0 | 1.60× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,279.6 | 8,904.7 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,790.4 | 8,596.1 | 1.60× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,849.6 | 3,646.2 | 1.60× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,014.9 | 3,748.1 | 1.60× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,006.1 | 3,742.5 | 1.60× faster |
| pow | 3 elements | 409.5 | 255.1 | 1.61× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 896.6 | 558.5 | 1.61× faster |
| iterable | 1,024 elements | 133.7 | 83.2 | 1.61× faster |
| iterable | 3 elements | 133.7 | 83.2 | 1.61× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,995.9 | 3,732.3 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,309,223.2 | 7,031,195.4 | 1.61× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,261.0 | 23,784.1 | 1.61× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,867.3 | 3,645.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,802.9 | 8,575.0 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 994.2 | 617.5 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,066.0 | 93,051.0 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,879.8 | 3,639.5 | 1.62× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 691.7 | 426.9 | 1.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,286.1 | 54,476.9 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,904.4 | 8,575.9 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 472.1 | 291.1 | 1.62× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 71,298.0 | 43,962.0 | 1.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,487,143.0 | 3,378,391.4 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 498.0 | 306.3 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 13,986.1 | 8,603.3 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,317.5 | 809.0 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 868.3 | 533.2 | 1.63× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,727.7 | 4,742.9 | 1.63× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 362,355.5 | 222,250.8 | 1.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 471.2 | 289.0 | 1.63× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,061.3 | 650.6 | 1.63× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,504.4 | 12,565.5 | 1.63× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 362,453.7 | 222,035.1 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 849.3 | 520.2 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,944.3 | 8,540.1 | 1.63× faster |
| nvarray | 1,024 elements | 289.8 | 177.4 | 1.63× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,209.5 | 23,384.3 | 1.63× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 704.1 | 430.9 | 1.63× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,616.3 | 11,977.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 13,990.4 | 8,538.4 | 1.64× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 177,118.7 | 108,082.1 | 1.64× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 855.5 | 521.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,226.3 | 8,674.4 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,888.2 | 1,150.6 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,405.5 | 856.2 | 1.64× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,349.3 | 12,396.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 153,926.0 | 93,693.0 | 1.64× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 779.0 | 473.9 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,368.0 | 832.0 | 1.64× faster |
| greater | 1,024 elements | 568.3 | 345.4 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,882.8 | 1,144.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,379.8 | 2,050.9 | 1.65× faster |
| isclose | 128 × 128, strided int64, broadcast column | 73,235.3 | 44,434.1 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,272.4 | 8,658.3 | 1.65× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,619.2 | 3,408.0 | 1.65× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,724.3 | 11,951.0 | 1.65× faster |
| not equal | 1,024 elements | 566.2 | 342.6 | 1.65× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,033.0 | 3,646.7 | 1.65× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,869.5 | 44,651.7 | 1.65× faster |
| integer operator.power | 3 elements, int64 | 387.2 | 234.0 | 1.65× faster |
| Contour: isfinite all | 16,384 elements | 4,687.3 | 2,831.4 | 1.66× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,459.5 | 3,296.7 | 1.66× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,960.5 | 3,598.8 | 1.66× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 708.7 | 427.0 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,215.7 | 89,803.3 | 1.66× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,929.3 | 3,568.4 | 1.66× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,470.9 | 3,290.3 | 1.66× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,368.2 | 3,829.1 | 1.66× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 710.1 | 426.6 | 1.66× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,956.5 | 3,575.2 | 1.67× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,976.0 | 3,584.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 495.8 | 297.3 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,871.9 | 7,718.4 | 1.67× faster |
| arcsinh | 3 elements | 416.4 | 249.6 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,585.0 | 3,947.4 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,076.3 | 88,667.0 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,806.3 | 7,668.0 | 1.67× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,082.7 | 12,013.3 | 1.67× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 878.2 | 525.3 | 1.67× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,532.7 | 3,307.2 | 1.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 39,831.0 | 23,777.3 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,240.0 | 88,439.7 | 1.68× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,480.2 | 3,865.5 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,732.1 | 7,589.9 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,499,897.0 | 3,278,573.6 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,799.2 | 7,618.8 | 1.68× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 38,417.7 | 22,866.0 | 1.68× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 909.5 | 541.1 | 1.68× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,837.0 | 4,661.4 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,325.8 | 788.5 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 840.8 | 500.0 | 1.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,317.9 | 3,754.3 | 1.68× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 342,522.6 | 203,490.6 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,373.1 | 3,785.7 | 1.68× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,925.3 | 3,517.2 | 1.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 859.6 | 510.2 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 868.1 | 515.2 | 1.68× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,389.5 | 824.0 | 1.69× faster |
| less | 1,024 elements | 583.1 | 345.7 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 157,100.0 | 93,142.3 | 1.69× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 843.6 | 500.1 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 398.1 | 236.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,007.0 | 87,716.7 | 1.69× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,628.3 | 52,499.1 | 1.69× faster |
| integer less | 1,024 elements, int64 | 676.6 | 400.7 | 1.69× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 358,008.9 | 211,903.5 | 1.69× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 748.3 | 442.7 | 1.69× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 902.8 | 533.9 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,139.8 | 673.9 | 1.69× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 749.0 | 442.3 | 1.69× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,052.0 | 3,574.3 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 147,843.0 | 87,279.3 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,139.7 | 672.4 | 1.69× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,928.7 | 3,496.8 | 1.70× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,079.2 | 3,583.7 | 1.70× faster |
| less equal | 1,024 elements | 586.7 | 345.4 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,367.5 | 804.5 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,362.0 | 801.0 | 1.70× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 264,700.4 | 155,627.0 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 907.1 | 533.0 | 1.70× faster |
| sinh | 3 elements | 408.8 | 240.1 | 1.70× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,520.4 | 3,237.9 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 264,699.2 | 155,112.3 | 1.71× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 338,901.4 | 198,348.2 | 1.71× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 918.9 | 537.7 | 1.71× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,325.0 | 23,592.5 | 1.71× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 756.2 | 442.3 | 1.71× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 178,377.5 | 104,220.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 49,975.0 | 29,180.3 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 264,915.3 | 154,634.4 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,308.0 | 763.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,962.7 | 29,162.0 | 1.71× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 6,029.5 | 3,518.0 | 1.71× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 838.4 | 489.1 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,082.3 | 29,182.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,076.0 | 29,169.7 | 1.72× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 842.9 | 491.0 | 1.72× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,185.5 | 690.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,406.0 | 29,335.0 | 1.72× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 344,979.6 | 200,721.7 | 1.72× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 344,552.0 | 200,459.9 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,007.7 | 29,093.3 | 1.72× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 929.0 | 540.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,101.7 | 29,132.3 | 1.72× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,316.0 | 6,579.7 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,144.2 | 665.2 | 1.72× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,056.0 | 6,427.0 | 1.72× faster |
| empty | 1,024 elements | 220.9 | 128.4 | 1.72× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 264,899.4 | 153,892.7 | 1.72× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,207.5 | 701.5 | 1.72× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,097.2 | 2,959.3 | 1.72× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 762.5 | 442.7 | 1.72× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,946.3 | 10,994.0 | 1.72× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 763.7 | 442.6 | 1.73× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,019.7 | 590.7 | 1.73× faster |
| integer less equal | 1,024 elements, int64 | 693.3 | 401.6 | 1.73× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 679.3 | 393.4 | 1.73× faster |
| integer greater | 1,024 elements, int64 | 692.8 | 401.1 | 1.73× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,441,726.0 | 6,619,422.4 | 1.73× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 561.6 | 324.8 | 1.73× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,483.3 | 2,592.2 | 1.73× faster |
| Array method: astype | 3 elements | 318.1 | 183.9 | 1.73× faster |
| isfinite | 3 elements | 387.2 | 223.8 | 1.73× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,947.3 | 6,326.7 | 1.73× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 508.3 | 293.5 | 1.73× faster |
| Contour: minimum identical | 2,048 elements | 1,034.5 | 597.2 | 1.73× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 327,047.0 | 188,787.3 | 1.73× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,490.9 | 3,166.8 | 1.73× faster |
| where(condition): 2d | 512 × 2 | 5,498.9 | 3,170.1 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 348,397.3 | 200,845.3 | 1.73× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,163.4 | 3,551.2 | 1.74× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,515.4 | 3,753.2 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,161.8 | 669.3 | 1.74× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 684.0 | 393.8 | 1.74× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,200.5 | 1,266.1 | 1.74× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,064.2 | 3,489.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,192.7 | 84,089.0 | 1.74× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 863.1 | 496.3 | 1.74× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,853.5 | 57,991.7 | 1.74× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 347,582.2 | 199,852.6 | 1.74× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 782.3 | 449.8 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,328.6 | 763.8 | 1.74× faster |
| empty | 3 elements | 184.0 | 105.6 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 51,028.7 | 29,289.3 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,856.4 | 1,639.5 | 1.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 728.3 | 417.7 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,298.7 | 83,261.3 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 147,280.7 | 84,340.3 | 1.75× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,077.7 | 6,340.7 | 1.75× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 156,063.7 | 89,323.7 | 1.75× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,869.4 | 1,641.9 | 1.75× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,411.6 | 3,667.2 | 1.75× faster |
| nvarray | 3 elements | 187.5 | 107.2 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,852.0 | 85,035.3 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 149,257.3 | 85,209.0 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,484.0 | 83,601.3 | 1.75× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 749.0 | 427.4 | 1.75× faster |
| integer greater equal | 1,024 elements, int64 | 704.2 | 401.8 | 1.75× faster |
| zeros | 3 elements | 186.4 | 106.3 | 1.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 716.7 | 408.8 | 1.75× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,359.3 | 3,626.6 | 1.75× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,431.5 | 2,526.7 | 1.75× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,081.0 | 5,746.7 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,766.3 | 83,612.3 | 1.76× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,229.0 | 700.0 | 1.76× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 149,170.7 | 84,918.0 | 1.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,893.5 | 4,491.7 | 1.76× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 565.1 | 321.6 | 1.76× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 518.5 | 294.9 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 845.6 | 480.8 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,682.0 | 83,385.7 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,333.7 | 83,167.0 | 1.76× faster |
| greater equal | 1,024 elements | 603.1 | 342.7 | 1.76× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,293.5 | 734.5 | 1.76× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 518.9 | 294.6 | 1.76× faster |
| equal | 1,024 elements | 604.4 | 343.1 | 1.76× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,475.5 | 837.5 | 1.76× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,434.5 | 2,514.8 | 1.76× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,790.3 | 5,552.0 | 1.76× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 57,061.4 | 32,357.4 | 1.76× faster |
| in-place power | 3 elements | 473.0 | 268.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,025.0 | 28,333.7 | 1.77× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 936.5 | 530.4 | 1.77× faster |
| log1p | 3 elements | 394.0 | 223.0 | 1.77× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 784.2 | 443.7 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 49,884.7 | 28,226.3 | 1.77× faster |
| in-place true divide | 1,024 elements | 1,648.0 | 932.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,912.1 | 11,261.0 | 1.77× faster |
| log10 | 3 elements | 393.2 | 222.1 | 1.77× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,227.1 | 7,470.0 | 1.77× faster |
| arcsin | 3 elements | 379.9 | 214.6 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,853.3 | 28,148.0 | 1.77× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 795.5 | 449.1 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,122.3 | 633.4 | 1.77× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 668.7 | 377.3 | 1.77× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,099.7 | 5,696.7 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 911.6 | 514.2 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,319.7 | 28,381.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,881.9 | 11,213.0 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,285.7 | 28,359.0 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 49,977.3 | 28,181.7 | 1.77× faster |
| arctan | 3 elements | 381.2 | 214.7 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,009.7 | 28,167.0 | 1.78× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,230.6 | 7,450.8 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 764.1 | 430.3 | 1.78× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,793.7 | 5,515.0 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,926.4 | 11,215.4 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 762.8 | 429.2 | 1.78× faster |
| expm1 | 3 elements | 382.7 | 215.3 | 1.78× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,452.2 | 1,941.1 | 1.78× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 571.9 | 321.5 | 1.78× faster |
| squared length | 128 values, stepped bool | 281.2 | 158.0 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,255.0 | 28,217.7 | 1.78× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 766.6 | 430.3 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 767.4 | 430.7 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,008.7 | 11,224.9 | 1.78× faster |
| size | 1,024 elements | 226.8 | 127.2 | 1.78× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,311.5 | 1,856.8 | 1.78× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,676.7 | 3,741.6 | 1.78× faster |
| arange: integer step | 10,000 elements | 3,417.1 | 1,914.6 | 1.78× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 160,367.3 | 89,839.3 | 1.79× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,385.6 | 775.7 | 1.79× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 957.0 | 535.6 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 767.7 | 429.3 | 1.79× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 465.8 | 260.4 | 1.79× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 774.7 | 433.1 | 1.79× faster |
| log | 3 elements | 381.6 | 213.3 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,081.4 | 11,221.4 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 764.7 | 427.2 | 1.79× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 565,743.2 | 315,959.8 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 768.5 | 428.5 | 1.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 531.5 | 296.3 | 1.79× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,087.0 | 5,623.0 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,316.2 | 1,847.8 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,370.4 | 11,346.6 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,127.9 | 11,211.1 | 1.80× faster |
| exp | 3 elements | 385.1 | 214.4 | 1.80× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,173.0 | 5,663.7 | 1.80× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 846.2 | 470.9 | 1.80× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 316,792.0 | 176,200.8 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,414.9 | 3,563.7 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 382.0 | 212.1 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,437.4 | 11,342.9 | 1.80× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 1,004.1 | 557.2 | 1.80× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 818.2 | 454.0 | 1.80× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,967.9 | 3,863.6 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,127.8 | 625.3 | 1.80× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 565,125.0 | 313,297.4 | 1.80× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 817.4 | 453.1 | 1.80× faster |
| nonzero | 1,024 elements | 2,954.4 | 1,636.2 | 1.81× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 852.5 | 471.6 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 847.5 | 468.7 | 1.81× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,653.1 | 6,997.2 | 1.81× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,700.2 | 3,150.0 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 815.8 | 450.8 | 1.81× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 569,106.2 | 314,369.0 | 1.81× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 781.3 | 431.5 | 1.81× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 783.2 | 432.3 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 814.8 | 449.7 | 1.81× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,716.0 | 2,602.7 | 1.81× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,723.9 | 7,021.9 | 1.81× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 825.0 | 454.8 | 1.81× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 684.0 | 377.0 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,865.5 | 1,578.9 | 1.81× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 317,644.0 | 174,876.4 | 1.82× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 343,501.1 | 188,842.6 | 1.82× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 578,766.4 | 317,877.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,027.0 | 6,604.5 | 1.82× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 342,458.9 | 187,896.7 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 823.1 | 451.6 | 1.82× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 831.8 | 456.3 | 1.82× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 337.8 | 185.3 | 1.82× faster |
| integer equal | 1,024 elements, int64 | 618.5 | 338.9 | 1.82× faster |
| integer operator.greater equal | 1,024 elements, int64 | 721.2 | 395.1 | 1.83× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 824.2 | 451.4 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 822.2 | 450.3 | 1.83× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 823.5 | 450.8 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 800.4 | 438.0 | 1.83× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,761.0 | 2,603.6 | 1.83× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 315,752.0 | 172,496.2 | 1.83× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 314,909.8 | 171,938.2 | 1.83× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,450.4 | 3,517.7 | 1.83× faster |
| log2 | 3 elements | 386.6 | 210.7 | 1.83× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 830.6 | 452.4 | 1.84× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,197.0 | 3,374.5 | 1.84× faster |
| arange: float stop | 576 elements | 959.8 | 522.5 | 1.84× faster |
| arange: integer step | 576 elements | 737.0 | 400.8 | 1.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 368,695.5 | 200,177.7 | 1.84× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,083.0 | 1,130.5 | 1.84× faster |
| integer operator.greater | 1,024 elements, int64 | 727.6 | 394.4 | 1.84× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 724.0 | 392.4 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.0 | 183.7 | 1.85× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,037.9 | 1,103.2 | 1.85× faster |
| integer operator.less equal | 1,024 elements, int64 | 731.2 | 395.7 | 1.85× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 499.2 | 269.8 | 1.85× faster |
| integer operator.less | 1,024 elements, int64 | 733.3 | 395.9 | 1.85× faster |
| integer multiply | 1,024 elements, int64 | 753.2 | 406.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,147.5 | 617.9 | 1.86× faster |
| Contour: isfinite all | 10,000 elements | 3,302.0 | 1,776.2 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,730.3 | 10,607.4 | 1.86× faster |
| sin out **Below 2.0×** | 8 elements | 449.4 | 241.6 | 1.86× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,918.6 | 2,106.1 | 1.86× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 370,075.8 | 198,591.9 | 1.86× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,607.6 | 14,270.2 | 1.86× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 599.9 | 321.5 | 1.87× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,665.9 | 3,035.8 | 1.87× faster |
| minimum | 1,024 elements | 699.5 | 374.4 | 1.87× faster |
| size | 3 elements | 221.4 | 118.5 | 1.87× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,967.3 | 3,728.6 | 1.87× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,933.1 | 2,098.4 | 1.87× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,442.8 | 3,434.9 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 949.8 | 506.1 | 1.88× faster |
| squeeze | 1 × 16 × 64 | 313.5 | 167.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,413.6 | 3,949.8 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,707.9 | 10,495.4 | 1.88× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,373.5 | 730.5 | 1.88× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,128.5 | 3,789.5 | 1.88× faster |
| integer not equal | 1,024 elements, int64 | 641.5 | 341.0 | 1.88× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,760.3 | 11,034.0 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,774.9 | 10,505.9 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,929.6 | 10,586.0 | 1.88× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,201.8 | 1,699.9 | 1.88× faster |
| arctan2 | 3 elements | 420.9 | 223.4 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 811.4 | 430.6 | 1.88× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,032.1 | 1,078.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,303.9 | 10,757.4 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,996.9 | 10,590.4 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,435.7 | 3,406.9 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 485.7 | 256.9 | 1.89× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,892.2 | 194,542.6 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,961.0 | 10,548.7 | 1.89× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,960.5 | 3,676.2 | 1.89× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 608.5 | 321.0 | 1.90× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,531.9 | 194,342.5 | 1.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,732.9 | 193,906.1 | 1.90× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,993.1 | 2,104.8 | 1.90× faster |
| count nonzero | 3 elements | 270.6 | 142.6 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 267.4 | 140.9 | 1.90× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,189.3 | 626.5 | 1.90× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 305,775.1 | 160,851.3 | 1.90× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,220.0 | 641.6 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 823.4 | 432.3 | 1.90× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 621.0 | 325.8 | 1.91× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 266,242.3 | 139,609.8 | 1.91× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,035.2 | 1,066.3 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,244.1 | 10,604.3 | 1.91× faster |
| concatenate | 1,024 elements | 1,101.5 | 576.8 | 1.91× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 616.7 | 322.9 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,454.8 | 3,903.2 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,576.7 | 3,966.8 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,368.3 | 715.7 | 1.91× faster |
| Array protocol: iter | 1,024 int64 elements | 26,944.8 | 14,075.4 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,153.2 | 602.3 | 1.91× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 375,109.0 | 195,890.6 | 1.91× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,901.8 | 4,125.3 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,358.6 | 708.7 | 1.92× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 261,296.2 | 136,277.2 | 1.92× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,261.5 | 135,673.1 | 1.92× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,084.6 | 2,126.6 | 1.92× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,441.5 | 4,392.0 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,629.2 | 3,962.7 | 1.93× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,084.0 | 1,082.3 | 1.93× faster |
| tan | 3 elements | 344.6 | 178.7 | 1.93× faster |
| maximum | 1,024 elements | 714.8 | 370.4 | 1.93× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,720.2 | 1,409.2 | 1.93× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,888.5 | 978.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,518.7 | 3,890.3 | 1.93× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,658.4 | 6,548.3 | 1.93× faster |
| integer operator.equal | 1,024 elements, int64 | 643.7 | 332.9 | 1.93× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 629.4 | 325.4 | 1.93× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,247.3 | 3,745.6 | 1.93× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,904.1 | 5,115.6 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,616.2 | 3,932.0 | 1.94× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,101,382.8 | 1,082,994.4 | 1.94× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,943.3 | 189,225.5 | 1.95× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,465.5 | 3,316.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,977.5 | 2,552.5 | 1.95× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,896.8 | 4,046.9 | 1.95× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,211.1 | 3,182.2 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,865.6 | 4,028.1 | 1.95× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 296,617.4 | 151,776.2 | 1.95× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,993.4 | 5,107.8 | 1.96× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,385.5 | 3,774.2 | 1.96× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,266.6 | 188,196.9 | 1.96× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,417.1 | 3,787.6 | 1.96× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,907.0 | 65,301.3 | 1.96× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,866.8 | 952.1 | 1.96× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 296,712.7 | 151,286.7 | 1.96× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,906.9 | 5,048.6 | 1.96× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,887.8 | 1,981.2 | 1.96× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,875.8 | 5,031.2 | 1.96× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,726.3 | 187,291.4 | 1.96× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,894.5 | 5,038.5 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,436.9 | 3,786.9 | 1.96× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 743.6 | 378.6 | 1.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,237.5 | 2,664.8 | 1.97× faster |
| frombuffer.writable | 3 elements | 265.8 | 135.1 | 1.97× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,933.3 | 5,046.7 | 1.97× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 127,606.0 | 64,824.0 | 1.97× faster |
| integer maximum | 1,024 elements, int64 | 686.6 | 348.5 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,863.4 | 3,990.5 | 1.97× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 744.0 | 377.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,459.7 | 2,259.8 | 1.97× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 746.1 | 378.0 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,512.8 | 766.4 | 1.97× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,413.5 | 3,753.4 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.8 | 251.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,822.0 | 2,440.9 | 1.98× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,291.7 | 64,896.3 | 1.98× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 127,637.0 | 64,561.3 | 1.98× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 743.9 | 376.1 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,827.6 | 2,440.5 | 1.98× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,948.0 | 5,020.7 | 1.98× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 748.1 | 377.6 | 1.98× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 747.1 | 377.1 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,497.0 | 3,783.0 | 1.98× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,482.0 | 2,766.0 | 1.98× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,124,412.4 | 1,071,703.2 | 1.98× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,963.2 | 3,511.0 | 1.98× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 748.8 | 376.9 | 1.99× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 754.0 | 379.4 | 1.99× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,432.3 | 2,731.5 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,549.0 | 3,789.3 | 1.99× faster |
| arccos | 3 elements | 337.4 | 169.3 | 1.99× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 780.5 | 391.4 | 1.99× faster |
| frombuffer | 1,024 elements | 273.9 | 137.4 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,265.4 | 2,637.7 | 2.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,469.0 | 44,816.7 | 2.00× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,004.6 | 5,005.9 | 2.00× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,843.7 | 3,421.9 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,541.3 | 3,769.3 | 2.00× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 760.1 | 379.9 | 2.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,907.5 | 7,450.8 | 2.00× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 754.2 | 376.9 | 2.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,704.3 | 3,848.6 | 2.00× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,064.1 | 2,029.6 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,345.5 | 2,667.6 | 2.00× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,112.4 | 1,054.1 | 2.00× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,468.6 | 1,729.8 | 2.01× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,219.7 | 1,106.5 | 2.01× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 403.6 | 201.1 | 2.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,740.0 | 3,857.8 | 2.01× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 780.5 | 388.8 | 2.01× faster |
| ndim | 1,024 elements | 183.4 | 91.3 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,111.0 | 553.1 | 2.01× faster |
| unravel index | 3 elements | 817.0 | 406.7 | 2.01× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 55,742.0 | 27,750.0 | 2.01× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 646.9 | 322.0 | 2.01× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,303.2 | 2,632.5 | 2.01× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 583.5 | 289.6 | 2.02× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,620.7 | 3,282.2 | 2.02× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,124.5 | 1,053.2 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,264.8 | 2,609.7 | 2.02× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,051.6 | 2,008.1 | 2.02× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,692.5 | 3,311.5 | 2.02× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 55,904.0 | 27,649.0 | 2.02× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,578.5 | 3,250.7 | 2.02× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,348.3 | 2,640.2 | 2.03× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,883.3 | 928.6 | 2.03× faster |
| ndim | 3 elements | 183.2 | 90.3 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 462.7 | 228.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,311.6 | 2,615.1 | 2.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,377.4 | 2,644.8 | 2.03× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,635.7 | 3,263.4 | 2.03× faster |
| Output reuse: square | 512 × 3, float64 | 783.7 | 385.4 | 2.03× faster |
| Array method: flatten | 3 elements | 248.0 | 121.9 | 2.03× faster |
| empty like | 3 elements | 283.7 | 139.1 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 996.8 | 488.9 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 750.8 | 368.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 951.7 | 465.9 | 2.04× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,644.1 | 3,251.8 | 2.04× faster |
| where | 1,024 elements | 1,714.1 | 838.9 | 2.04× faster |
| integer mod | 3 elements, int64 | 385.3 | 188.5 | 2.04× faster |
| integer remainder | 3 elements, int64 | 384.6 | 188.2 | 2.04× faster |
| Array method: copy | 3 elements | 244.2 | 119.5 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 749.9 | 366.4 | 2.05× faster |
| divmod | 1,024 elements | 10,233.5 | 4,997.9 | 2.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,453.5 | 2,663.1 | 2.05× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,913.6 | 934.4 | 2.05× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,885.2 | 920.4 | 2.05× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,493.5 | 1,704.8 | 2.05× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,228.0 | 64,978.0 | 2.05× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,877.9 | 3,351.8 | 2.05× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,341.6 | 3,577.3 | 2.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,449.8 | 2,651.2 | 2.06× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,268.3 | 616.7 | 2.06× faster |
| cos | 3 elements | 359.1 | 174.6 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 802.8 | 390.2 | 2.06× faster |
| Arguments: fromiter count | 8 Python integers | 727.7 | 353.7 | 2.06× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 149,264.7 | 72,523.0 | 2.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 132,671.0 | 64,409.0 | 2.06× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 149,547.0 | 72,590.0 | 2.06× faster |
| flatnonzero | 1,024 elements | 3,450.2 | 1,674.0 | 2.06× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 597.1 | 289.4 | 2.06× faster |
| sin | 3 elements | 357.3 | 173.1 | 2.06× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,827.4 | 28,973.0 | 2.06× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.6 | 232.4 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,569.5 | 2,207.2 | 2.07× faster |
| cumprod | 1,024 elements | 5,185.7 | 2,503.2 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,119.4 | 1,987.6 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 544.6 | 262.7 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,972.7 | 1,915.4 | 2.07× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,654.2 | 3,207.6 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,679.2 | 2,735.5 | 2.08× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,453.5 | 700.0 | 2.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,552.2 | 147,144.6 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,004.2 | 2,408.7 | 2.08× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,225.0 | 2,514.0 | 2.08× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,970.0 | 27,393.7 | 2.08× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,244.4 | 147,210.6 | 2.08× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,901.0 | 27,330.0 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 699.0 | 335.6 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,998.9 | 2,399.8 | 2.08× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,459.2 | 147,096.4 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,441.0 | 691.5 | 2.08× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,226.8 | 2,506.0 | 2.09× faster |
| remainder | 3 elements | 388.7 | 186.3 | 2.09× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,861.9 | 33,464.0 | 2.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,704.0 | 2,732.0 | 2.09× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,937.0 | 146,977.2 | 2.09× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 224.9 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,111.1 | 1,966.5 | 2.09× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 516.5 | 246.9 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,754.0 | 2,267.5 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,187.1 | 1,997.1 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,465.1 | 2,129.3 | 2.10× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,990.2 | 2,855.8 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 614.3 | 292.8 | 2.10× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.9 | 223.9 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 615.0 | 292.7 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,174.7 | 1,986.4 | 2.10× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,002.9 | 2,856.1 | 2.10× faster |
| arange: descending float | 576 elements | 923.6 | 439.1 | 2.10× faster |
| Arguments: unique equal nan | 512 elements | 11,690.3 | 5,555.5 | 2.10× faster |
| determinant | 32 × 32 | 9,703.9 | 4,606.3 | 2.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,034.3 | 1,914.1 | 2.11× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,983.4 | 2,364.1 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 748.3 | 354.9 | 2.11× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,086.6 | 1,937.9 | 2.11× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,235.0 | 63,154.0 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,385.5 | 2,552.6 | 2.11× faster |
| arange: integer step float dtype | 10,000 elements | 5,546.7 | 2,626.3 | 2.11× faster |
| linalg.det | 32 × 32 | 9,731.9 | 4,605.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 949.0 | 449.0 | 2.11× faster |
| floor divide | 3 elements | 391.7 | 185.1 | 2.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 704.7 | 332.8 | 2.12× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,055.8 | 1,914.5 | 2.12× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,083.6 | 1,927.4 | 2.12× faster |
| nonzero | 3 elements | 511.1 | 241.2 | 2.12× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,143.0 | 1,954.2 | 2.12× faster |
| arange: fractional step | 576 elements | 974.5 | 459.5 | 2.12× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 118,861.7 | 56,016.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 449.7 | 211.7 | 2.12× faster |
| Array method: copy | 1,024 elements | 413.7 | 194.6 | 2.13× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 136,523.7 | 64,225.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,255.0 | 2,000.7 | 2.13× faster |
| fabs | 3 elements | 369.9 | 173.9 | 2.13× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,996.0 | 2,347.1 | 2.13× faster |
| Arguments: bincount minlength | 8 elements | 459.9 | 215.9 | 2.13× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,176.8 | 1,490.9 | 2.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,465.6 | 2,564.4 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 758.2 | 355.7 | 2.13× faster |
| interp.periodic | 1,024 elements | 39,606.6 | 18,574.4 | 2.13× faster |
| Contour: fill rows | 40 × 2, float64 | 687.2 | 322.2 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 401.6 | 188.1 | 2.13× faster |
| Output reuse: assign int to float | 576 elements | 608.9 | 285.1 | 2.14× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,564.1 | 3,539.7 | 2.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,147.5 | 7,087.0 | 2.14× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,032.1 | 1,885.6 | 2.14× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 624.2 | 291.8 | 2.14× faster |
| ravel multi index | 1,024 elements | 6,181.2 | 2,888.7 | 2.14× faster |
| Output reuse: assign bool to int | 576 elements | 603.0 | 281.6 | 2.14× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,772.4 | 2,225.1 | 2.14× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,168.4 | 1,476.7 | 2.15× faster |
| square | 3 elements | 383.9 | 178.8 | 2.15× faster |
| rint | 3 elements | 368.7 | 171.6 | 2.15× faster |
| frombuffer | 3 elements | 274.1 | 127.6 | 2.15× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,593.6 | 3,533.3 | 2.15× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 705,156.7 | 328,022.0 | 2.15× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,145.5 | 1,926.2 | 2.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,436.0 | 7,165.5 | 2.15× faster |
| Contour: same column | 10,000 × 2, float64 | 247.1 | 114.6 | 2.16× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 7,046.5 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.4 | 1,987.3 | 2.16× faster |
| Output reuse: assign float to bool | 10,000 elements | 653.3 | 302.7 | 2.16× faster |
| Output reuse: square | 15 × 9, float64, column-major input and output | 443.5 | 205.3 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,528.5 | 2,558.0 | 2.16× faster |
| Output reuse: assign bool to bool | 10,000 elements | 646.5 | 299.0 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,502.3 | 2,544.4 | 2.16× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,298,273.8 | 4,759,035.0 | 2.16× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,053.1 | 1,410.6 | 2.16× faster |
| Output reuse: square | 8 × 3, float64 | 377.7 | 174.4 | 2.17× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 706,398.7 | 326,087.3 | 2.17× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,824.0 | 841.5 | 2.17× faster |
| mod | 3 elements | 404.7 | 186.3 | 2.17× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,550.0 | 1,632.2 | 2.17× faster |
| Array method: totuples | 3 × 3 float64 | 366.0 | 168.3 | 2.18× faster |
| copysign | 3 elements | 410.7 | 188.7 | 2.18× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 444.3 | 204.2 | 2.18× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,178.1 | 3,297.9 | 2.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 652.6 | 299.4 | 2.18× faster |
| Output reuse: assign int to bool | 10,000 elements | 656.9 | 301.2 | 2.18× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,070.5 | 1,865.5 | 2.18× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,993.4 | 3,203.9 | 2.18× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,788.5 | 33,801.7 | 2.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 118,536.3 | 54,276.0 | 2.18× faster |
| Output reuse: assign bool to float | 576 elements | 625.6 | 286.3 | 2.18× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,094.3 | 1,414.7 | 2.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,577.1 | 2,548.8 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 994.7 | 454.5 | 2.19× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 489.5 | 223.6 | 2.19× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,783.8 | 36,451.5 | 2.19× faster |
| around.decimals | 1,024 elements | 3,795.4 | 1,732.8 | 2.19× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 487.7 | 222.6 | 2.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,949.9 | 1,802.2 | 2.19× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,536.5 | 1,612.8 | 2.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,832.2 | 2,658.9 | 2.19× faster |
| array | 3 elements | 342.7 | 156.2 | 2.19× faster |
| Contour: readonly view | 36 × 2, float64 | 265.4 | 120.9 | 2.19× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,116.0 | 1,873.4 | 2.20× faster |
| Array method: flatten | 1,024 elements | 426.2 | 193.7 | 2.20× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 401.9 | 182.5 | 2.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,437.2 | 1,560.8 | 2.20× faster |
| squared length | 128 values, packed bool | 246.9 | 111.9 | 2.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,595.8 | 2,534.7 | 2.21× faster |
| Arguments: bincount weights | 8 elements | 518.2 | 234.7 | 2.21× faster |
| Output reuse: assign float to int | 576 elements | 622.3 | 281.8 | 2.21× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 456.6 | 206.7 | 2.21× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,300.2 | 1,946.4 | 2.21× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,599.9 | 1,629.0 | 2.21× faster |
| Contour: isfinite all | 4,096 elements | 1,927.1 | 871.2 | 2.21× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 453.9 | 205.2 | 2.21× faster |
| Contour: readonly view | 100 × 2, float64 | 267.8 | 120.9 | 2.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 686.9 | 310.0 | 2.22× faster |
| Contour: readonly view | 1,000 × 2, float64 | 269.1 | 121.4 | 2.22× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 118,319.0 | 53,375.3 | 2.22× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,735.5 | 7,094.0 | 2.22× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,320.6 | 1,046.0 | 2.22× faster |
| signbit | 3 elements | 377.3 | 170.0 | 2.22× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 453.9 | 204.5 | 2.22× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,807.5 | 2,614.7 | 2.22× faster |
| round.decimals | 1,024 elements | 3,854.6 | 1,735.2 | 2.22× faster |
| Contour: readonly view | 12 × 2, float64 | 268.8 | 121.0 | 2.22× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 454.4 | 204.3 | 2.22× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,115.9 | 1,850.5 | 2.22× faster |
| Output reuse: assign int to int | 576 elements | 610.5 | 274.4 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,707.1 | 1,216.1 | 2.23× faster |
| random.rand | 1,024 elements | 6,922.8 | 3,109.2 | 2.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,006.7 | 1,799.0 | 2.23× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,811.1 | 1,710.9 | 2.23× faster |
| arange: float stop | 10,000 elements | 5,496.2 | 2,466.2 | 2.23× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,080.8 | 484.9 | 2.23× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,050,755.2 | 2,263,485.2 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,536.4 | 688.2 | 2.23× faster |
| trunc | 3 elements | 383.9 | 171.9 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,866.4 | 1,283.4 | 2.23× faster |
| Array method: readonly_view | 3 elements | 261.6 | 117.1 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,598.3 | 1,162.5 | 2.23× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,478.8 | 1,556.1 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,636.8 | 731.9 | 2.24× faster |
| Output reuse: assign float to float | 576 elements | 609.6 | 272.4 | 2.24× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 161,371.4 | 72,049.7 | 2.24× faster |
| Arguments: full array fill | 8 × 3, float64 | 677.3 | 302.2 | 2.24× faster |
| isinf | 1,024 elements | 631.4 | 281.5 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,908.7 | 1,742.5 | 2.24× faster |
| vecdot | 1,024 elements | 908.1 | 404.8 | 2.24× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 24,517.0 | 10,925.2 | 2.24× faster |
| integer minimum | 1,024 elements, int64 | 783.6 | 349.1 | 2.24× faster |
| Output reuse: sqrt | 8 × 3, float64 | 367.9 | 163.6 | 2.25× faster |
| Array method: readonly_view | 1,024 elements | 263.7 | 117.2 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,946.5 | 864.5 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,437.5 | 1,970.7 | 2.25× faster |
| squared length | 16,384 values, packed bool | 1,035.6 | 459.8 | 2.25× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 466.6 | 207.0 | 2.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 24,539.7 | 10,883.8 | 2.25× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 416.0 | 184.4 | 2.26× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,165.4 | 1,846.3 | 2.26× faster |
| isnan | 1,024 elements | 599.8 | 265.6 | 2.26× faster |
| rad2deg | 3 elements | 329.0 | 145.7 | 2.26× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,398.9 | 9,917.5 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,465.2 | 1,977.0 | 2.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,525.2 | 1,559.9 | 2.26× faster |
| hypot | 3 elements | 377.5 | 167.0 | 2.26× faster |
| Output reuse: signbit | 8 × 3, float64 | 367.6 | 162.6 | 2.26× faster |
| degrees | 3 elements | 329.2 | 145.6 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,463.0 | 1,972.8 | 2.26× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,264.6 | 1,884.7 | 2.26× faster |
| integer subtract | 1,024 elements, int64 | 647.2 | 285.7 | 2.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,164.7 | 1,838.0 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 620.7 | 273.7 | 2.27× faster |
| integer add | 1,024 elements, int64 | 652.5 | 287.7 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 621.5 | 273.9 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,022.5 | 1,331.9 | 2.27× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 120,031.7 | 52,887.0 | 2.27× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 968.0 | 426.5 | 2.27× faster |
| Output reuse: isfinite | 512 × 3, float64 | 705.9 | 310.9 | 2.27× faster |
| arange: descending float | 10,000 elements | 5,598.7 | 2,465.0 | 2.27× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,523.2 | 1,989.8 | 2.27× faster |
| Contour: same column | 1,000 × 2, float64 | 238.4 | 104.9 | 2.27× faster |
| Output reuse: assign float to bool | 576 elements | 513.6 | 225.9 | 2.27× faster |
| isnan | 3 elements | 383.1 | 168.5 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,418.9 | 1,943.2 | 2.27× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 419.1 | 184.1 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,499.0 | 1,974.5 | 2.28× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,031.4 | 1,769.1 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 389.8 | 171.0 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 389.5 | 170.7 | 2.28× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,319.3 | 3,207.9 | 2.28× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,261.2 | 1,429.1 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,030.0 | 10,967.0 | 2.28× faster |
| arange: fractional step | 10,000 elements | 5,605.2 | 2,454.6 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,971.5 | 2,175.2 | 2.29× faster |
| fmin | 3 elements | 447.1 | 195.6 | 2.29× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,016.5 | 10,934.7 | 2.29× faster |
| Output reuse: assign bool to bool | 576 elements | 512.1 | 223.5 | 2.29× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,189.1 | 1,826.1 | 2.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.5 | 753.9 | 2.30× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,192.5 | 1,826.4 | 2.30× faster |
| minimum | 512 × 1, float64 | 662.5 | 288.6 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,459.4 | 1,942.1 | 2.30× faster |
| prod | 1,024 elements | 2,599.8 | 1,131.8 | 2.30× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,843.1 | 801.8 | 2.30× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,158.2 | 1,808.8 | 2.30× faster |
| Output reuse: assign int to bool | 576 elements | 522.5 | 227.2 | 2.30× faster |
| bitwise or | 1,024 elements | 746.5 | 324.7 | 2.30× faster |
| isinf | 3 elements | 386.3 | 167.8 | 2.30× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,585.0 | 688.5 | 2.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,989.6 | 1,731.3 | 2.30× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,139.8 | 1,794.7 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 907.6 | 393.3 | 2.31× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,836.8 | 1,662.3 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,444.3 | 1,924.7 | 2.31× faster |
| multiply | 1,024 elements | 669.5 | 289.9 | 2.31× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,048.2 | 1,320.0 | 2.31× faster |
| arange | 1,024 elements | 692.0 | 299.6 | 2.31× faster |
| arange: float dtype | 10,000 elements | 5,616.1 | 2,431.7 | 2.31× faster |
| Contour: same column | 40 × 2, float64 | 236.2 | 102.3 | 2.31× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,122.5 | 485.3 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 431.1 | 186.4 | 2.31× faster |
| count nonzero | 16,384 values, packed bool | 1,036.3 | 447.9 | 2.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,008.5 | 1,731.6 | 2.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 786.5 | 339.6 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 376.6 | 162.6 | 2.32× faster |
| bitwise and | 1,024 elements | 672.0 | 289.9 | 2.32× faster |
| Output reuse: rint | 8 × 3, float64 | 362.7 | 156.4 | 2.32× faster |
| fromiter | 3 elements | 574.5 | 247.7 | 2.32× faster |
| Output reuse: isnan | 8 × 3, float64 | 379.4 | 163.5 | 2.32× faster |
| empty like | 1,024 elements | 341.0 | 146.9 | 2.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,097.7 | 9,521.7 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,930.2 | 2,123.5 | 2.32× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,992.9 | 1,719.3 | 2.32× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,202.4 | 1,808.9 | 2.32× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 453.4 | 195.0 | 2.32× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,596.5 | 686.5 | 2.33× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,202.3 | 1,806.5 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,345.0 | 1,865.3 | 2.33× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 482.5 | 207.1 | 2.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,154.9 | 9,507.6 | 2.33× faster |
| Output reuse: rint | 512 × 3, float64 | 775.1 | 332.5 | 2.33× faster |
| integer operator.multiply | 1,024 elements, int64 | 861.8 | 369.6 | 2.33× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 671.5 | 287.7 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,240.4 | 531.3 | 2.33× faster |
| column stack | 1,024 elements | 2,769.5 | 1,185.1 | 2.34× faster |
| concatenate | 3 elements | 619.0 | 264.8 | 2.34× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 483.8 | 206.9 | 2.34× faster |
| Output reuse: isinf | 8 × 3, float64 | 385.9 | 165.0 | 2.34× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,055.3 | 9,854.8 | 2.34× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,782.6 | 9,738.2 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 691.0 | 295.1 | 2.34× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,685.4 | 719.4 | 2.34× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 439.0 | 187.4 | 2.34× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,320.8 | 563.7 | 2.34× faster |
| Output reuse: isfinite | 8 × 3, float64 | 382.7 | 163.3 | 2.34× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 482.2 | 205.7 | 2.34× faster |
| operator.floordiv | 3 elements | 430.7 | 183.7 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,253.9 | 534.1 | 2.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,061.6 | 1,729.8 | 2.35× faster |
| isfinite | 1,024 elements | 651.7 | 277.2 | 2.35× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 493.4 | 209.8 | 2.35× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 471.7 | 200.6 | 2.35× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 679.1 | 288.8 | 2.35× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 487.2 | 207.2 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 385.2 | 163.8 | 2.35× faster |
| arange: float dtype | 576 elements | 1,056.6 | 449.1 | 2.35× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 489.8 | 208.1 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,163.1 | 494.1 | 2.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,162.3 | 9,838.6 | 2.35× faster |
| radians | 3 elements | 343.9 | 146.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,388.5 | 1,862.8 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 690.7 | 293.0 | 2.36× faster |
| bitwise xor | 1,024 elements | 685.3 | 290.7 | 2.36× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,707.6 | 1,572.4 | 2.36× faster |
| Array protocol: pickle | 3 int64 elements | 4,202.8 | 1,780.0 | 2.36× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,707.6 | 1,569.9 | 2.36× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,643.0 | 695.5 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,208.3 | 511.4 | 2.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,213.3 | 3,053.1 | 2.36× faster |
| Output reuse: floor | 512 × 3, float64 | 777.4 | 329.0 | 2.36× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 430.4 | 182.1 | 2.36× faster |
| reshape | 1,024 elements | 669.6 | 283.3 | 2.36× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 492.7 | 208.2 | 2.37× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 528.2 | 223.2 | 2.37× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 486.5 | 205.4 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,190.3 | 502.2 | 2.37× faster |
| deg2rad | 3 elements | 346.3 | 146.1 | 2.37× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,341.5 | 1,408.5 | 2.37× faster |
| bitwise not | 1,024 elements | 590.6 | 248.2 | 2.38× faster |
| bitwise invert | 1,024 elements | 591.1 | 248.1 | 2.38× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 443.0 | 186.0 | 2.38× faster |
| fmax | 3 elements | 457.2 | 191.8 | 2.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,351.2 | 3,084.2 | 2.38× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 495.8 | 208.0 | 2.38× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,379.0 | 1,836.7 | 2.38× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 491.9 | 206.2 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 545,502.1 | 228,540.2 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,252.1 | 524.4 | 2.39× faster |
| sqrt out | 8 elements | 399.5 | 167.3 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 368.7 | 154.2 | 2.39× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 671.9 | 280.9 | 2.39× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 545,048.4 | 227,876.3 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,512.9 | 1,885.9 | 2.39× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,372.0 | 991.0 | 2.39× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,092.1 | 1,709.5 | 2.39× faster |
| Output reuse: negative | 512 × 3, float64 | 772.9 | 322.6 | 2.40× faster |
| count nonzero | 128 values, packed bool | 247.6 | 103.2 | 2.40× faster |
| result type | 1,024 elements | 191.5 | 79.7 | 2.40× faster |
| Output reuse: abs | 512 × 3, float64 | 799.5 | 332.9 | 2.40× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,153.7 | 3,395.0 | 2.40× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,301.6 | 1,373.7 | 2.40× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,837.2 | 4,920.1 | 2.41× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,435.3 | 4,336.0 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 710.2 | 295.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,556.3 | 646.2 | 2.41× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,369.2 | 3,473.4 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.3 | 510.4 | 2.41× faster |
| atleast 2d | 1,024 elements | 481.7 | 199.8 | 2.41× faster |
| transpose | 16 × 64 | 385.4 | 159.7 | 2.41× faster |
| result type | 3 elements | 191.5 | 79.3 | 2.42× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 695.6 | 287.8 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 375.3 | 155.3 | 2.42× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,856.1 | 3,249.6 | 2.42× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,509.4 | 2,278.7 | 2.42× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,370.0 | 1,392.0 | 2.42× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,519.2 | 2,278.6 | 2.42× faster |
| Output reuse: abs | 8 × 3, float64 | 378.7 | 156.3 | 2.42× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,517.2 | 2,275.1 | 2.43× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,659.0 | 684.0 | 2.43× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 448.0 | 184.6 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 712.9 | 293.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 619.8 | 255.1 | 2.43× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 541,965.6 | 222,974.2 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,206.0 | 496.0 | 2.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 793.6 | 326.1 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 648.7 | 266.5 | 2.43× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,713.9 | 3,168.4 | 2.43× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 574.5 | 235.9 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,214.9 | 498.4 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 544,142.1 | 223,223.1 | 2.44× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,129.1 | 8,257.5 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,262.3 | 517.7 | 2.44× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,591.9 | 2,702.5 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 378.6 | 155.2 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,207.1 | 494.6 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,239.9 | 508.0 | 2.44× faster |
| integer positive | 3 elements, int64 | 330.5 | 135.3 | 2.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 19,991.6 | 8,181.0 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,427.9 | 2,220.8 | 2.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,668.5 | 682.0 | 2.45× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,553.2 | 8,399.2 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,160.8 | 474.2 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,225.8 | 500.7 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,665.5 | 679.8 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 560.8 | 228.7 | 2.45× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,713.0 | 49,629.3 | 2.45× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,514.0 | 2,247.0 | 2.45× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 122,374.7 | 49,848.3 | 2.45× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 313.3 | 127.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,115.0 | 453.7 | 2.46× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,184.0 | 1,702.3 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,153.1 | 468.9 | 2.46× faster |
| Output reuse: sign | 8 × 3, float64 | 395.5 | 160.7 | 2.46× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,647.9 | 2,698.7 | 2.46× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,078,770.8 | 437,511.4 | 2.47× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,844.1 | 188,075.5 | 2.47× faster |
| transpose | 1 × 3 | 386.2 | 156.4 | 2.47× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 483.8 | 195.7 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,521.9 | 1,829.2 | 2.47× faster |
| square | 1,024 elements | 734.0 | 296.7 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,155.9 | 467.3 | 2.47× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 629,041.3 | 254,233.6 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,455.2 | 1,800.1 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,480.7 | 1,809.6 | 2.48× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 499.1 | 201.4 | 2.48× faster |
| shape | 3 elements | 209.1 | 84.4 | 2.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,142.4 | 460.7 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,201.4 | 484.3 | 2.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,278.5 | 515.2 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,289.7 | 519.4 | 2.48× faster |
| isscalar | 1,024 elements | 709.9 | 285.7 | 2.48× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,283.1 | 1,321.0 | 2.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 702.7 | 282.5 | 2.49× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 315.5 | 126.8 | 2.49× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,165.8 | 3,683.9 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,203.6 | 483.7 | 2.49× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 824,732.7 | 331,402.3 | 2.49× faster |
| Output reuse: fabs | 8 × 3, float64 | 415.1 | 166.8 | 2.49× faster |
| atleast 1d | 1,024 elements | 249.3 | 100.1 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,193.7 | 479.3 | 2.49× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,379.2 | 1,355.8 | 2.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,392,505.6 | 558,550.4 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,217.9 | 488.5 | 2.49× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 506.4 | 203.1 | 2.49× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 307.2 | 123.2 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,263.3 | 2,109.5 | 2.50× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 499.3 | 200.0 | 2.50× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 511.1 | 204.7 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,496.7 | 1,798.9 | 2.50× faster |
| random.uniform | 1,024 elements | 7,957.8 | 3,182.9 | 2.50× faster |
| divide | 3 elements | 356.5 | 142.6 | 2.50× faster |
| isscalar | 3 elements | 708.7 | 283.3 | 2.50× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 510.6 | 204.1 | 2.50× faster |
| invert | 1,024 elements | 574.9 | 229.7 | 2.50× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,268.5 | 1,705.8 | 2.50× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 506.8 | 202.2 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,278.4 | 2,104.4 | 2.51× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,392.8 | 1,352.3 | 2.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 317.9 | 126.6 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,223.9 | 487.6 | 2.51× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,854.0 | 48,941.0 | 2.51× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 507.7 | 202.2 | 2.51× faster |
| integer negative | 1,024 elements, int64 | 577.5 | 230.0 | 2.51× faster |
| integer operator.negative | 1,024 elements, int64 | 561.9 | 223.7 | 2.51× faster |
| atleast 2d | 3 elements | 481.4 | 191.7 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,103.1 | 438.9 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,321.9 | 2,115.9 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,236.1 | 491.2 | 2.52× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 625,321.9 | 248,168.0 | 2.52× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 39,198.7 | 15,554.0 | 2.52× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 629,576.1 | 249,737.8 | 2.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,412.4 | 8,096.3 | 2.52× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 972.8 | 385.6 | 2.52× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 517.4 | 205.0 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,776.6 | 1,100.2 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,164.1 | 461.2 | 2.52× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,549.7 | 20,808.7 | 2.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 392.1 | 155.2 | 2.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,467.7 | 61,524.7 | 2.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,589.4 | 8,146.6 | 2.53× faster |
| atleast 1d | 3 elements | 252.0 | 99.7 | 2.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,374.0 | 61,402.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.2 | 477.4 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,213.3 | 479.3 | 2.53× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 822,510.3 | 324,907.3 | 2.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,240.1 | 3,646.1 | 2.53× faster |
| floor | 3 elements | 338.9 | 133.7 | 2.53× faster |
| logical not | 3 elements | 335.5 | 132.4 | 2.53× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 123,763.3 | 48,779.3 | 2.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,663.0 | 20,753.3 | 2.54× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 242,269.2 | 95,448.6 | 2.54× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,148.0 | 3,602.6 | 2.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,444.7 | 1,748.8 | 2.54× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 60,665.0 | 23,865.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,123.3 | 441.9 | 2.54× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 504.8 | 198.5 | 2.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,533.3 | 20,649.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,533.4 | 602.6 | 2.54× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,947.9 | 95,815.9 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,693.7 | 1,843.5 | 2.55× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,458.7 | 20,596.0 | 2.55× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,600.0 | 2,983.7 | 2.55× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 39,094.7 | 15,346.0 | 2.55× faster |
| right shift | 1,024 elements | 814.2 | 319.6 | 2.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 155,088.0 | 60,863.7 | 2.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,652.6 | 8,102.3 | 2.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,585.6 | 8,067.0 | 2.55× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 575,345.6 | 225,425.4 | 2.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 155,644.0 | 60,950.0 | 2.55× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,553.1 | 8,047.7 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 313.0 | 122.5 | 2.55× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 633,986.0 | 247,856.5 | 2.56× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 602.8 | 235.5 | 2.56× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,251.6 | 879.7 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,005.1 | 1,564.6 | 2.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,605.5 | 2,970.8 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,001.4 | 391.2 | 2.56× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,615.3 | 1,021.5 | 2.56× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 497,980.4 | 194,507.3 | 2.56× faster |
| logical or | 3 elements | 372.8 | 145.6 | 2.56× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 60,421.3 | 23,592.7 | 2.56× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 318.0 | 124.2 | 2.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,628.0 | 2,977.1 | 2.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,617.0 | 2,972.5 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,262.4 | 492.6 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 242,338.6 | 94,527.0 | 2.56× faster |
| integer maximum | 3 elements, int64 | 371.5 | 144.9 | 2.56× faster |
| negative | 1,024 elements | 603.7 | 235.3 | 2.57× faster |
| frombuffer.offset | 3 elements | 510.9 | 199.1 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 971.2 | 378.3 | 2.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,235.5 | 870.6 | 2.57× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,382.2 | 3,264.0 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,838.5 | 1,883.6 | 2.57× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 774,290.2 | 301,362.0 | 2.57× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,777.0 | 691.0 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,130.0 | 1,215.2 | 2.58× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,232.1 | 866.6 | 2.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,313.1 | 80,481.7 | 2.58× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,005.1 | 1,942.1 | 2.58× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,619.3 | 1,016.2 | 2.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,472.0 | 959.0 | 2.58× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,673,872.3 | 1,425,203.3 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 994.4 | 385.7 | 2.58× faster |
| arange | 3 elements | 370.2 | 143.6 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 515.9 | 200.0 | 2.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,107.4 | 80,279.1 | 2.58× faster |
| operator.divmod | 3 elements | 963.2 | 373.3 | 2.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,422.6 | 2,098.7 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,127.0 | 1,984.0 | 2.58× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 574,943.5 | 222,457.0 | 2.58× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,696,738.0 | 1,430,321.0 | 2.58× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,401,756.6 | 928,922.8 | 2.59× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,455.3 | 3,267.1 | 2.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,426.8 | 551.2 | 2.59× faster |
| shape | 1,024 elements | 216.7 | 83.7 | 2.59× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 511.7 | 197.6 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,774.3 | 1,843.0 | 2.59× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,230.2 | 3,562.5 | 2.59× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,060.7 | 23,950.7 | 2.59× faster |
| positive | 3 elements | 350.0 | 135.0 | 2.59× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,406,465.0 | 1,313,872.3 | 2.59× faster |
| add | 3 elements | 368.2 | 141.9 | 2.60× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,586.5 | 995.6 | 2.60× faster |
| bitwise or | 3 elements | 362.4 | 139.5 | 2.60× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,706.0 | 1,041.5 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 969.8 | 373.2 | 2.60× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 788,474.4 | 303,406.2 | 2.60× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 524.4 | 201.8 | 2.60× faster |
| bitwise not | 3 elements | 329.0 | 126.6 | 2.60× faster |
| Output reuse: negative | 8 × 3, float64 | 405.6 | 156.1 | 2.60× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,216.8 | 852.7 | 2.60× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 574,806.0 | 221,084.0 | 2.60× faster |
| sqrt | 3 elements | 342.0 | 131.4 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,840.6 | 1,859.7 | 2.60× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 61,377.0 | 23,574.7 | 2.60× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,418,938.7 | 1,312,815.0 | 2.60× faster |
| integer subtract | 3 elements, int64 | 363.4 | 139.5 | 2.60× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 574,633.4 | 220,607.2 | 2.60× faster |
| true divide | 3 elements | 371.4 | 142.6 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,234.5 | 473.9 | 2.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,663.0 | 55,849.3 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,224.5 | 2,002.5 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,505.3 | 1,725.9 | 2.61× faster |
| Arguments: take wrap | 8 × 3, float64 | 994.8 | 381.0 | 2.61× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,579.6 | 988.0 | 2.61× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,288.7 | 493.5 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,013.5 | 182,624.2 | 2.61× faster |
| logical xor | 3 elements | 369.0 | 141.1 | 2.61× faster |
| where(condition): 1d | 512 elements | 1,488.2 | 568.6 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,496.6 | 1,718.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,987.8 | 1,523.6 | 2.62× faster |
| maximum | 3 elements | 379.5 | 144.9 | 2.62× faster |
| logical and | 3 elements | 383.8 | 146.5 | 2.62× faster |
| subtract | 3 elements | 374.8 | 143.0 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 582.8 | 222.3 | 2.62× faster |
| integer abs | 3 elements, int64 | 332.1 | 126.7 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,332.0 | 2,033.0 | 2.62× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 731.3 | 278.8 | 2.62× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 628.7 | 239.5 | 2.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,822.0 | 8,311.4 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,597.1 | 1,750.0 | 2.63× faster |
| multiply | 3 elements | 376.4 | 143.2 | 2.63× faster |
| left shift | 3 elements | 366.8 | 139.6 | 2.63× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,033.9 | 8,380.7 | 2.63× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,900.1 | 4,905.6 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,218.7 | 463.5 | 2.63× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,109.1 | 3,463.9 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,258.9 | 10,360.9 | 2.63× faster |
| integer add | 3 elements, int64 | 365.0 | 138.7 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 351.9 | 133.7 | 2.63× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,461.3 | 182,331.6 | 2.64× faster |
| add | 1,024 elements | 782.5 | 296.9 | 2.64× faster |
| ceil | 3 elements | 354.1 | 134.3 | 2.64× faster |
| integer absolute | 3 elements, int64 | 333.3 | 126.4 | 2.64× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,732.7 | 78,386.3 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,602.9 | 1,743.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,247.0 | 472.1 | 2.64× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 146,512.7 | 55,443.3 | 2.64× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,278.6 | 1,240.5 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.6 | 362.4 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 480,775.5 | 181,727.8 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 802.4 | 302.9 | 2.65× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,849.4 | 8,247.3 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.5 | 271.9 | 2.65× faster |
| integer divmod | 3 elements, int64 | 936.4 | 353.4 | 2.65× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,355.6 | 888.7 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 966.2 | 364.4 | 2.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,105.5 | 181,443.3 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,919.8 | 78,018.8 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,316.6 | 78,141.6 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,481.0 | 2,065.5 | 2.65× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,030.6 | 765.2 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 962.0 | 362.4 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.8 | 431.3 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.3 | 433.2 | 2.66× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,348.8 | 884.1 | 2.66× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,025.5 | 386.0 | 2.66× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,136.4 | 3,060.7 | 2.66× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,151.1 | 77,892.7 | 2.66× faster |
| rint | 1,024 elements | 718.0 | 269.9 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,189.1 | 446.9 | 2.66× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,448.9 | 77,956.9 | 2.66× faster |
| Arguments: take clip | 8 × 3, float64 | 1,002.8 | 376.8 | 2.66× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,545.9 | 580.6 | 2.66× faster |
| interp | 3 elements | 902.3 | 338.9 | 2.66× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,096.6 | 12,427.9 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,171.9 | 440.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 971.7 | 364.8 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,187.5 | 445.7 | 2.66× faster |
| sign | 3 elements | 354.5 | 133.0 | 2.66× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,504.3 | 2,064.1 | 2.67× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,697.5 | 2,885.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,722.7 | 1,768.8 | 2.67× faster |
| right shift | 3 elements | 375.2 | 140.5 | 2.67× faster |
| integer minimum | 3 elements, int64 | 386.5 | 144.7 | 2.67× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 603.4 | 225.8 | 2.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,488.2 | 236,448.1 | 2.67× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,130.2 | 796.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,714.4 | 1,761.2 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,177.6 | 439.8 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,700.3 | 1,755.0 | 2.68× faster |
| bitwise and | 3 elements | 374.8 | 139.9 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 969.7 | 361.9 | 2.68× faster |
| bincount | 3 elements | 393.8 | 147.0 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.1 | 434.4 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.9 | 357.7 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,687.1 | 1,748.0 | 2.68× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,147.9 | 800.7 | 2.68× faster |
| trunc | 1,024 elements | 733.2 | 273.3 | 2.68× faster |
| dot | 1,024 elements | 667.9 | 248.9 | 2.68× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,370.6 | 882.9 | 2.68× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 985.9 | 367.0 | 2.69× faster |
| invert | 3 elements | 344.5 | 128.2 | 2.69× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,919.0 | 1,830.0 | 2.69× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,376.6 | 884.1 | 2.69× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,029.7 | 383.0 | 2.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,188.1 | 441.9 | 2.69× faster |
| integer multiply | 3 elements, int64 | 376.7 | 140.1 | 2.69× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,161.5 | 432.0 | 2.69× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,734.3 | 40,426.7 | 2.69× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 150,750.7 | 56,048.0 | 2.69× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,258.7 | 40,244.7 | 2.69× faster |
| negative | 3 elements | 343.7 | 127.6 | 2.69× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 637.5 | 236.4 | 2.70× faster |
| squeeze | 1 × 3 | 307.8 | 114.2 | 2.70× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,392.0 | 886.8 | 2.70× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 873,841.6 | 323,881.6 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 997.5 | 369.7 | 2.70× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 277,631.3 | 102,613.7 | 2.71× faster |
| absolute | 1,024 elements | 627.4 | 231.8 | 2.71× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,853.5 | 1,792.5 | 2.71× faster |
| reshape | 3 elements | 696.8 | 257.3 | 2.71× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,618.9 | 44,864.2 | 2.71× faster |
| fmin.different | 3 elements | 438.7 | 161.8 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.7 | 449.3 | 2.71× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,391.2 | 881.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,973.5 | 1,833.5 | 2.71× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,409.8 | 519.6 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,181.0 | 4,854.5 | 2.72× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,288.5 | 1,947.4 | 2.72× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,407.1 | 18,192.5 | 2.72× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,784.1 | 8,021.0 | 2.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,159.4 | 426.9 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 985.1 | 362.5 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 983.9 | 362.1 | 2.72× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,406.0 | 884.6 | 2.72× faster |
| diagonal | 1 × 3 | 631.9 | 232.2 | 2.72× faster |
| bitwise invert | 3 elements | 344.7 | 126.6 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 976.8 | 358.8 | 2.72× faster |
| divmod | 3 elements | 942.8 | 346.1 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,512.6 | 2,023.1 | 2.72× faster |
| interp.unordered | 3 elements | 905.6 | 332.3 | 2.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,216.0 | 2,281.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,924.0 | 1,805.5 | 2.73× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,462.8 | 2,002.6 | 2.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 13,024.1 | 4,772.5 | 2.73× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,417.2 | 885.1 | 2.73× faster |
| diagonal | 32 × 32 | 635.5 | 232.7 | 2.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,670.4 | 9,758.8 | 2.73× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,467.4 | 1,999.1 | 2.73× faster |
| minimum | 3 elements | 392.0 | 143.3 | 2.74× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,268.9 | 463.4 | 2.74× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,400.2 | 511.4 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,351.0 | 3,048.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 688.2 | 251.2 | 2.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,725.2 | 994.6 | 2.74× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,069.1 | 4,769.3 | 2.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,755.5 | 9,759.7 | 2.74× faster |
| fliplr | 1,024 elements | 388.5 | 141.6 | 2.74× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,204.5 | 1,167.7 | 2.74× faster |
| left shift | 1,024 elements | 734.6 | 267.5 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.1 | 1,981.9 | 2.75× faster |
| absolute | 3 elements | 350.0 | 127.4 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,175.5 | 427.7 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,485.6 | 540.1 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.1 | 377.3 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,031.5 | 1,826.0 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,344.9 | 3,027.6 | 2.76× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 277,109.0 | 100,489.3 | 2.76× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 890.6 | 322.7 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 349.8 | 126.7 | 2.76× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,763.5 | 1,725.5 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,278.0 | 1,911.7 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 969.2 | 351.0 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,278.5 | 1,910.6 | 2.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,484.8 | 899.2 | 2.76× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,310.5 | 3,005.8 | 2.76× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,106.0 | 761.4 | 2.77× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 627.8 | 226.8 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,236.4 | 446.3 | 2.77× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,945.8 | 2,868.1 | 2.77× faster |
| operator.right shift | 1,024 elements | 853.0 | 307.9 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,183.5 | 426.9 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 973.6 | 351.2 | 2.77× faster |
| operator.right shift | 3 elements | 390.9 | 141.0 | 2.77× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 709.9 | 256.0 | 2.77× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 726.0 | 261.8 | 2.77× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 720.6 | 259.8 | 2.77× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,371.5 | 854.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,492.4 | 1,977.4 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 972.4 | 350.1 | 2.78× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,481.3 | 1,973.3 | 2.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,545.4 | 1,995.0 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,746.3 | 16,455.1 | 2.78× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,207.2 | 3,310.3 | 2.78× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 720.6 | 259.0 | 2.78× faster |
| floor | 1,024 elements | 629.8 | 226.3 | 2.78× faster |
| ceil | 1,024 elements | 670.3 | 240.8 | 2.78× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 275,345.3 | 98,862.7 | 2.79× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,331.4 | 2,990.9 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 972.4 | 348.8 | 2.79× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,417.6 | 508.1 | 2.79× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,152.1 | 1,487.0 | 2.79× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,567.5 | 919.1 | 2.79× faster |
| Arguments: repeat counts | 8 × 3, float64 | 854.1 | 305.7 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,340.8 | 1,910.9 | 2.79× faster |
| operator.xor | 1,024 elements | 717.5 | 256.5 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,580.1 | 1,994.8 | 2.80× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,489.4 | 1,961.1 | 2.80× faster |
| abs | 1,024 elements | 649.8 | 232.1 | 2.80× faster |
| integer greater equal | 3 elements, int64 | 364.7 | 130.3 | 2.80× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,787.5 | 4,922.8 | 2.80× faster |
| Contour: isfinite all | 2,048 elements | 1,529.2 | 545.7 | 2.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,528.0 | 901.9 | 2.80× faster |
| Arguments: interp boundaries | 8 elements | 1,452.8 | 518.1 | 2.80× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 625.6 | 223.1 | 2.80× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,519.0 | 1,967.8 | 2.80× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 724.0 | 257.9 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 980.5 | 349.0 | 2.81× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,219.5 | 3,637.9 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,139.5 | 1,828.0 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 966.6 | 343.8 | 2.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,019.8 | 362.7 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,076.3 | 382.3 | 2.82× faster |
| integer negative | 3 elements, int64 | 359.1 | 127.5 | 2.82× faster |
| integer greater | 3 elements, int64 | 364.4 | 129.3 | 2.82× faster |
| flip | 1,024 elements | 448.2 | 159.1 | 2.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,092.7 | 742.5 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.2 | 1,971.0 | 2.82× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 40,678.2 | 14,422.4 | 2.82× faster |
| bitwise xor | 3 elements | 393.8 | 139.6 | 2.82× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,240.9 | 14,259.4 | 2.82× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 417.0 | 147.7 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 995.5 | 352.5 | 2.82× faster |
| not equal | 3 elements | 377.0 | 133.3 | 2.83× faster |
| operator.left shift | 1,024 elements | 788.5 | 278.8 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 997.6 | 352.7 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 990.8 | 350.3 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 997.6 | 352.7 | 2.83× faster |
| Array method: prod | 3 elements | 657.1 | 232.1 | 2.83× faster |
| 2D vector component-wise division | pre-existing rows | 384.9 | 135.9 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,736.0 | 1,671.5 | 2.83× faster |
| fromiter | 1,024 elements | 25,755.7 | 9,087.6 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,002.2 | 353.0 | 2.84× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,446.9 | 509.5 | 2.84× faster |
| flip | 3 elements | 445.1 | 156.7 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 996.3 | 350.3 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,063.5 | 1,076.0 | 2.85× faster |
| integer less | 3 elements, int64 | 364.6 | 128.1 | 2.85× faster |
| Output reuse: add | 512 × 3, float64 | 1,043.8 | 366.6 | 2.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,566.0 | 901.0 | 2.85× faster |
| integer positive | 1,024 elements, int64 | 611.7 | 214.6 | 2.85× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,504.2 | 9,286.3 | 2.85× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,053.3 | 369.0 | 2.85× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,551.5 | 543.5 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,873.5 | 1,005.4 | 2.86× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,037.1 | 362.8 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 365.3 | 127.7 | 2.86× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,579.8 | 2,998.8 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,168.9 | 408.4 | 2.86× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,453.4 | 856.9 | 2.86× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,538.5 | 2,980.1 | 2.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.2 | 442.3 | 2.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,595.6 | 904.6 | 2.87× faster |
| around.decimals | 3 elements | 2,262.5 | 788.3 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 944.7 | 329.1 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 945.6 | 329.4 | 2.87× faster |
| abs | 3 elements | 365.6 | 127.3 | 2.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.7 | 399.0 | 2.87× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,372.9 | 4,652.4 | 2.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,414.9 | 492.2 | 2.87× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 276,061.0 | 96,011.7 | 2.88× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,413.4 | 491.2 | 2.88× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,414.0 | 491.4 | 2.88× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,535.4 | 880.8 | 2.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.1 | 399.6 | 2.88× faster |
| round.decimals | 3 elements | 2,280.7 | 792.2 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 949.9 | 329.9 | 2.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.7 | 395.7 | 2.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,544.8 | 536.2 | 2.88× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,520.8 | 2,957.4 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,016.9 | 352.9 | 2.88× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,094.0 | 726.2 | 2.88× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,323.9 | 6,354.8 | 2.88× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,178.5 | 1,448.2 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,073.0 | 371.9 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 952.4 | 329.9 | 2.89× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,548.3 | 536.1 | 2.89× faster |
| integer less equal | 3 elements, int64 | 378.9 | 131.1 | 2.89× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,312.6 | 147,170.6 | 2.89× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,834.0 | 5,824.6 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,066.7 | 368.7 | 2.89× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,094.4 | 1,415.2 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,018.0 | 351.8 | 2.89× faster |
| integer operator.add | 1,024 elements, int64 | 776.0 | 268.2 | 2.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,848.3 | 5,821.8 | 2.89× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,738.6 | 600.6 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,099.0 | 2,105.0 | 2.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,636.2 | 909.7 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,068.7 | 368.8 | 2.90× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,491.8 | 2,929.0 | 2.90× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,113.8 | 3,143.2 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,184.7 | 408.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,977.0 | 1,715.5 | 2.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,185.2 | 408.4 | 2.90× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 39,953.6 | 13,758.9 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 957.8 | 329.8 | 2.90× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,374.7 | 473.1 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,029.2 | 354.1 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.4 | 368.8 | 2.91× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,046.2 | 13,773.1 | 2.91× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 426,588.2 | 146,692.0 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 946.5 | 325.4 | 2.91× faster |
| 3D vector subtraction | pre-existing rows | 395.6 | 136.0 | 2.91× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,323.4 | 1,829.7 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,480.0 | 1,882.8 | 2.91× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,166.2 | 1,087.7 | 2.91× faster |
| integer equal | 3 elements, int64 | 375.9 | 129.1 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,065.7 | 366.1 | 2.91× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,247,609.0 | 1,115,492.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,199.5 | 2,127.0 | 2.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.4 | 443.0 | 2.91× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 208,113.0 | 71,294.8 | 2.92× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,642.0 | 2,960.2 | 2.92× faster |
| integer not equal | 3 elements, int64 | 376.9 | 129.1 | 2.92× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,668.6 | 13,922.0 | 2.92× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,560.9 | 2,930.2 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,478.4 | 1,873.5 | 2.92× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,092.9 | 373.1 | 2.93× faster |
| Output reuse: add | 1,024 elements, packed float64 | 804.0 | 274.2 | 2.93× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 241,139,363.7 | 82,244,760.2 | 2.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.5 | 443.4 | 2.93× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,760.1 | 2,985.7 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.0 | 1,862.9 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 974.4 | 331.8 | 2.94× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 209,243.1 | 71,236.0 | 2.94× faster |
| greater | 3 elements | 379.3 | 129.1 | 2.94× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,661.9 | 2,947.5 | 2.94× faster |
| 3D vector addition | pre-existing rows | 399.0 | 135.7 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,900.7 | 986.2 | 2.94× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,390.4 | 1,832.6 | 2.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,663.8 | 905.3 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 355.9 | 120.9 | 2.94× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,795.4 | 1,629.3 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,889.5 | 1,661.0 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 964.0 | 327.4 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,843.4 | 964.6 | 2.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,018.7 | 345.4 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 354.8 | 120.3 | 2.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,473.0 | 1,854.8 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 391.9 | 132.8 | 2.95× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,517.1 | 1,867.3 | 2.95× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,378.0 | 804.5 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,131.7 | 1,395.7 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 395.7 | 133.7 | 2.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,005.0 | 339.2 | 2.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 978.1 | 330.0 | 2.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,758.0 | 1,265.5 | 2.97× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,118.8 | 1,049.5 | 2.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,059.9 | 356.7 | 2.97× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,175.5 | 1,404.5 | 2.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,064.2 | 357.7 | 2.97× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,553.7 | 1,866.2 | 2.98× faster |
| less equal | 3 elements | 391.7 | 131.6 | 2.98× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 726.9 | 244.1 | 2.98× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,101.4 | 1,376.6 | 2.98× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,552.0 | 1,862.0 | 2.98× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,771.1 | 145,664.6 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 966.8 | 323.8 | 2.99× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 435,079.2 | 145,613.0 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,083.3 | 361.3 | 3.00× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,592.7 | 1,864.7 | 3.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 744.8 | 248.2 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,080.3 | 359.8 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 978.2 | 325.6 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,073.0 | 1,022.6 | 3.01× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 675.6 | 224.7 | 3.01× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,059.5 | 685.0 | 3.01× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,407.3 | 1,796.8 | 3.01× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,405.0 | 22,387.8 | 3.01× faster |
| integer operator.negative | 3 elements, int64 | 361.8 | 120.1 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 980.0 | 325.4 | 3.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.2 | 439.3 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,086.8 | 360.8 | 3.01× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,516.7 | 6,136.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,892.0 | 2,945.5 | 3.02× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,410.5 | 467.2 | 3.02× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,393.1 | 461.1 | 3.02× faster |
| fliplr | 3 elements | 387.7 | 128.2 | 3.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 412.1 | 136.1 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 1,032.0 | 340.7 | 3.03× faster |
| subtract | 1,024 elements | 833.1 | 274.8 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 956.4 | 315.4 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,670.8 | 1,540.0 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,088.2 | 358.7 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,120.6 | 1,027.9 | 3.04× faster |
| random.rand | 3 elements | 566.7 | 186.6 | 3.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.8 | 439.1 | 3.04× faster |
| 2D vector negation | pre-existing rows | 365.5 | 120.3 | 3.04× faster |
| 3D vector negation | pre-existing rows | 366.0 | 120.4 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 957.4 | 314.3 | 3.05× faster |
| Arguments: argsort axis | 512 × 3, float64 | 26,236.7 | 8,611.9 | 3.05× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,149,351.8 | 705,112.6 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 961.7 | 315.4 | 3.05× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,128.2 | 2,665.1 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 962.1 | 315.5 | 3.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,506.8 | 6,065.2 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 974.3 | 319.2 | 3.05× faster |
| integer operator.positive | 1,024 elements, int64 | 615.5 | 201.5 | 3.05× faster |
| integer operator.positive | 3 elements, int64 | 367.4 | 120.1 | 3.06× faster |
| greater equal | 3 elements | 397.7 | 129.9 | 3.06× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,204.5 | 1,046.4 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,168.3 | 381.4 | 3.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,659.8 | 541.7 | 3.06× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,333.5 | 1,088.0 | 3.06× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,130.1 | 368.4 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,633.5 | 1,184.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,115.5 | 2,971.5 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,166.3 | 1,031.9 | 3.07× faster |
| less | 3 elements | 395.5 | 128.8 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,119.6 | 1,016.2 | 3.07× faster |
| operator.left shift | 3 elements | 426.7 | 138.9 | 3.07× faster |
| normalize | 1,024 elements | 2,747.6 | 894.5 | 3.07× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,635.9 | 1,832.8 | 3.07× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,645.4 | 1,834.4 | 3.08× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.6 | 408.7 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,640.1 | 1,506.6 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 965.7 | 313.5 | 3.08× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,722.6 | 29,450.5 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,155.7 | 1,024.1 | 3.08× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,785.7 | 3,819.4 | 3.09× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,131.8 | 1,014.8 | 3.09× faster |
| Arguments: fromiter count | 512 Python integers | 12,589.4 | 4,079.3 | 3.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,129.8 | 365.9 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 984.9 | 318.9 | 3.09× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,111.0 | 24,953.5 | 3.09× faster |
| bool | scalar 1,024 | 261.1 | 84.5 | 3.09× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,043.5 | 984.2 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 974.6 | 315.1 | 3.09× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,734.7 | 2,499.9 | 3.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,639.6 | 3,109.9 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.0 | 361.6 | 3.10× faster |
| integer operator.invert | 3 elements, int64 | 366.5 | 118.2 | 3.10× faster |
| sort | 3 elements, non-monotonic | 852.6 | 274.8 | 3.10× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,512.1 | 487.2 | 3.10× faster |
| sign | 1,024 elements | 1,221.5 | 393.3 | 3.11× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,350.1 | 434.6 | 3.11× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,195.0 | 384.6 | 3.11× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 977.7 | 314.6 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 990.4 | 318.6 | 3.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 776.4 | 249.6 | 3.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.4 | 439.1 | 3.11× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,347.0 | 140,104.4 | 3.11× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,019,626.4 | 327,333.6 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 986.7 | 316.3 | 3.12× faster |
| inner | 1,024 elements | 893.5 | 286.3 | 3.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,149.3 | 367.9 | 3.12× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 438,527.2 | 140,366.4 | 3.12× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,315.8 | 421.2 | 3.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,578.3 | 4,342.0 | 3.13× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,767.7 | 1,204.3 | 3.13× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,412.2 | 770.8 | 3.13× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,104.7 | 992.0 | 3.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,153.5 | 368.5 | 3.13× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,285.4 | 410.6 | 3.13× faster |
| bool | scalar 3 | 258.5 | 82.6 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,148.4 | 1,004.8 | 3.13× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,486.0 | 793.1 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,356.2 | 5,845.9 | 3.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 429.6 | 136.8 | 3.14× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,360.6 | 7,117.1 | 3.14× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 146,105.0 | 46,502.7 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,148.7 | 365.6 | 3.14× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,696.9 | 10,722.5 | 3.14× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,727.7 | 2,457.2 | 3.14× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,531.7 | 2,710.9 | 3.15× faster |
| 3D vector component-wise division | pre-existing rows | 429.8 | 136.6 | 3.15× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,168.4 | 1,959.7 | 3.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,717.1 | 1,180.8 | 3.15× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 964.6 | 306.3 | 3.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,152.7 | 366.0 | 3.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,425,355.0 | 452,226.2 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,874.0 | 1,545.5 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,178.0 | 1,006.5 | 3.16× faster |
| ix | 1,024 elements | 2,002.1 | 633.6 | 3.16× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,059.3 | 60,119.6 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,166.4 | 5,745.9 | 3.16× faster |
| integer operator.less equal | 3 elements, int64 | 392.5 | 124.1 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,181.2 | 5,744.2 | 3.17× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,182.9 | 2,583.8 | 3.17× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,821.0 | 890.5 | 3.17× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,951.4 | 59,958.5 | 3.17× faster |
| equal | 3 elements | 417.6 | 131.8 | 3.17× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,980.1 | 59,952.3 | 3.17× faster |
| where | 3 elements | 814.3 | 256.8 | 3.17× faster |
| copy | 3 elements | 445.9 | 140.6 | 3.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 424.2 | 133.7 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,066.8 | 336.1 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,071.5 | 1,912.0 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,067.9 | 336.0 | 3.18× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,813.1 | 885.2 | 3.18× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,079.6 | 59,807.0 | 3.18× faster |
| clip | 1,024 elements | 2,525.4 | 794.2 | 3.18× faster |
| Arguments: diag offset | 512 × 3, float64 | 908.2 | 285.3 | 3.18× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,760.8 | 2,438.1 | 3.18× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,056.5 | 1,588.5 | 3.18× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 461,233.1 | 144,810.8 | 3.19× faster |
| rollaxis | 16 × 64 | 665.3 | 208.7 | 3.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,113.0 | 1,603.5 | 3.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,934.0 | 1,543.5 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,066.3 | 333.5 | 3.20× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,386.2 | 1,683.6 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,118.0 | 1,911.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,069.3 | 333.9 | 3.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 437.8 | 136.7 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,130.3 | 1,601.3 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,156.7 | 360.9 | 3.20× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,196.4 | 54,657.4 | 3.21× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,365.2 | 425.7 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,077.1 | 335.8 | 3.21× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,742.1 | 54,475.8 | 3.21× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,599.8 | 172,870.3 | 3.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,462.2 | 1,079.1 | 3.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 982.4 | 306.1 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 434.6 | 135.3 | 3.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.4 | 411.3 | 3.21× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,878.3 | 4,314.3 | 3.22× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,944.8 | 4,334.8 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,155.6 | 359.0 | 3.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,035.9 | 943.1 | 3.22× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,359.9 | 172,401.1 | 3.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,073.2 | 953.9 | 3.22× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,150.0 | 172,290.4 | 3.22× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,556.9 | 793.3 | 3.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,215.8 | 4,719.8 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,115.0 | 1,586.5 | 3.22× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,712.8 | 2,391.6 | 3.22× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,921.1 | 1,525.9 | 3.23× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,326.1 | 6,910.1 | 3.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,021,755.0 | 935,245.4 | 3.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,749.3 | 2,398.2 | 3.23× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,091.2 | 171,734.9 | 3.23× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 357.3 | 110.5 | 3.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.3 | 370.7 | 3.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.8 | 408.7 | 3.23× faster |
| hstack | 1,024 elements | 1,884.7 | 582.6 | 3.23× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,618.0 | 171,421.0 | 3.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,884.5 | 1,200.5 | 3.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,239.6 | 382.6 | 3.24× faster |
| array equal | 1,024 elements | 1,804.7 | 557.0 | 3.24× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.6 | 409.3 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 360.0 | 3.24× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,566.0 | 171,327.6 | 3.24× faster |
| Arguments: diag offset | 8 × 3, float64 | 880.7 | 271.5 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,080.3 | 333.0 | 3.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,229.6 | 4,693.7 | 3.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,325.4 | 5,331.4 | 3.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.2 | 370.5 | 3.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 189,205.7 | 58,141.1 | 3.25× faster |
| Output reuse: floor divide | 8 × 3, float64 | 815.4 | 250.4 | 3.26× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,396.1 | 428.6 | 3.26× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,358.4 | 5,324.6 | 3.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,178.6 | 361.4 | 3.26× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,511.7 | 57,781.4 | 3.26× faster |
| trace | 1 × 3 | 1,025.8 | 314.3 | 3.26× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,814.2 | 2,392.2 | 3.27× faster |
| logical not | 1,024 elements | 1,101.0 | 336.9 | 3.27× faster |
| 2D vector addition | pre-existing rows | 441.6 | 135.0 | 3.27× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,553.8 | 57,605.3 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.4 | 382.8 | 3.27× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,596.6 | 487.5 | 3.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,749.4 | 839.1 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.2 | 383.3 | 3.28× faster |
| operator.xor | 3 elements | 437.5 | 133.5 | 3.28× faster |
| rollaxis | 1 × 3 | 666.3 | 203.3 | 3.28× faster |
| broadcast arrays | 3 elements | 1,203.9 | 367.2 | 3.28× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,754.4 | 839.9 | 3.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,189.6 | 362.2 | 3.28× faster |
| argwhere | 1,024 elements | 5,206.2 | 1,583.1 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,164.0 | 1,570.0 | 3.29× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,966.1 | 53,139.7 | 3.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,865.1 | 2,385.8 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.2 | 381.6 | 3.30× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,800.2 | 13,573.8 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,079.3 | 326.9 | 3.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 602.6 | 182.5 | 3.30× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,021.6 | 612.2 | 3.30× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,759.1 | 11,728.1 | 3.30× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,149.4 | 52,986.4 | 3.31× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,413.0 | 112,051.8 | 3.31× faster |
| squared length | 1,024 elements | 772.6 | 233.5 | 3.31× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 898.5 | 271.4 | 3.31× faster |
| integer operator.add | 3 elements, int64 | 439.8 | 132.8 | 3.31× faster |
| Arguments: full like array fill | 8 × 3, float64 | 802.4 | 242.1 | 3.31× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,627.7 | 41,223.7 | 3.31× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,853.6 | 11,718.8 | 3.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,123.0 | 1,544.0 | 3.32× faster |
| trace | 32 × 32 | 1,059.9 | 319.3 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,086.8 | 327.4 | 3.32× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,752.9 | 6,854.0 | 3.32× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,515.3 | 1,661.3 | 3.32× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,385.0 | 1,018.4 | 3.32× faster |
| integer operator.greater | 3 elements, int64 | 405.7 | 121.8 | 3.33× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,918.9 | 11,684.0 | 3.33× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 483,269.7 | 145,060.6 | 3.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,942.2 | 2,382.7 | 3.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,387.4 | 1,616.0 | 3.33× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,517.1 | 754.8 | 3.33× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,526.7 | 5,554.9 | 3.34× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,921,786.0 | 576,177.0 | 3.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 486,945.6 | 145,972.7 | 3.34× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,909.7 | 13,447.7 | 3.34× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,210.5 | 661.5 | 3.34× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.2 | 334.8 | 3.35× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,359.6 | 8,769.8 | 3.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,516.0 | 452.5 | 3.35× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,788.4 | 127,273.8 | 3.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 40,126.2 | 11,964.4 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.1 | 323.5 | 3.35× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,578.6 | 768.3 | 3.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.6 | 381.3 | 3.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,126.6 | 335.1 | 3.36× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,422.5 | 423.2 | 3.36× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,650.9 | 8,521.7 | 3.36× faster |
| mod | 1,024 elements | 8,090.2 | 2,405.5 | 3.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,127.8 | 335.1 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,814.7 | 539.2 | 3.37× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,575.8 | 468.0 | 3.37× faster |
| cumsum | 1,024 elements | 3,979.3 | 1,181.5 | 3.37× faster |
| remainder | 1,024 elements | 8,096.6 | 2,402.6 | 3.37× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,647.6 | 785.5 | 3.37× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,925.0 | 13,326.3 | 3.37× faster |
| ix | 3 elements | 2,012.0 | 596.5 | 3.37× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,621.3 | 1,073.2 | 3.37× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,221.3 | 13,400.3 | 3.37× faster |
| copy | 1,024 elements | 725.2 | 214.9 | 3.38× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,580.0 | 764.3 | 3.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,725.2 | 5,839.8 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,135.2 | 336.0 | 3.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,158.8 | 2,414.8 | 3.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,104.4 | 326.9 | 3.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.1 | 406.0 | 3.38× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,477.9 | 1,028.8 | 3.38× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,663.3 | 787.7 | 3.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,800.9 | 11,474.3 | 3.38× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,193.0 | 13,359.3 | 3.38× faster |
| integer operator.equal | 3 elements, int64 | 422.0 | 124.7 | 3.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,193.3 | 2,716.8 | 3.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,186.3 | 2,418.6 | 3.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.5 | 380.2 | 3.39× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,011.0 | 593.2 | 3.39× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,580.2 | 761.1 | 3.39× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,885.9 | 11,762.3 | 3.39× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,666.3 | 786.2 | 3.39× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,952,300.8 | 575,661.4 | 3.39× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,579.8 | 760.7 | 3.39× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,555.9 | 458.5 | 3.39× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,424.5 | 419.6 | 3.39× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,761.8 | 813.2 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,011.8 | 1,180.9 | 3.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 137,322.3 | 40,375.3 | 3.40× faster |
| interp.unordered | 1,024 elements | 61,418.5 | 18,037.7 | 3.41× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 137,725.0 | 40,429.0 | 3.41× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,214.6 | 2,704.0 | 3.41× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 484,606.7 | 142,199.3 | 3.41× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 619,405.8 | 181,718.2 | 3.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,142.7 | 335.2 | 3.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,145.6 | 336.0 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,998.0 | 13,489.0 | 3.41× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 45,506.7 | 13,343.0 | 3.41× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,940.0 | 4,084.0 | 3.41× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 46,007.3 | 13,469.7 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 487,980.2 | 142,848.9 | 3.42× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,272.1 | 372.4 | 3.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 628.3 | 183.9 | 3.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,225.5 | 2,698.6 | 3.42× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,121.2 | 18,460.0 | 3.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,385.5 | 4,499.5 | 3.42× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,108.8 | 324.1 | 3.42× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,650.4 | 774.6 | 3.42× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,779.6 | 812.3 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,779.7 | 2,272.4 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,783.1 | 2,272.8 | 3.42× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 45,599.3 | 13,314.0 | 3.42× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,128.4 | 2,664.3 | 3.43× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,004.5 | 4,086.8 | 3.43× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,150.0 | 2,670.1 | 3.43× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,634.4 | 768.6 | 3.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,381.4 | 5,360.3 | 3.43× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,024.2 | 590.2 | 3.43× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,152.3 | 1,210.3 | 3.43× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,690.3 | 783.7 | 3.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,965.3 | 59,068.8 | 3.44× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,753.5 | 3,996.8 | 3.44× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,952.1 | 1,438.7 | 3.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,417.5 | 2,444.0 | 3.44× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,630.8 | 1,054.0 | 3.44× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,163.6 | 2,659.8 | 3.45× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 635.0 | 184.3 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,085.7 | 315.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,969.5 | 1,151.5 | 3.45× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,254.1 | 11,677.2 | 3.45× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,634.8 | 474.1 | 3.45× faster |
| Output reuse: divide | 8 × 3, float64 | 601.0 | 174.3 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,059.5 | 1,177.1 | 3.45× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,925.9 | 58,839.0 | 3.45× faster |
| Array method: min | 1,024 elements | 751.5 | 217.8 | 3.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,952.2 | 855.3 | 3.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,144.3 | 3,517.4 | 3.45× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,067.0 | 598.4 | 3.45× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,549.5 | 9,419.3 | 3.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,759.0 | 1,087.5 | 3.46× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,725.8 | 3,965.2 | 3.46× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,591.9 | 9,412.3 | 3.46× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,915.6 | 11,517.0 | 3.47× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 372,356.8 | 107,413.6 | 3.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,181.9 | 340.8 | 3.47× faster |
| copysign | 1,024 elements | 1,344.9 | 387.5 | 3.47× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 760.5 | 219.0 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,835.2 | 5,422.2 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,521.9 | 4,467.8 | 3.47× faster |
| integer operator.not equal | 3 elements, int64 | 425.0 | 122.3 | 3.47× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,678.0 | 770.8 | 3.47× faster |
| unique: return index | 512 elements | 14,337.0 | 4,124.7 | 3.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 611.4 | 175.9 | 3.48× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,359.4 | 11,606.5 | 3.48× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,869.5 | 537.3 | 3.48× faster |
| Output reuse: fmin | 8 × 3, float64 | 645.5 | 185.3 | 3.48× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,002.4 | 574.5 | 3.49× faster |
| broadcast arrays | 1,024 elements | 1,250.9 | 358.2 | 3.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,200.6 | 2,347.6 | 3.49× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 36,970.8 | 10,579.0 | 3.49× faster |
| diag | 3 elements | 1,105.4 | 316.3 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 970.6 | 277.6 | 3.50× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,533.1 | 1,009.9 | 3.50× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,985.9 | 1,996.5 | 3.50× faster |
| in-place multiply | 1,024 elements | 1,289.5 | 368.5 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,144.7 | 326.7 | 3.50× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 615,612.8 | 175,694.6 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,146.0 | 326.4 | 3.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,617.0 | 2,452.5 | 3.51× faster |
| integer operator.less | 3 elements, int64 | 434.4 | 123.6 | 3.51× faster |
| count nonzero | 1,024 elements | 797.4 | 226.8 | 3.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.1 | 349.0 | 3.52× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,119.4 | 10,557.1 | 3.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.4 | 349.4 | 3.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,145.5 | 4,590.4 | 3.52× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,057.5 | 584.9 | 3.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,322.6 | 11,460.0 | 3.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,188.7 | 337.8 | 3.52× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,865.3 | 1,096.9 | 3.52× faster |
| operator.matmul | 1,024 elements | 872.6 | 247.2 | 3.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.4 | 338.1 | 3.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 618.6 | 175.2 | 3.53× faster |
| array equiv | 1,024 elements | 2,035.4 | 576.3 | 3.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,146.7 | 324.4 | 3.53× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,698.3 | 763.3 | 3.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,156.9 | 327.2 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,281.6 | 12,517.3 | 3.54× faster |
| flatnonzero | 3 elements | 977.5 | 276.3 | 3.54× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,911.9 | 539.9 | 3.54× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 640,125.8 | 180,696.0 | 3.54× faster |
| integer operator.greater equal | 3 elements, int64 | 438.4 | 123.7 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,490.6 | 1,549.2 | 3.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,515.0 | 427.3 | 3.55× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,886.6 | 1,096.0 | 3.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,234.2 | 347.9 | 3.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,982.9 | 6,193.7 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.2 | 348.8 | 3.55× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,145.8 | 322.7 | 3.55× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,024.8 | 3,948.2 | 3.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,492.6 | 1,545.8 | 3.55× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,985.8 | 3,935.3 | 3.55× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,080.9 | 3,961.9 | 3.55× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,520.2 | 990.3 | 3.55× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,108.7 | 10,431.4 | 3.56× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,220.2 | 2,308.8 | 3.56× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,932.5 | 542.7 | 3.56× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 574,133.0 | 161,146.4 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,093.5 | 1,148.0 | 3.57× faster |
| diag | 32 elements | 1,485.2 | 416.4 | 3.57× faster |
| intp | scalar 1,024 | 293.9 | 82.4 | 3.57× faster |
| Array method: all | 1,024 elements | 1,280.7 | 358.9 | 3.57× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,011.7 | 563.6 | 3.57× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 22,048.5 | 6,176.8 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 644.7 | 180.5 | 3.57× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,523.9 | 426.7 | 3.57× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,745.6 | 768.4 | 3.57× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,784.5 | 6,094.3 | 3.57× faster |
| vstack | 1,024 elements | 2,538.6 | 709.7 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,800.1 | 56,971.0 | 3.58× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,303.4 | 643.6 | 3.58× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,737.3 | 764.1 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,034.3 | 288.7 | 3.58× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,060.7 | 1,132.8 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,427.2 | 56,739.5 | 3.59× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,068.2 | 56,636.4 | 3.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,516.9 | 422.7 | 3.59× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,723.6 | 56,739.8 | 3.59× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 701.9 | 195.4 | 3.59× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 68,039,667.3 | 18,903,969.5 | 3.60× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,645.6 | 734.8 | 3.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 706.5 | 196.1 | 3.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 648.5 | 179.9 | 3.61× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,894.5 | 525.4 | 3.61× faster |
| Arguments: sort axis | 512 × 3, float64 | 29,058.5 | 8,055.1 | 3.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,557.9 | 431.8 | 3.61× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,329.2 | 56,312.3 | 3.61× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,881.1 | 520.8 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.7 | 347.4 | 3.61× faster |
| Array method: max | 1,024 elements | 766.3 | 211.9 | 3.62× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,911.0 | 804.9 | 3.62× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,932.9 | 16,843.7 | 3.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,077.4 | 56,081.1 | 3.62× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,978.0 | 6,068.0 | 3.62× faster |
| Output reuse: add | 8 × 3, float64 | 622.9 | 171.9 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,046.2 | 288.5 | 3.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,407.3 | 2,041.4 | 3.63× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 612,967.8 | 168,827.2 | 3.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,491.7 | 2,063.2 | 3.63× faster |
| Contour: column slice add | 40 × 2, float64 | 957.2 | 263.3 | 3.64× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,676.2 | 735.5 | 3.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,386.3 | 1,204.8 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,074.6 | 295.0 | 3.64× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 301,654.4 | 82,697.8 | 3.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 711.8 | 195.1 | 3.65× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,859.4 | 6,263.0 | 3.65× faster |
| full | 1,024 elements | 1,066.2 | 292.0 | 3.65× faster |
| Output reuse: multiply | 8 × 3, float64 | 629.6 | 172.4 | 3.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,368.5 | 1,196.2 | 3.65× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,687.1 | 735.6 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,979.4 | 1,362.7 | 3.65× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,947.4 | 532.8 | 3.65× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 373,444.0 | 102,178.4 | 3.65× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 301,351.0 | 82,441.8 | 3.66× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,515.5 | 414.5 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,044.7 | 285.7 | 3.66× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,333.4 | 364.5 | 3.66× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,112.1 | 1,942.8 | 3.66× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,479.0 | 404.0 | 3.66× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,128.2 | 581.2 | 3.66× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,370.6 | 647.2 | 3.66× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 149,407.0 | 40,776.0 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,055.0 | 287.9 | 3.66× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,916.1 | 795.5 | 3.67× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 389,355.6 | 106,196.7 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,054.2 | 287.5 | 3.67× faster |
| Contour: multiply row | 31 × 3, float64 | 1,082.7 | 295.2 | 3.67× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 389,176.4 | 106,058.1 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 907.9 | 247.2 | 3.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,281.1 | 1,437.2 | 3.67× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,946.6 | 6,242.2 | 3.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 387,768.9 | 105,453.2 | 3.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,843.0 | 54,612.0 | 3.68× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,703.9 | 735.0 | 3.68× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,139.7 | 1,940.4 | 3.68× faster |
| integer true divide | 1,024 elements, int64 | 2,405.4 | 653.3 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,042.6 | 283.0 | 3.68× faster |
| integer divide | 1,024 elements, int64 | 2,408.4 | 653.3 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,052.7 | 285.5 | 3.69× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,597.3 | 3,142.8 | 3.69× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,709.5 | 734.3 | 3.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,276.7 | 345.9 | 3.69× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 389,388.7 | 105,500.3 | 3.69× faster |
| matmul | 1,024 elements | 899.2 | 243.6 | 3.69× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,806.1 | 1,030.6 | 3.69× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 301,132.6 | 81,532.0 | 3.69× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,273,224.7 | 344,134.7 | 3.70× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 381,187.8 | 103,000.6 | 3.70× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,147.1 | 16,783.1 | 3.70× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 750.5 | 202.5 | 3.71× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,418.2 | 5,507.6 | 3.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,942.9 | 1,332.4 | 3.71× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 773.5 | 208.5 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 724.9 | 195.4 | 3.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,017.8 | 1,352.5 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,607.5 | 971.9 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 725.0 | 195.3 | 3.71× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,791.7 | 1,021.3 | 3.71× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,632.1 | 3,401.5 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,785.6 | 1,019.2 | 3.71× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 203,655.6 | 54,745.4 | 3.72× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,568.3 | 3,102.7 | 3.73× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,106.2 | 1,905.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,128.7 | 302.5 | 3.73× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,433.9 | 1,990.5 | 3.73× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,593.0 | 13,007.9 | 3.74× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,275,610.7 | 341,421.0 | 3.74× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,599.1 | 427.8 | 3.74× faster |
| Array method: sum | 1,024 elements | 807.4 | 216.0 | 3.74× faster |
| Output reuse: argmax | 8 × 3, float64 | 913.2 | 244.3 | 3.74× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,964.6 | 6,408.7 | 3.74× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,847,003.2 | 493,710.8 | 3.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,112.8 | 1,900.2 | 3.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,045.5 | 1,347.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,139.3 | 304.1 | 3.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,077.9 | 1,355.3 | 3.75× faster |
| Output reuse: round | 512 × 3, float64 | 1,443.8 | 385.0 | 3.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,572.9 | 6,286.5 | 3.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,097.6 | 1,358.7 | 3.75× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,837,421.2 | 489,313.8 | 3.76× faster |
| squared distance | 1,024 elements | 1,682.9 | 448.1 | 3.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,955.3 | 1,319.0 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,120.8 | 1,362.1 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,733.5 | 1,524.9 | 3.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 731.5 | 194.5 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,989.9 | 1,325.6 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,679.7 | 1,774.3 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,382.0 | 1,429.2 | 3.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,812.3 | 481.2 | 3.77× faster |
| 2D vector cross product | pre-existing rows | 446.0 | 118.4 | 3.77× faster |
| positive | 1,024 elements | 838.3 | 222.5 | 3.77× faster |
| intp | scalar 3 | 308.8 | 81.9 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,275.2 | 1,133.9 | 3.77× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,136.7 | 1,627.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,217.5 | 1,383.0 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,331.4 | 1,413.0 | 3.77× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 94,108.3 | 24,933.7 | 3.77× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 751,042.4 | 198,909.2 | 3.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,224.4 | 324.3 | 3.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,705.8 | 114,014.9 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,310.0 | 1,140.5 | 3.78× faster |
| int64 | scalar 1,024 | 313.3 | 82.9 | 3.78× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 730.0 | 193.0 | 3.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,325.8 | 1,407.0 | 3.79× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 301,996.8 | 79,755.6 | 3.79× faster |
| Arguments: full dtype | 8 × 3, int64 | 934.6 | 246.8 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,724.5 | 1,510.4 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 927.3 | 244.6 | 3.79× faster |
| Array method: min | 3 elements | 581.4 | 153.3 | 3.79× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,475.1 | 8,564.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,168.3 | 308.0 | 3.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,882.0 | 7,610.5 | 3.80× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,811.1 | 740.6 | 3.80× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 732.5 | 193.0 | 3.80× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,805.4 | 738.8 | 3.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 432,737.3 | 113,937.3 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,135.2 | 1,351.8 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,231.3 | 324.0 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,157.1 | 1,356.8 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,764.0 | 990.3 | 3.80× faster |
| int64 | scalar 3 | 308.4 | 81.1 | 3.80× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,664.6 | 3,592.9 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,764.9 | 1,778.5 | 3.80× faster |
| Contour: multiply row | 32 × 3, float64 | 1,087.2 | 285.8 | 3.80× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,426.6 | 1,951.5 | 3.81× faster |
| array equal | 3 elements | 1,282.3 | 336.8 | 3.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,470.0 | 648.6 | 3.81× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,116.6 | 292.9 | 3.81× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,870.6 | 752.9 | 3.81× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 44,426.4 | 11,652.1 | 3.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,807.4 | 1,785.3 | 3.81× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,082.5 | 283.8 | 3.81× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,229.7 | 846.3 | 3.82× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 579,998.0 | 151,914.2 | 3.82× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,868.7 | 751.3 | 3.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,799.5 | 1,780.4 | 3.82× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,111.9 | 291.0 | 3.82× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,782.0 | 8,576.6 | 3.82× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,489,276.4 | 650,860.6 | 3.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,175.8 | 307.3 | 3.83× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 660,314.0 | 172,590.6 | 3.83× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,843.5 | 742.7 | 3.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,214.9 | 317.3 | 3.83× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,915.0 | 760.9 | 3.83× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,916.9 | 4,412.8 | 3.83× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,869.2 | 747.8 | 3.84× faster |
| Output reuse: all | 512 × 3, float64 | 8,587.3 | 2,235.6 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,312.0 | 1,382.0 | 3.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,186.0 | 23,454.7 | 3.85× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,887.7 | 751.0 | 3.85× faster |
| ones | 1,024 elements | 1,088.0 | 282.9 | 3.85× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,412,938.7 | 367,200.7 | 3.85× faster |
| repeat | 1,024 elements | 2,984.5 | 775.1 | 3.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,222.8 | 317.5 | 3.85× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 829.3 | 215.1 | 3.86× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,936.9 | 760.6 | 3.86× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,867.4 | 742.6 | 3.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,530.7 | 23,439.0 | 3.86× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,309.8 | 339.1 | 3.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,128.1 | 1,326.3 | 3.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,164.7 | 23,571.7 | 3.87× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,792.3 | 721.7 | 3.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,459.7 | 23,377.3 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,038.5 | 268.3 | 3.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,997.2 | 1,031.5 | 3.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,330.5 | 1,375.5 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,919.0 | 2,042.5 | 3.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 559,888.8 | 144,120.4 | 3.88× faster |
| full like | 1,024 elements | 1,233.5 | 317.2 | 3.89× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,828,309.4 | 470,134.2 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,693.7 | 949.4 | 3.89× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,808.5 | 721.8 | 3.89× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,748.6 | 1,732.1 | 3.90× faster |
| Contour: multiply row | 40 × 2, float64 | 1,102.7 | 283.0 | 3.90× faster |
| Contour: multiply row | 36 × 2, float64 | 1,086.7 | 278.8 | 3.90× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,817.9 | 722.6 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,038.5 | 3.90× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 190,483.3 | 48,832.2 | 3.90× faster |
| floor divide | 1,024 elements | 9,613.9 | 2,464.2 | 3.90× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,791.5 | 715.5 | 3.90× faster |
| mean: empty rows | 10,000 elements | 13,908.3 | 3,563.6 | 3.90× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,113.6 | 285.3 | 3.90× faster |
| Output reuse: equal | 8 × 3, float64 | 632.7 | 162.1 | 3.90× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,790.0 | 1,739.0 | 3.90× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,803.7 | 717.4 | 3.91× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,475.4 | 632.8 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,051.0 | 268.5 | 3.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,056.5 | 6,401.0 | 3.91× faster |
| Output reuse: right shift | 8 × 3, int64 | 699.8 | 178.7 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,282.3 | 1,092.0 | 3.92× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,369.0 | 23,044.7 | 3.92× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,690.7 | 939.6 | 3.93× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 757.0 | 192.5 | 3.93× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,738.8 | 95,524.2 | 3.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 2,084.5 | 3.93× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,237.7 | 15,801.9 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,266.5 | 1,082.5 | 3.94× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,868.7 | 23,048.3 | 3.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 62,367.9 | 15,804.0 | 3.95× faster |
| Output reuse: less | 8 × 3, float64 | 631.5 | 160.0 | 3.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 701.6 | 177.7 | 3.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 699.2 | 177.0 | 3.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,539.0 | 1,148.5 | 3.95× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,854,792.4 | 469,059.0 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,225.7 | 1,068.6 | 3.95× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,849.4 | 720.0 | 3.96× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,423.5 | 95,352.0 | 3.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 642.1 | 162.1 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 529.4 | 133.6 | 3.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 630.7 | 159.2 | 3.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,144.5 | 6,345.0 | 3.96× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,091.5 | 109,280.9 | 3.96× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,716.7 | 937.5 | 3.96× faster |
| Contour: assign row | 40 × 2, float64 | 280.7 | 70.8 | 3.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,975.0 | 6,299.0 | 3.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,689.1 | 930.4 | 3.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,499.0 | 4,409.2 | 3.97× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,842.3 | 12,545.0 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,790.0 | 94,794.3 | 3.97× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,944.4 | 1,243.9 | 3.97× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 91,113.7 | 22,921.3 | 3.98× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,979.5 | 1,001.1 | 3.98× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 36,793.5 | 9,251.5 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 866.4 | 217.8 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 862.1 | 216.7 | 3.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,314,227.2 | 581,650.4 | 3.98× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,379.3 | 94,590.8 | 3.98× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,612,897.0 | 405,225.3 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,690.2 | 3,187.8 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,797.8 | 3,213.3 | 3.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,723.9 | 934.6 | 3.98× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,619.9 | 908.4 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 91,257.0 | 22,899.3 | 3.99× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,898,919.0 | 1,228,670.8 | 3.99× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 705.9 | 177.0 | 3.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,986.4 | 999.7 | 3.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,576.2 | 3,152.3 | 3.99× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,962.0 | 1,243.7 | 3.99× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,126.2 | 77,432.8 | 3.99× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,136.0 | 8,048.4 | 3.99× faster |
| Contour: multiply row | 48 × 2, float64 | 1,151.1 | 288.2 | 3.99× faster |
| Arguments: ones dtype | 8 × 3, int64 | 880.1 | 220.4 | 3.99× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 36,930.6 | 9,237.1 | 4.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 434,400.4 | 108,553.0 | 4.00× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,095.2 | 8,016.2 | 4.00× faster |
| operator.divmod | 1,024 elements | 10,148.2 | 2,534.0 | 4.00× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 36,935.0 | 9,220.7 | 4.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,236.3 | 1,055.7 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,717.2 | 926.2 | 4.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,222.3 | 304.5 | 4.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,002.2 | 996.8 | 4.01× faster |
| Contour: multiply row | 47 × 2, float64 | 1,150.0 | 286.3 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,580.0 | 1,388.0 | 4.02× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 778.5 | 193.5 | 4.02× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,745.9 | 15,843.5 | 4.02× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 568,370.6 | 141,157.0 | 4.03× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,591.8 | 3,123.4 | 4.03× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,709.4 | 919.3 | 4.03× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.5 | 332.0 | 4.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,934.0 | 6,423.0 | 4.04× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,364.2 | 77,084.8 | 4.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 715.6 | 177.1 | 4.04× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,856.4 | 7,883.7 | 4.04× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 534,211.0 | 132,162.2 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,032.8 | 255.5 | 4.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 533,637.4 | 131,990.6 | 4.04× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,321.6 | 7,745.5 | 4.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 13,004.9 | 3,215.9 | 4.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,764.9 | 1,178.3 | 4.04× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 529,566.2 | 130,938.0 | 4.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,784.8 | 1,182.5 | 4.05× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,689.0 | 6,348.5 | 4.05× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,058.1 | 3,225.7 | 4.05× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 533,219.6 | 131,717.9 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 645.8 | 159.5 | 4.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 535,910.0 | 132,270.8 | 4.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,566.1 | 7,787.3 | 4.05× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 64,015.6 | 15,791.1 | 4.05× faster |
| integer divmod | 1,024 elements, int64 | 10,160.0 | 2,506.1 | 4.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,432.4 | 132,227.4 | 4.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,654.6 | 900.3 | 4.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 574,984.0 | 141,635.8 | 4.06× faster |
| Output reuse: less equal | 8 × 3, float64 | 650.2 | 159.9 | 4.07× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,319.2 | 324.4 | 4.07× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,088,212.4 | 1,004,623.0 | 4.07× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 576,174.2 | 141,573.2 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,161.7 | 285.4 | 4.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,656.6 | 898.4 | 4.07× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 576,713.4 | 141,498.0 | 4.08× faster |
| argmax | 1,024 elements | 1,186.8 | 291.1 | 4.08× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,359,496.3 | 333,379.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 900.4 | 220.7 | 4.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,348,158.0 | 575,609.4 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,538.4 | 7,729.9 | 4.08× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,797,533.8 | 1,175,748.0 | 4.08× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,640,358.7 | 401,472.3 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,143.4 | 279.8 | 4.09× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,140.7 | 1,257.0 | 4.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,188.7 | 535.0 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,352.4 | 1,552.0 | 4.09× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,794.8 | 3,125.2 | 4.09× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,710.5 | 5,546.4 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,714.0 | 4,322.1 | 4.10× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 625,024.6 | 152,440.6 | 4.10× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,079.5 | 507.0 | 4.10× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,808.7 | 684.6 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,752.1 | 4,326.2 | 4.10× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,601,447.0 | 390,199.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,654.5 | 1,134.0 | 4.10× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,930.0 | 957.4 | 4.10× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,104,374.6 | 999,730.6 | 4.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,886.1 | 7,764.9 | 4.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.6 | 1,031.1 | 4.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,360.4 | 7,634.3 | 4.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,961.0 | 5,345.0 | 4.11× faster |
| array equiv | 3 elements | 1,549.0 | 376.7 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 893.1 | 217.1 | 4.11× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,827,467.6 | 1,173,443.4 | 4.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,550.2 | 7,665.0 | 4.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,924.0 | 5,326.0 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 905.6 | 220.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,151.1 | 279.5 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,106.0 | 21,879.7 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 882.7 | 214.2 | 4.12× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,680.4 | 7,688.4 | 4.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,324.3 | 21,890.7 | 4.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,771.3 | 3,336.0 | 4.13× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,144.6 | 1,246.0 | 4.13× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,172.2 | 1,252.7 | 4.13× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,933.7 | 22,016.0 | 4.13× faster |
| repeat | 3 elements | 872.2 | 211.1 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 889.0 | 215.1 | 4.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,968.2 | 960.2 | 4.13× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,145.5 | 1,970.8 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,543.7 | 21,904.7 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 892.5 | 215.9 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 885.0 | 214.0 | 4.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,276.2 | 1,033.5 | 4.14× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,686.3 | 3,063.4 | 4.14× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 190,624.9 | 45,990.8 | 4.14× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 563,932.4 | 135,922.2 | 4.15× faster |
| 2D vector addition | indexed row, tuple as left operand | 903.2 | 217.6 | 4.15× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,459.1 | 833.2 | 4.15× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,357.5 | 808.5 | 4.15× faster |
| ptp | 1,024 elements | 2,584.0 | 621.8 | 4.16× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,106.7 | 1,228.7 | 4.16× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,536.4 | 74,372.8 | 4.16× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,626,607.3 | 390,812.0 | 4.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,549.0 | 3,014.8 | 4.16× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,543.8 | 3,011.6 | 4.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,647.4 | 1,115.4 | 4.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 531,227.7 | 127,414.6 | 4.17× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,119.2 | 1,227.7 | 4.17× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,072.3 | 1,456.0 | 4.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,212.4 | 530.3 | 4.17× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,454.0 | 21,668.7 | 4.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,135.2 | 1,230.0 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,916.9 | 3,093.6 | 4.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,682.5 | 1,121.1 | 4.18× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,098.1 | 741.5 | 4.18× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 312,356.6 | 74,718.0 | 4.18× faster |
| in-place right shift | 1,024 elements | 1,292.0 | 309.0 | 4.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,539.8 | 846.4 | 4.18× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,547.8 | 2,282.9 | 4.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,669.3 | 1,116.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,416.5 | 2,011.5 | 4.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,342.2 | 1,037.5 | 4.19× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 808.0 | 193.0 | 4.19× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,704.8 | 2,795.8 | 4.19× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,168.3 | 1,234.0 | 4.19× faster |
| stack | 1,024 elements | 2,721.2 | 649.7 | 4.19× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,497.9 | 2,980.5 | 4.19× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,336.0 | 795.5 | 4.19× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,997.3 | 4,528.7 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,445.0 | 5,349.0 | 4.20× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 529,979.6 | 126,288.5 | 4.20× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,611.3 | 3,005.1 | 4.20× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,359.5 | 1,515.0 | 4.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,238.9 | 1,009.8 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 926.9 | 220.7 | 4.20× faster |
| diff | 3 elements | 1,742.5 | 414.7 | 4.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,703.3 | 21,583.0 | 4.20× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,338.3 | 21,495.0 | 4.20× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,654.5 | 1,345.1 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 914.9 | 217.6 | 4.20× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,683.4 | 3,011.0 | 4.21× faster |
| 3D vector addition | indexed row, tuple as left operand | 931.0 | 220.8 | 4.22× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,267.2 | 13,344.9 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,234.4 | 292.7 | 4.22× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,030.0 | 1,429.3 | 4.22× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,947.1 | 3,068.6 | 4.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,706.6 | 1,115.3 | 4.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,558.4 | 843.0 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,668.5 | 3,000.3 | 4.22× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,241.3 | 13,315.8 | 4.22× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,253.0 | 1,243.7 | 4.22× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,631.3 | 622.3 | 4.23× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,192.7 | 2,173.8 | 4.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,671.3 | 21,438.3 | 4.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,871,606.4 | 1,150,994.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 921.0 | 217.3 | 4.24× faster |
| integer remainder | 1,024 elements, int64 | 8,408.7 | 1,983.6 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 925.6 | 218.3 | 4.24× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,261.0 | 1,240.4 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,651.0 | 2,039.0 | 4.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,597.4 | 847.9 | 4.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,731.5 | 5,353.5 | 4.25× faster |
| integer mod | 1,024 elements, int64 | 8,429.0 | 1,984.4 | 4.25× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,152.0 | 34,396.3 | 4.25× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,375.0 | 794.0 | 4.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 981.2 | 230.8 | 4.25× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,654.9 | 623.5 | 4.26× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,751.4 | 880.7 | 4.26× faster |
| coplanar: integer points | 10,000 elements | 124,046.2 | 29,111.4 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,757.1 | 881.7 | 4.26× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,323.5 | 1,482.2 | 4.27× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,894.1 | 912.7 | 4.27× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,729.5 | 1,342.7 | 4.27× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,077.5 | 5,874.5 | 4.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,448.1 | 807.5 | 4.27× faster |
| vecdot | 3 elements | 779.3 | 182.4 | 4.27× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,264.3 | 1,465.6 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 930.9 | 217.7 | 4.28× faster |
| eye | 2 × 2 | 1,054.4 | 246.1 | 4.28× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,974.6 | 1,627.2 | 4.29× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,093.8 | 3,986.0 | 4.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,320.9 | 16,863.3 | 4.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,400.3 | 11,750.0 | 4.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,841.7 | 11,617.3 | 4.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,606.0 | 1,305.0 | 4.30× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,787.2 | 1,812.3 | 4.30× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,093.0 | 1,883.0 | 4.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 49,901.0 | 11,599.0 | 4.30× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,066.7 | 6,985.2 | 4.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,518.1 | 1,978.1 | 4.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,435.3 | 797.5 | 4.31× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 184,126.4 | 42,695.9 | 4.31× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,117.3 | 259.0 | 4.31× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,940.7 | 34,060.0 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,873.4 | 897.6 | 4.32× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 49,964.7 | 11,575.7 | 4.32× faster |
| in-place bitwise and | 1,024 elements | 1,150.5 | 266.5 | 4.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,747.0 | 1,331.0 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,919.0 | 907.5 | 4.32× faster |
| in-place add | 1,024 elements | 1,166.0 | 270.0 | 4.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,378.0 | 1,013.6 | 4.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,358.0 | 11,634.0 | 4.33× faster |
| diff | 1,024 elements | 2,370.6 | 547.6 | 4.33× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,061.7 | 1,169.0 | 4.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,343.5 | 772.0 | 4.33× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,707.8 | 7,319.4 | 4.33× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,209.0 | 62,824.8 | 4.33× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,097.4 | 3,022.5 | 4.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,179.1 | 502.8 | 4.33× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 185,273.9 | 42,742.7 | 4.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,906.6 | 62,725.7 | 4.33× faster |
| Array method: sum | 3 elements | 573.0 | 132.2 | 4.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,035.2 | 62,737.0 | 4.34× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,067.5 | 1,168.6 | 4.34× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,051.7 | 1,625.6 | 4.34× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,912.9 | 62,654.4 | 4.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,408.6 | 7,237.1 | 4.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,134.3 | 62,703.3 | 4.34× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,748.8 | 863.7 | 4.34× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 100,511.3 | 23,156.3 | 4.34× faster |
| Arguments: index range | 512 × 3, float64 | 29,517.7 | 6,800.1 | 4.34× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,775.3 | 62,600.6 | 4.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,618.5 | 833.2 | 4.34× faster |
| logical xor | 1,024 elements | 1,622.7 | 373.4 | 4.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 49,973.7 | 11,490.7 | 4.35× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,085.0 | 1,168.3 | 4.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,286.6 | 7,180.2 | 4.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,945.8 | 905.3 | 4.36× faster |
| logical and | 1,024 elements | 1,634.3 | 375.0 | 4.36× faster |
| logical or | 1,024 elements | 1,641.6 | 376.6 | 4.36× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,854.3 | 11,412.3 | 4.37× faster |
| in-place subtract | 1,024 elements | 1,177.5 | 269.5 | 4.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,496.7 | 33,522.7 | 4.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,195.9 | 3,934.0 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,163.5 | 1,181.0 | 4.37× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,958.8 | 1,819.5 | 4.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,222.3 | 33,427.0 | 4.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,199.8 | 3,931.7 | 4.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,901.5 | 1,120.0 | 4.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,536.3 | 33,481.7 | 4.38× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,852.6 | 1,793.8 | 4.38× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,981.1 | 1,823.1 | 4.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,378.7 | 23,150.3 | 4.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,467.3 | 33,431.0 | 4.38× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 73,589.1 | 16,794.0 | 4.38× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,388.0 | 773.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,526.2 | 4,453.4 | 4.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,685.6 | 840.3 | 4.39× faster |
| column stack | 3 elements | 1,655.3 | 377.4 | 4.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,973.9 | 905.5 | 4.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,373.1 | 7,147.5 | 4.39× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,442.5 | 784.1 | 4.39× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,851.4 | 1,786.9 | 4.39× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,111,816.9 | 252,863.6 | 4.40× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 147,105.7 | 33,454.0 | 4.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,403.9 | 7,135.7 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,771.4 | 79,894.4 | 4.40× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 146,604.3 | 33,296.0 | 4.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,876.5 | 6,553.5 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,544.7 | 804.3 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,808.5 | 1,091.0 | 4.41× faster |
| Array method: max | 3 elements | 567.5 | 128.7 | 4.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,281.8 | 7,091.6 | 4.41× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,207.8 | 500.4 | 4.41× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,021.8 | 1,818.2 | 4.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,781.0 | 7,201.0 | 4.41× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,045.0 | 22,888.0 | 4.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 352,471.5 | 79,778.8 | 4.42× faster |
| moveaxis | 16 × 64 | 2,155.0 | 487.7 | 4.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.1 | 853.2 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,264.5 | 1,190.5 | 4.42× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,512.7 | 568.2 | 4.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,887.8 | 878.1 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,846.3 | 868.3 | 4.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,320.7 | 7,068.4 | 4.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,938.6 | 8,558.4 | 4.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,483.2 | 785.4 | 4.44× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,277,741.4 | 513,397.2 | 4.44× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,203.9 | 6,807.4 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,759.0 | 1,072.5 | 4.44× faster |
| ones like | 1,024 elements | 1,403.3 | 316.2 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,966.8 | 2,020.7 | 4.44× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 101,151.3 | 22,792.7 | 4.44× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 30,352.4 | 6,835.2 | 4.44× faster |
| Output reuse: any | 512 × 3, float64 | 7,695.9 | 1,732.1 | 4.44× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,070.8 | 1,815.8 | 4.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,397.2 | 9,763.0 | 4.45× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,120.5 | 477.0 | 4.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,456.5 | 777.5 | 4.45× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,487.9 | 2,805.2 | 4.45× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 103,701.0 | 23,283.0 | 4.45× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 350,866.0 | 78,770.2 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,715.1 | 833.8 | 4.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,133.2 | 703.1 | 4.46× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,023.8 | 2,022.7 | 4.46× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,108.1 | 2,489.0 | 4.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,978.6 | 2,011.8 | 4.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,787.7 | 1,743.9 | 4.47× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,011.1 | 78,594.5 | 4.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,289,146.2 | 512,519.8 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 7,083.5 | 1,585.4 | 4.47× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 104,761.3 | 23,430.0 | 4.47× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,290.6 | 71,382.4 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,980.0 | 1,784.0 | 4.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,123.8 | 698.3 | 4.47× faster |
| argsort | 3 elements, non-monotonic | 1,211.9 | 270.5 | 4.48× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,979.2 | 2,003.7 | 4.48× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 575,986.3 | 128,323.0 | 4.49× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,118.5 | 471.9 | 4.49× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,959.1 | 3,109.0 | 4.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,688.0 | 1,043.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,417.5 | 2,539.5 | 4.50× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,515.2 | 8,564.4 | 4.50× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 320,322.2 | 71,189.6 | 4.50× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,943.4 | 3,098.4 | 4.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,168.4 | 481.7 | 4.50× faster |
| eye | 32 × 32 | 1,578.4 | 350.5 | 4.50× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,594.0 | 575.5 | 4.51× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 14,102.2 | 3,126.6 | 4.51× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 163,087.9 | 36,140.5 | 4.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,333.4 | 1,843.6 | 4.52× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 103,903.7 | 22,945.0 | 4.53× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,113.8 | 4,215.8 | 4.53× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 576,475.3 | 127,113.0 | 4.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 732,157.8 | 161,435.0 | 4.54× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,078.5 | 4,206.0 | 4.54× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,579.3 | 348.1 | 4.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 6,920.7 | 1,524.3 | 4.54× faster |
| in-place bitwise or | 1,024 elements | 1,206.0 | 265.5 | 4.54× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,562.6 | 344.0 | 4.54× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,173.1 | 1,799.1 | 4.54× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 38,874.0 | 8,556.3 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,100.6 | 3,323.5 | 4.54× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,589.4 | 349.8 | 4.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,202.0 | 1,584.0 | 4.55× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,336.5 | 1,613.4 | 4.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,556.4 | 781.9 | 4.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,163.2 | 3,990.8 | 4.55× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,572.6 | 345.5 | 4.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,982.8 | 3,071.8 | 4.55× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,819.4 | 839.0 | 4.55× faster |
| in-place bitwise xor | 1,024 elements | 1,184.0 | 260.0 | 4.55× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,167.7 | 8,592.0 | 4.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,146.4 | 3,321.0 | 4.56× faster |
| operator.floordiv | 1,024 elements | 8,369.7 | 1,834.4 | 4.56× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,487.2 | 4,268.8 | 4.56× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,881.9 | 7,416.8 | 4.57× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,522.0 | 4,272.8 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,964.6 | 429.9 | 4.57× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,996.5 | 7,436.2 | 4.57× faster |
| Arguments: interp period | 512 elements | 17,246.2 | 3,771.2 | 4.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,136.7 | 1,993.5 | 4.58× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,948.0 | 1,734.0 | 4.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,724.6 | 1,685.0 | 4.58× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,241.6 | 2,015.1 | 4.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,157.6 | 1,121.3 | 4.60× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,965.1 | 1,730.7 | 4.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,452.9 | 1,619.2 | 4.60× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 103,883.0 | 22,565.0 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,038.0 | 877.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,435.5 | 1,180.0 | 4.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,334.4 | 1,590.8 | 4.61× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,616.2 | 350.4 | 4.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,766.7 | 4,063.8 | 4.62× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,512.8 | 2,924.9 | 4.62× faster |
| moveaxis | 1 × 3 | 2,166.5 | 468.7 | 4.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,680.9 | 1,659.0 | 4.63× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,266.6 | 2,000.4 | 4.63× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,292.3 | 1,357.5 | 4.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,513.2 | 1,620.8 | 4.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,965.5 | 1,934.0 | 4.64× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,624.6 | 350.1 | 4.64× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,561,804.6 | 983,039.4 | 4.64× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,893.5 | 5,358.0 | 4.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,813.5 | 1,036.0 | 4.65× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,559,064.2 | 980,919.4 | 4.65× faster |
| full | 3 elements | 715.5 | 153.7 | 4.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,932.1 | 1,918.5 | 4.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,632.6 | 779.5 | 4.66× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,760.9 | 2,951.7 | 4.66× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,268.9 | 1,344.3 | 4.66× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,449.0 | 3,097.1 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,356.0 | 933.7 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,312.9 | 495.6 | 4.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,591.0 | 1,197.5 | 4.67× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,809.9 | 1,458.4 | 4.67× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 77,994.2 | 16,695.1 | 4.67× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 77,967.6 | 16,652.1 | 4.68× faster |
| take | 3 elements | 926.5 | 197.9 | 4.68× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,149.5 | 1,739.6 | 4.68× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,691.5 | 787.6 | 4.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,492.4 | 1,595.9 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,384.5 | 1,785.0 | 4.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,569.2 | 759.5 | 4.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,830.5 | 1,027.0 | 4.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,846.0 | 605.0 | 4.70× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,003.0 | 8,074.0 | 4.71× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 187,443.1 | 39,710.0 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,272.5 | 481.3 | 4.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,535.6 | 748.3 | 4.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,471.0 | 1,580.1 | 4.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,255.0 | 8,506.3 | 4.73× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,472.2 | 522.0 | 4.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,652.0 | 1,615.5 | 4.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,529.9 | 745.0 | 4.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,532.9 | 1,589.9 | 4.74× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,052.0 | 8,028.7 | 4.74× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,973.4 | 416.3 | 4.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,348.5 | 916.5 | 4.74× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,459.2 | 728.3 | 4.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,311.1 | 8,477.4 | 4.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,236.7 | 4,248.1 | 4.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,670.9 | 5,803.3 | 4.77× faster |
| distance | 1,024 elements | 2,503.2 | 524.5 | 4.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,617.8 | 758.0 | 4.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.5 | 880.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,243.0 | 1,936.0 | 4.77× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,653.7 | 765.2 | 4.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,542.4 | 741.5 | 4.78× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,236.8 | 677.0 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 728.3 | 152.3 | 4.78× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,569.7 | 7,434.8 | 4.78× faster |
| in-place left shift | 1,024 elements | 1,253.5 | 262.0 | 4.78× faster |
| ptp | 3 elements | 2,098.7 | 438.6 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,668.1 | 766.4 | 4.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,750.3 | 2,035.5 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 722.1 | 150.7 | 4.79× faster |
| searchsorted | 3 elements | 914.0 | 190.7 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 722.2 | 150.6 | 4.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,740.0 | 2,447.8 | 4.80× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,807.7 | 8,090.0 | 4.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,831.1 | 1,215.4 | 4.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,723.4 | 2,443.0 | 4.80× faster |
| unravel index | 1,024 elements | 15,517.2 | 3,233.4 | 4.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,685.2 | 767.1 | 4.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,626.0 | 959.5 | 4.82× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 39,426.3 | 8,176.3 | 4.82× faster |
| random.randint | 1,024 elements | 11,660.4 | 2,416.3 | 4.83× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,802.7 | 8,038.3 | 4.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,348.5 | 900.0 | 4.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,110.5 | 2,917.0 | 4.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,710.9 | 4,072.9 | 4.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,245.3 | 4,182.4 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,514.0 | 519.2 | 4.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,834.0 | 4,094.6 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 718.2 | 148.2 | 4.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,708.0 | 4,065.6 | 4.85× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 39,521.0 | 8,151.7 | 4.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,918.4 | 4,103.9 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 729.7 | 150.3 | 4.85× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,036.8 | 1,243.6 | 4.85× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,741.5 | 15,802.1 | 4.86× faster |
| Array protocol: repr | 1,024 int64 elements | 31,669.1 | 6,519.7 | 4.86× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,293.5 | 1,707.3 | 4.86× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,292.9 | 3,146.9 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 716.4 | 147.4 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,953.5 | 607.5 | 4.86× faster |
| inner | 3 elements | 772.2 | 158.8 | 4.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,497.5 | 925.0 | 4.86× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,250.8 | 1,902.2 | 4.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 19,896.9 | 4,091.0 | 4.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,314.2 | 886.6 | 4.87× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,027.9 | 1,238.8 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,678.0 | 1,164.5 | 4.88× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,891.7 | 387.8 | 4.88× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,090.0 | 37,530.7 | 4.88× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 20,796.8 | 4,262.0 | 4.88× faster |
| Array method: any | 3 elements | 1,129.7 | 231.5 | 4.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 19,983.4 | 4,093.3 | 4.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,296.2 | 470.3 | 4.88× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,536.5 | 3,179.9 | 4.89× faster |
| 2D vector addition | existing row, tuple as right operand | 721.1 | 147.5 | 4.89× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,746.1 | 2,811.1 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,171.4 | 3,101.5 | 4.89× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 20,833.0 | 4,245.8 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 730.5 | 148.7 | 4.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,784.3 | 2,805.7 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 755.8 | 153.7 | 4.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,168.9 | 1,660.4 | 4.92× faster |
| unique: return counts | 512 elements | 13,249.5 | 2,691.0 | 4.92× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,383.6 | 1,702.2 | 4.93× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,119,557.6 | 430,334.6 | 4.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,471.6 | 298.6 | 4.93× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,769.1 | 1,778.9 | 4.93× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 707,353.8 | 143,474.0 | 4.93× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,331.3 | 1,686.0 | 4.94× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 171,467.8 | 34,658.0 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 768.4 | 155.3 | 4.95× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,564.4 | 8,801.6 | 4.95× faster |
| linalg.norm | 1,024 elements | 1,170.6 | 236.4 | 4.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,738.0 | 754.7 | 4.95× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,335.0 | 4,906.0 | 4.96× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,970.3 | 6,444.5 | 4.96× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,417.4 | 2,500.8 | 4.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,471.1 | 8,745.6 | 4.97× faster |
| zeros like: dtype=bool | 8 elements | 1,025.8 | 206.4 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 762.7 | 153.4 | 4.97× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 172,118.0 | 34,613.4 | 4.97× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,866.2 | 8,413.1 | 4.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,927.6 | 387.2 | 4.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,199.8 | 2,449.9 | 4.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 15,962.0 | 3,204.5 | 4.98× faster |
| in-place floor divide | 3 elements | 937.0 | 188.0 | 4.98× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,663.1 | 333.7 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 756.0 | 151.6 | 4.99× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,353.3 | 8,695.3 | 4.99× faster |
| Output reuse: round | 8 × 3, float64 | 983.0 | 197.1 | 4.99× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,426.5 | 286.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,709.5 | 1,144.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 768.3 | 153.9 | 4.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,126.5 | 4,229.5 | 5.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 470,389.4 | 94,122.2 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 751.7 | 150.4 | 5.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,113.9 | 93,637.8 | 5.00× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,885.5 | 4,176.7 | 5.00× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,997.5 | 1,198.5 | 5.00× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 20,870.0 | 4,170.3 | 5.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,269.7 | 1,252.8 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,996.9 | 1,397.9 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 470,293.6 | 93,809.8 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 757.4 | 151.1 | 5.01× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 982,017.2 | 195,794.6 | 5.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 471,499.7 | 94,006.3 | 5.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,273.1 | 2,446.3 | 5.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,291.8 | 1,253.9 | 5.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,606.7 | 8,684.5 | 5.02× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 470,375.6 | 93,654.2 | 5.02× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,375.9 | 472.1 | 5.03× faster |
| around | 1,024 elements | 1,445.3 | 286.7 | 5.04× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,054.8 | 1,200.3 | 5.04× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,565.0 | 706.3 | 5.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,197,050.8 | 1,028,235.0 | 5.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,189,259.8 | 1,026,088.4 | 5.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,700.5 | 4,289.0 | 5.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 8,058.1 | 1,592.2 | 5.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,950.5 | 4,335.5 | 5.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,777.5 | 1,930.2 | 5.07× faster |
| full like | 3 elements | 890.6 | 175.8 | 5.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,278.7 | 449.7 | 5.07× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,991.8 | 1,181.5 | 5.07× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,351.7 | 9,337.0 | 5.07× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 182,142.5 | 35,880.0 | 5.08× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,025.2 | 1,186.2 | 5.08× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,457.3 | 9,343.0 | 5.08× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,043.8 | 1,189.4 | 5.08× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,281.4 | 1,628.6 | 5.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,092.0 | 2,770.8 | 5.09× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,007.6 | 787.9 | 5.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,815.0 | 356.6 | 5.09× faster |
| indices | 32 × 32 | 3,461.2 | 679.4 | 5.09× faster |
| argmin | 1,024 elements | 1,188.3 | 233.2 | 5.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,879.7 | 957.3 | 5.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,620.8 | 1,688.9 | 5.10× faster |
| in-place mod | 3 elements | 909.0 | 178.0 | 5.11× faster |
| vstack | 3 elements | 1,790.8 | 350.6 | 5.11× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 183,369.4 | 35,896.1 | 5.11× faster |
| 3D vector addition | existing row, tuple as right operand | 767.2 | 150.0 | 5.12× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,104.0 | 802.0 | 5.12× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,273.6 | 2,782.2 | 5.13× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,202.4 | 1,208.7 | 5.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,737.7 | 94,937.3 | 5.14× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,859.6 | 94,345.8 | 5.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,111.2 | 1,576.8 | 5.14× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,582.8 | 502.0 | 5.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,109.9 | 798.2 | 5.15× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,331.0 | 8,408.8 | 5.15× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,262.6 | 1,603.2 | 5.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,108.7 | 796.7 | 5.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,292.8 | 5,678.3 | 5.16× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,426.5 | 276.5 | 5.16× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,468.5 | 284.7 | 5.16× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,334.3 | 452.4 | 5.16× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 214,319.9 | 41,515.2 | 5.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,958.7 | 960.1 | 5.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,246.5 | 5,661.4 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,929.9 | 954.1 | 5.17× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,311.0 | 1,607.8 | 5.17× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,977.1 | 1,542.9 | 5.17× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,970.0 | 767.6 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,241.5 | 1,593.2 | 5.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,615.5 | 1,084.5 | 5.18× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,209.8 | 1,198.7 | 5.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,264.5 | 4,488.0 | 5.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 488,757.7 | 94,257.9 | 5.19× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,331.5 | 449.5 | 5.19× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 215,027.9 | 41,460.2 | 5.19× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,211.4 | 71,955.8 | 5.19× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,866.0 | 71,871.2 | 5.20× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,610.2 | 1,462.6 | 5.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,161.0 | 4,259.0 | 5.20× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,101.0 | 211.6 | 5.20× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,854.9 | 1,124.9 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,302.2 | 441.7 | 5.21× faster |
| zeros like: dtype=int | 8 elements | 1,027.5 | 197.0 | 5.22× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,951.7 | 9,001.3 | 5.22× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,036.0 | 1,156.8 | 5.22× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,947.5 | 756.2 | 5.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,727.5 | 4,545.0 | 5.22× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,030.0 | 197.3 | 5.22× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,429.5 | 6,589.9 | 5.22× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,686.5 | 1,662.1 | 5.23× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,595.7 | 496.7 | 5.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,715.0 | 1,093.5 | 5.23× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,427.0 | 273.0 | 5.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,972.0 | 951.1 | 5.23× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,597.5 | 496.5 | 5.23× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 375,507.2 | 71,768.8 | 5.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,622.5 | 5,279.0 | 5.23× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,028.6 | 1,151.8 | 5.23× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,674.1 | 1,465.4 | 5.24× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,069.7 | 8,986.3 | 5.24× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,064.0 | 2,492.9 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,370.2 | 1,215.4 | 5.24× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,925.9 | 8,754.9 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,103.5 | 782.0 | 5.25× faster |
| zeros like: dtype=bool | 512 elements | 1,110.0 | 211.3 | 5.25× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 48,219.7 | 9,177.7 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,325.6 | 442.1 | 5.26× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 374,582.4 | 71,195.2 | 5.26× faster |
| zeros like: dtype=float | 8 elements | 1,030.7 | 195.9 | 5.26× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,036.3 | 196.9 | 5.26× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 48,271.7 | 9,172.3 | 5.26× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,544.1 | 8,644.2 | 5.27× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,927.5 | 1,123.8 | 5.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 84,774.0 | 16,069.0 | 5.28× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,527.5 | 289.5 | 5.28× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,159.4 | 408.4 | 5.29× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,918.8 | 1,119.0 | 5.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,756.9 | 898.8 | 5.29× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,538.3 | 668.4 | 5.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.9 | 644.1 | 5.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,404.0 | 4,409.5 | 5.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,988.2 | 1,127.0 | 5.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,761.7 | 519.7 | 5.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,672.5 | 4,451.0 | 5.32× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,588.1 | 486.4 | 5.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,952.1 | 366.4 | 5.33× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,546.2 | 1,604.3 | 5.33× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,806.3 | 2,967.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,767.8 | 519.4 | 5.33× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,264.2 | 1,548.5 | 5.34× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,941.9 | 363.7 | 5.34× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 568,829.3 | 106,413.3 | 5.35× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 49,378.3 | 9,221.3 | 5.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,858.3 | 720.2 | 5.36× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 49,459.0 | 9,228.7 | 5.36× faster |
| identity | 32 × 32 | 2,089.0 | 389.4 | 5.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,889.7 | 538.1 | 5.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,168.0 | 776.0 | 5.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,278.5 | 610.0 | 5.37× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 408,533.2 | 75,998.8 | 5.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,596.5 | 1,225.0 | 5.38× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 553,785.3 | 102,681.3 | 5.39× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,391.0 | 1,185.0 | 5.39× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,330.9 | 1,544.6 | 5.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,911.2 | 538.9 | 5.40× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,924,664.0 | 726,423.8 | 5.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 30,681.9 | 5,666.4 | 5.41× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,229.9 | 410.9 | 5.43× faster |
| array | 1,024 elements | 30,602.0 | 5,638.5 | 5.43× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,225.1 | 409.7 | 5.43× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,064.8 | 196.0 | 5.43× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,435.2 | 264.0 | 5.44× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,468.5 | 270.0 | 5.44× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,048.4 | 192.8 | 5.44× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,493.0 | 274.5 | 5.44× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,155.0 | 1,130.4 | 5.45× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,035.1 | 740.9 | 5.45× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,037.0 | 373.9 | 5.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 87,797.3 | 16,115.3 | 5.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 938,770.2 | 172,278.2 | 5.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 956,490.6 | 175,509.2 | 5.45× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,069.9 | 196.2 | 5.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,884.7 | 1,078.9 | 5.45× faster |
| zeros like: dtype=int | 512 elements | 1,268.6 | 232.5 | 5.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 30,766.2 | 5,635.4 | 5.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,797.8 | 1,061.7 | 5.46× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,990.8 | 1,279.2 | 5.47× faster |
| around | 3 elements | 996.7 | 182.2 | 5.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,201.3 | 402.4 | 5.47× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,453.8 | 814.1 | 5.47× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,510.5 | 276.0 | 5.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 948,344.4 | 173,226.0 | 5.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,211.7 | 16,088.3 | 5.48× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,060.6 | 193.0 | 5.50× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 577,073.3 | 104,914.3 | 5.50× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,890.3 | 1,070.6 | 5.50× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,446.9 | 1,171.8 | 5.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,442.0 | 1,170.5 | 5.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,511.0 | 274.5 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 1,271.9 | 230.8 | 5.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 88,520.7 | 16,060.7 | 5.51× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 554,022.7 | 100,482.0 | 5.51× faster |
| identity | 2 × 2 | 1,523.5 | 276.2 | 5.52× faster |
| meshgrid | two 32-element vectors | 12,682.8 | 2,296.6 | 5.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,138.3 | 205.7 | 5.53× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,495.7 | 631.0 | 5.54× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,982.0 | 1,255.9 | 5.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,688.0 | 1,203.0 | 5.56× faster |
| Contour: bound column add | 40 × 2, float64 | 542.9 | 97.6 | 5.56× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,873.8 | 1,054.2 | 5.57× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 202,684.5 | 36,370.4 | 5.57× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,424.2 | 255.3 | 5.58× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,440.3 | 258.0 | 5.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,868.7 | 1,050.8 | 5.58× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,034.5 | 5,017.5 | 5.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 967,151.8 | 173,047.0 | 5.59× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 911,094.6 | 162,973.6 | 5.59× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,812.2 | 35,199.4 | 5.59× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,574.9 | 30,107.0 | 5.60× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,480.1 | 263.8 | 5.61× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,569.0 | 5,267.0 | 5.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,803.3 | 855.0 | 5.62× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,595.0 | 461.5 | 5.62× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 570,928.3 | 101,333.7 | 5.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,330.7 | 945.1 | 5.64× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,914.9 | 58,503.4 | 5.66× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 570,469.7 | 100,847.7 | 5.66× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 61,426.8 | 10,854.3 | 5.66× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,485.4 | 262.5 | 5.66× faster |
| hstack | 3 elements | 1,256.8 | 222.0 | 5.66× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,488.5 | 263.0 | 5.66× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,898,642.0 | 335,400.8 | 5.66× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,877.1 | 2,450.8 | 5.66× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,873.9 | 58,371.7 | 5.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,532.5 | 1,151.5 | 5.67× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 170,820.3 | 30,078.0 | 5.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,341.8 | 939.8 | 5.68× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,570.0 | 627.3 | 5.69× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,471.1 | 609.8 | 5.69× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,315.2 | 933.1 | 5.70× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 5,035.5 | 879.3 | 5.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,122.5 | 3,337.5 | 5.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,527.0 | 3,408.0 | 5.73× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,721.4 | 57,876.1 | 5.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,059.2 | 882.1 | 5.74× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,492.7 | 57,740.8 | 5.74× faster |
| integer operator.matmul | 3 elements, int64 | 749.6 | 130.6 | 5.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,286.5 | 398.2 | 5.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,201.5 | 731.5 | 5.74× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,323.7 | 578.5 | 5.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,084.5 | 710.5 | 5.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,050.4 | 877.9 | 5.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,858.1 | 496.3 | 5.76× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 120,525.0 | 20,928.3 | 5.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,718.8 | 2,378.5 | 5.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,884.2 | 499.2 | 5.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 4,039.3 | 698.8 | 5.78× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,821,665.6 | 1,007,081.6 | 5.78× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,895.0 | 1,192.5 | 5.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,453.5 | 1,288.1 | 5.79× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,530.5 | 437.3 | 5.79× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 123,431.7 | 21,307.7 | 5.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,819,890.2 | 1,002,593.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,745.0 | 300.6 | 5.80× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,935.3 | 34,089.2 | 5.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,085.2 | 875.3 | 5.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,123.6 | 1,053.7 | 5.81× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,338.4 | 574.1 | 5.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,566.2 | 441.0 | 5.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,153.4 | 1,057.2 | 5.82× faster |
| integer true divide | 3 elements, int64 | 855.5 | 147.0 | 5.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,647.5 | 626.5 | 5.82× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 122,033.0 | 20,927.3 | 5.83× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,709.1 | 635.8 | 5.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,414.0 | 584.5 | 5.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,907.0 | 668.5 | 5.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,169.5 | 713.0 | 5.85× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,326.2 | 568.3 | 5.85× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,762.5 | 301.0 | 5.86× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,369.3 | 1,087.0 | 5.86× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,792.3 | 988.2 | 5.86× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,762.0 | 300.6 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,926.7 | 1,351.9 | 5.86× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,526.9 | 430.2 | 5.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,160.9 | 878.1 | 5.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,999.5 | 3,228.5 | 5.88× faster |
| in-place true divide | 3 elements | 952.0 | 161.5 | 5.89× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,393.2 | 236.0 | 5.90× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,516.0 | 426.0 | 5.91× faster |
| in-place bitwise or | 3 elements | 898.0 | 152.0 | 5.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,818.7 | 984.4 | 5.91× faster |
| broadcast shapes | 1,024 elements | 1,244.1 | 210.0 | 5.92× faster |
| integer divide | 3 elements, int64 | 870.2 | 146.8 | 5.93× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,817.9 | 1,149.0 | 5.93× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 94,085.1 | 15,852.6 | 5.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,160.6 | 1,037.6 | 5.94× faster |
| in-place bitwise and | 3 elements | 903.0 | 152.0 | 5.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,626.0 | 3,303.5 | 5.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,036.5 | 678.5 | 5.95× faster |
| ones | 3 elements | 777.5 | 130.4 | 5.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,630.0 | 1,111.0 | 5.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,812,004.0 | 469,930.2 | 5.98× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,979.5 | 999.3 | 5.98× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,987.5 | 498.2 | 6.00× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,349.1 | 224.6 | 6.01× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,820,934.6 | 469,600.2 | 6.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,598.5 | 5,087.5 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 331,079.2 | 55,013.2 | 6.02× faster |
| expand dims | 1,024 elements | 1,363.5 | 226.5 | 6.02× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 332,317.5 | 55,168.8 | 6.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 331,252.2 | 54,952.2 | 6.03× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 332,085.9 | 55,079.8 | 6.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,056.8 | 1,004.3 | 6.03× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,718.0 | 947.2 | 6.04× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,563.0 | 424.0 | 6.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.5 | 1,115.5 | 6.05× faster |
| round | 1,024 elements | 1,425.8 | 235.4 | 6.06× faster |
| ones like | 3 elements | 1,076.0 | 177.6 | 6.06× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,776.1 | 952.0 | 6.07× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,843.5 | 1,126.6 | 6.07× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,872.0 | 308.0 | 6.08× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,383.4 | 32,445.7 | 6.08× faster |
| cross | 1,024 × 3 | 23,355.1 | 3,831.3 | 6.10× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,070.5 | 994.8 | 6.10× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,717.2 | 936.8 | 6.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,976.0 | 4,083.5 | 6.12× faster |
| in-place bitwise xor | 3 elements | 875.0 | 143.0 | 6.12× faster |
| in-place subtract | 3 elements | 882.0 | 144.0 | 6.12× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,751.3 | 936.2 | 6.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,761.0 | 3,863.0 | 6.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,810.4 | 57,270.9 | 6.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,141.5 | 3,915.5 | 6.17× faster |
| clip | 3 elements | 1,891.4 | 306.3 | 6.17× faster |
| Output reuse: stack | 8 × 3, float64 | 2,291.9 | 371.0 | 6.18× faster |
| in-place multiply | 3 elements | 902.0 | 146.0 | 6.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,973.0 | 3,877.0 | 6.18× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 361,855.6 | 58,511.2 | 6.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,466.8 | 56,992.5 | 6.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,923.4 | 472.7 | 6.18× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,460.6 | 1,042.7 | 6.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,259.6 | 525.8 | 6.20× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 201,862.9 | 32,518.9 | 6.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,543.9 | 1,053.1 | 6.21× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,929.2 | 2,234.9 | 6.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,867.5 | 620.5 | 6.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,537.5 | 4,090.5 | 6.24× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,061.3 | 2,251.3 | 6.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,605.5 | 1,057.3 | 6.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,493.5 | 398.5 | 6.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,319.0 | 849.5 | 6.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,791.0 | 445.0 | 6.27× faster |
| Arguments: unique options | 512 elements | 30,933.4 | 4,929.8 | 6.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,707.5 | 4,097.0 | 6.27× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,231.4 | 55,753.8 | 6.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,785.0 | 602.5 | 6.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,515.5 | 877.0 | 6.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,367.8 | 55,691.7 | 6.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,612.0 | 415.0 | 6.29× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 14,101.6 | 2,238.4 | 6.30× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 121,626.3 | 19,299.3 | 6.30× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 14,130.3 | 2,240.5 | 6.31× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,365.7 | 49,997.7 | 6.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,125.0 | 653.5 | 6.31× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,418.3 | 1,967.3 | 6.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,385.8 | 1,959.6 | 6.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,625.0 | 572.7 | 6.33× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,449.6 | 3,703.5 | 6.33× faster |
| integer operator.true divide | 3 elements, int64 | 892.4 | 140.9 | 6.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,646.7 | 890.9 | 6.34× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 690.3 | 108.8 | 6.35× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,518.3 | 49,874.7 | 6.35× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 318,175.3 | 50,065.9 | 6.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.5 | 595.5 | 6.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,767.0 | 3,892.5 | 6.36× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 317,770.3 | 49,936.2 | 6.36× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 122,800.0 | 19,276.3 | 6.37× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,835.8 | 2,164.9 | 6.39× faster |
| in-place add | 3 elements | 936.5 | 146.5 | 6.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,361.0 | 4,120.0 | 6.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,656.8 | 415.1 | 6.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,043.5 | 631.5 | 6.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,783.6 | 902.9 | 6.41× faster |
| in-place right shift | 3 elements | 923.0 | 144.0 | 6.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.5 | 615.5 | 6.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,789.0 | 590.0 | 6.42× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 696.3 | 108.4 | 6.42× faster |
| broadcast shapes | 3 elements | 1,247.7 | 194.2 | 6.42× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 122,381.7 | 19,039.0 | 6.43× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,934.9 | 2,166.4 | 6.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,482.0 | 385.5 | 6.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,702.5 | 418.5 | 6.46× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,206.4 | 960.2 | 6.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,949.5 | 611.0 | 6.46× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,639.9 | 1,027.0 | 6.47× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,741.9 | 887.7 | 6.47× faster |
| all | 1,024 elements | 2,188.1 | 338.1 | 6.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,087.6 | 2,176.2 | 6.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,294.8 | 508.9 | 6.47× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,478.6 | 536.3 | 6.49× faster |
| in-place left shift | 3 elements | 935.0 | 144.0 | 6.49× faster |
| Output reuse: std | 512 × 3, float64 | 30,421.2 | 4,684.8 | 6.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.0 | 374.5 | 6.51× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,117.3 | 2,168.8 | 6.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,695.4 | 1,027.6 | 6.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 333,051.8 | 51,052.7 | 6.52× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 332,417.1 | 50,920.9 | 6.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,654.0 | 406.5 | 6.53× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,957.5 | 452.5 | 6.54× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,713.2 | 1,026.4 | 6.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 333,791.2 | 51,019.3 | 6.54× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 333,078.5 | 50,907.6 | 6.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,788.1 | 1,952.5 | 6.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,801.2 | 884.4 | 6.56× faster |
| fabs | 1,024 elements | 1,842.3 | 280.8 | 6.56× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 121,191.4 | 18,472.0 | 6.56× faster |
| broadcast to | 1,024 elements | 2,254.1 | 342.8 | 6.58× faster |
| Array method: any | 1,024 elements | 1,478.6 | 224.8 | 6.58× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 123,665.7 | 18,763.3 | 6.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,773.5 | 875.7 | 6.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,392.5 | 362.0 | 6.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.5 | 401.0 | 6.61× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,656.3 | 1,006.1 | 6.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,720.0 | 411.0 | 6.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,954.4 | 1,955.4 | 6.63× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,900.3 | 285.8 | 6.65× faster |
| operator.matmul | 3 elements | 805.1 | 121.0 | 6.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,318.0 | 347.0 | 6.68× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,095.4 | 313.6 | 6.68× faster |
| zeros like | 1,024 elements | 1,260.4 | 187.9 | 6.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,210.5 | 329.5 | 6.71× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 122,060.3 | 18,169.3 | 6.72× faster |
| broadcast to | 3 elements | 2,182.5 | 324.6 | 6.72× faster |
| tile | 1,024 elements | 3,137.4 | 465.1 | 6.75× faster |
| isneginf | 1,024 elements | 1,814.1 | 268.5 | 6.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,424.0 | 2,725.0 | 6.76× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,910.6 | 282.5 | 6.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,474.0 | 2,731.0 | 6.76× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,028.5 | 890.7 | 6.77× faster |
| Output reuse: var | 512 × 3, float64 | 29,443.8 | 4,327.5 | 6.80× faster |
| linalg.det | 3 × 3 | 2,472.1 | 363.2 | 6.81× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,479.4 | 1,098.7 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,747.0 | 403.0 | 6.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,124.6 | 4,419.1 | 6.82× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,824.1 | 1,145.0 | 6.83× faster |
| matmul | 3 elements | 809.0 | 118.2 | 6.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,446.3 | 357.4 | 6.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,053.0 | 2,780.5 | 6.85× faster |
| Arguments: std correction | 512 × 3, float64 | 30,227.7 | 4,410.9 | 6.85× faster |
| determinant | 3 × 3 | 2,428.1 | 354.3 | 6.85× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,128.2 | 4,395.3 | 6.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,238.5 | 326.5 | 6.86× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,384.5 | 3,841.5 | 6.87× faster |
| Output reuse: radians | 512 × 3, float64 | 2,443.7 | 355.5 | 6.87× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.5 | 353.5 | 6.89× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,646.8 | 673.4 | 6.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,885.5 | 417.5 | 6.91× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 92,590.7 | 13,385.6 | 6.92× faster |
| expand dims | 3 elements | 1,359.7 | 196.1 | 6.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,170.0 | 2,763.5 | 6.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,091.8 | 301.4 | 6.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,808.5 | 404.0 | 6.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,646.5 | 380.0 | 6.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 93,048.9 | 13,326.5 | 6.98× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,652.5 | 522.6 | 6.99× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,892.7 | 843.1 | 6.99× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,643.4 | 663.9 | 6.99× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,379.4 | 1,338.5 | 7.01× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,917.6 | 844.2 | 7.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,126.8 | 4,583.2 | 7.01× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 171,105.2 | 24,400.0 | 7.01× faster |
| round | 3 elements | 992.9 | 141.5 | 7.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,721.1 | 672.9 | 7.02× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,517.7 | 500.1 | 7.03× faster |
| linspace: dtype=int64 | 512 samples | 7,466.9 | 1,061.1 | 7.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,632.0 | 374.0 | 7.04× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,377.7 | 5,310.0 | 7.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,082.1 | 6,830.0 | 7.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 48,245.0 | 6,838.1 | 7.06× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,150.0 | 1,153.7 | 7.06× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,498.5 | 9,553.2 | 7.07× faster |
| degrees | 1,024 elements | 1,764.5 | 249.6 | 7.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,567.0 | 504.5 | 7.07× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,265.1 | 2,581.1 | 7.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,849.0 | 826.4 | 7.08× faster |
| deg2rad | 1,024 elements | 1,765.1 | 249.4 | 7.08× faster |
| rad2deg | 1,024 elements | 1,763.3 | 249.0 | 7.08× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,704.4 | 381.7 | 7.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,198.0 | 310.0 | 7.09× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,601.0 | 366.5 | 7.10× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,018.1 | 284.3 | 7.10× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,014.0 | 283.3 | 7.11× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 33,067.8 | 4,650.3 | 7.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 372,085.3 | 52,266.3 | 7.12× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,570.6 | 501.5 | 7.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,022.4 | 424.0 | 7.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,280.0 | 460.0 | 7.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,190.5 | 307.0 | 7.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 371,206.3 | 52,021.5 | 7.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,885.0 | 404.0 | 7.14× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,462.6 | 344.8 | 7.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,036.5 | 4,064.2 | 7.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,705.5 | 378.5 | 7.15× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,883.8 | 822.9 | 7.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,483.5 | 347.0 | 7.16× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,046.5 | 285.7 | 7.16× faster |
| argmax | 3 elements | 940.9 | 131.2 | 7.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 372,452.7 | 51,918.5 | 7.17× faster |
| argmin | 3 elements | 940.8 | 131.1 | 7.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,414.8 | 53,356.8 | 7.19× faster |
| Arguments: var correction | 512 × 3, float64 | 29,143.6 | 4,055.3 | 7.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,136.7 | 5,167.3 | 7.19× faster |
| radians | 1,024 elements | 1,781.1 | 247.7 | 7.19× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,865.9 | 3,037.1 | 7.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,181.1 | 302.9 | 7.20× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,548.6 | 631.4 | 7.20× faster |
| unique: return index | 8 elements | 5,242.3 | 727.2 | 7.21× faster |
| outer | 3 elements | 2,051.7 | 284.6 | 7.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,687.0 | 372.5 | 7.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,438.8 | 9,487.5 | 7.21× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,597.8 | 48,027.5 | 7.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,599.7 | 8,809.4 | 7.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,278.0 | 315.5 | 7.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,340.0 | 324.0 | 7.22× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,222.4 | 2,661.5 | 7.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,646.0 | 366.0 | 7.23× faster |
| isneginf | 3 elements | 1,259.0 | 174.1 | 7.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,749.0 | 379.0 | 7.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,248.4 | 4,031.4 | 7.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,170.6 | 47,830.8 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,130.0 | 293.3 | 7.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 347.0 | 7.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,630.4 | 499.7 | 7.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,467.0 | 339.5 | 7.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,709.0 | 372.5 | 7.27× faster |
| Array method: mean | 1,024 elements | 2,415.8 | 331.6 | 7.28× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 369,675.1 | 50,718.3 | 7.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,763.0 | 379.0 | 7.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,661.5 | 364.5 | 7.30× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,405.8 | 328.7 | 7.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,503.0 | 342.0 | 7.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,731.5 | 372.5 | 7.33× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,921.7 | 1,761.1 | 7.34× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,781.3 | 12,372.0 | 7.34× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,412.0 | 12,321.3 | 7.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,267.0 | 308.5 | 7.35× faster |
| random.uniform | 3 elements | 1,755.8 | 238.9 | 7.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,573.5 | 350.0 | 7.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,390.0 | 12,277.7 | 7.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,823.5 | 383.5 | 7.36× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,137.0 | 12,230.3 | 7.37× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,439.2 | 2,637.2 | 7.37× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,486.8 | 1,693.0 | 7.38× faster |
| cumsum | 3 elements | 1,312.2 | 177.9 | 7.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,402.0 | 325.5 | 7.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,719.5 | 368.5 | 7.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,793.3 | 242.9 | 7.38× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 171,202.8 | 23,184.5 | 7.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,583.1 | 1,024.5 | 7.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,480.5 | 335.0 | 7.40× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,705.0 | 12,239.3 | 7.41× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,888.5 | 1,738.6 | 7.41× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,033.0 | 35,403.3 | 7.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,718.5 | 365.5 | 7.44× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,139.5 | 46,663.3 | 7.44× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,862.1 | 46,712.1 | 7.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,909.8 | 390.7 | 7.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,886.5 | 656.0 | 7.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,331.5 | 312.5 | 7.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,625.5 | 46,309.7 | 7.46× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 346,091.9 | 46,353.0 | 7.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 91,019.0 | 12,185.7 | 7.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,049.5 | 46,448.2 | 7.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,614.1 | 1,018.9 | 7.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,730.7 | 46,529.3 | 7.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,633.0 | 352.0 | 7.48× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 24,190.4 | 3,231.4 | 7.49× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,251.8 | 167.2 | 7.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,699.5 | 627.5 | 7.49× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,589.9 | 1,279.4 | 7.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,343.3 | 12,050.7 | 7.50× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,664.7 | 35,253.3 | 7.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,495.0 | 332.0 | 7.52× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,598.3 | 35,059.7 | 7.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,638.2 | 1,680.0 | 7.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,587.5 | 343.5 | 7.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,714.5 | 360.0 | 7.54× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,678.0 | 355.0 | 7.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,673.7 | 1,678.6 | 7.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,857.0 | 643.0 | 7.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,702.3 | 12,002.7 | 7.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,579.5 | 341.0 | 7.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,602.5 | 344.0 | 7.57× faster |
| meshgrid | two 3-element vectors | 11,430.4 | 1,507.9 | 7.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,495.0 | 1,647.4 | 7.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,607.4 | 1,658.5 | 7.60× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 382,068.9 | 50,223.1 | 7.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,579.8 | 1,651.2 | 7.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,699.1 | 354.1 | 7.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,961.5 | 388.5 | 7.62× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,360.9 | 965.5 | 7.62× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,451.3 | 1,239.4 | 7.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,482.5 | 325.5 | 7.63× faster |
| Output reuse: mean | 512 × 3, float64 | 11,270.9 | 1,475.4 | 7.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,462.5 | 322.0 | 7.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,394.0 | 313.0 | 7.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,159.0 | 281.9 | 7.66× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,008.6 | 261.8 | 7.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,517.0 | 328.0 | 7.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,581.5 | 336.0 | 7.68× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,694.5 | 350.5 | 7.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,782.5 | 361.5 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,336.5 | 303.5 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,676.0 | 347.5 | 7.70× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,412.2 | 2,779.4 | 7.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,535.0 | 329.0 | 7.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,054.6 | 396.2 | 7.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,556.5 | 331.5 | 7.71× faster |
| indices | 2 × 2 | 2,450.3 | 317.6 | 7.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,555.9 | 590.3 | 7.72× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,596.3 | 7,977.9 | 7.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,545.0 | 329.0 | 7.74× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,680.5 | 475.2 | 7.75× faster |
| mean: empty rows | 576 elements | 6,930.7 | 894.8 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,912.5 | 376.0 | 7.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,192.9 | 283.0 | 7.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,962.0 | 382.0 | 7.75× faster |
| Output reuse: sum | 512 × 3, float64 | 9,095.1 | 1,171.9 | 7.76× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,609.8 | 2,782.9 | 7.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,509.0 | 451.5 | 7.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,419.0 | 311.0 | 7.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,003.5 | 643.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 9,876.3 | 1,267.8 | 7.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,558.5 | 328.0 | 7.80× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,576.7 | 33,917.7 | 7.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,615.0 | 335.0 | 7.81× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,577.6 | 48,736.3 | 7.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,869.0 | 366.5 | 7.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,119.0 | 1,037.0 | 7.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,921.0 | 373.0 | 7.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,468.5 | 315.0 | 7.84× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,017.2 | 48,491.1 | 7.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,672.5 | 340.5 | 7.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,756.0 | 350.5 | 7.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.5 | 339.0 | 7.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,660.0 | 465.0 | 7.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,375.6 | 301.7 | 7.87× faster |
| zeros like | 3 elements | 930.7 | 118.1 | 7.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,525.5 | 320.5 | 7.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,167.0 | 275.0 | 7.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,530.0 | 321.0 | 7.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,728.5 | 346.0 | 7.89× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,219.8 | 5,478.7 | 7.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,572.5 | 326.0 | 7.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,989.5 | 378.5 | 7.90× faster |
| Arguments: split axis | 512 × 3, float64 | 5,801.0 | 734.2 | 7.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,451.5 | 310.0 | 7.91× faster |
| logical and: int64 / float scalar | 576 elements | 1,860.5 | 235.1 | 7.91× faster |
| array split | 1,024 elements | 5,955.8 | 751.2 | 7.93× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,702.3 | 7,907.6 | 7.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,712.0 | 342.0 | 7.93× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,757.1 | 347.2 | 7.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,477.5 | 311.5 | 7.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,039.4 | 381.9 | 7.96× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,258.2 | 32,697.1 | 7.96× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,898.0 | 364.0 | 7.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,627.5 | 330.0 | 7.96× faster |
| logical and: int64 / float scalar first | 576 elements | 1,874.3 | 235.4 | 7.96× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,744.0 | 344.5 | 7.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,299.1 | 664.9 | 7.97× faster |
| stack | 3 elements | 1,886.6 | 236.6 | 7.97× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,536.5 | 318.0 | 7.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,605.0 | 326.0 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 341.0 | 8.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,498.5 | 312.0 | 8.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,691.9 | 834.2 | 8.02× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 322.0 | 8.02× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,582.3 | 695.7 | 8.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,502.5 | 1,059.5 | 8.03× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,537.0 | 316.0 | 8.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,838.5 | 353.5 | 8.03× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,807.5 | 225.0 | 8.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,695.5 | 335.5 | 8.03× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,643.5 | 329.0 | 8.04× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,729.0 | 339.5 | 8.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,782.0 | 346.0 | 8.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,700.9 | 832.9 | 8.05× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,758.3 | 32,847.3 | 8.06× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,553.7 | 32,816.0 | 8.06× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,704.6 | 830.0 | 8.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,704.0 | 334.5 | 8.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,784.5 | 343.5 | 8.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,582.5 | 317.5 | 8.13× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,229.9 | 37,876.9 | 8.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,592.0 | 318.5 | 8.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,686.5 | 329.5 | 8.15× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,314.3 | 283.7 | 8.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,741.5 | 336.0 | 8.16× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,217.3 | 37,888.2 | 8.16× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,707.4 | 3,882.9 | 8.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,607.3 | 37,789.6 | 8.17× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,721.7 | 37,790.8 | 8.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,580.5 | 682.7 | 8.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,854.5 | 349.0 | 8.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,536.0 | 310.0 | 8.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,505.0 | 306.0 | 8.19× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,985.3 | 32,100.7 | 8.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,043.5 | 371.5 | 8.19× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,868.7 | 32,075.0 | 8.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,783.0 | 339.5 | 8.20× faster |
| logical and: int64 / int scalar | 576 elements | 1,936.6 | 236.0 | 8.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,632.0 | 320.0 | 8.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,525.5 | 307.0 | 8.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,633.0 | 320.0 | 8.23× faster |
| Array method: mean | 3 elements | 2,001.3 | 243.1 | 8.23× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,299.5 | 520.9 | 8.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,401.7 | 3,804.1 | 8.25× faster |
| Output reuse: all | 8 × 3, float64 | 1,963.0 | 237.7 | 8.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,703.0 | 327.0 | 8.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 312.5 | 8.27× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,774.0 | 335.0 | 8.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,606.5 | 797.8 | 8.28× faster |
| logical and: int64 / int scalar first | 576 elements | 1,941.2 | 234.1 | 8.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,950.8 | 38,340.3 | 8.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,298.6 | 38,376.4 | 8.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,557.0 | 38,267.8 | 8.30× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,521.5 | 38,227.9 | 8.31× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,684.5 | 323.0 | 8.31× faster |
| split | 1,024 elements | 6,500.2 | 781.1 | 8.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,534.5 | 304.5 | 8.32× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,241.6 | 3,752.9 | 8.32× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,615.4 | 794.1 | 8.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,591.5 | 310.5 | 8.35× faster |
| Array method: all | 3 elements | 1,039.1 | 124.3 | 8.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,794.1 | 3,803.4 | 8.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,499.5 | 299.0 | 8.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,587.5 | 309.0 | 8.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,113.0 | 371.5 | 8.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,705.5 | 322.5 | 8.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,644.0 | 315.0 | 8.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,693.5 | 320.5 | 8.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,447.0 | 3,740.1 | 8.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,638.8 | 313.7 | 8.41× faster |
| Output reuse: any | 8 × 3, float64 | 1,932.7 | 229.6 | 8.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,517.0 | 299.0 | 8.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,195.2 | 3,705.3 | 8.42× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,719.4 | 21,335.4 | 8.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,784.5 | 330.5 | 8.43× faster |
| amin | 1,024 elements | 1,645.2 | 194.8 | 8.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,355.6 | 3,708.1 | 8.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,387.6 | 400.6 | 8.46× faster |
| amax | 1,024 elements | 1,636.6 | 193.5 | 8.46× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,839.4 | 21,251.1 | 8.46× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,741.0 | 323.5 | 8.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,661.0 | 314.0 | 8.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,619.5 | 309.0 | 8.48× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,637.0 | 311.0 | 8.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,358.5 | 3,689.4 | 8.50× faster |
| Output reuse: prod | 512 × 3, float64 | 8,827.1 | 1,035.4 | 8.53× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,672.5 | 313.0 | 8.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,261.9 | 7,169.9 | 8.54× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 299.5 | 8.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,929.3 | 7,121.1 | 8.56× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,213.9 | 3,996.4 | 8.56× faster |
| Output reuse: sum | 8 × 3, float64 | 1,950.0 | 227.7 | 8.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,646.5 | 309.0 | 8.56× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,445.4 | 402.2 | 8.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,334.0 | 389.0 | 8.57× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,266.0 | 380.9 | 8.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,621.0 | 305.5 | 8.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,685.5 | 313.0 | 8.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,590.0 | 301.9 | 8.58× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,617.7 | 770.3 | 8.59× faster |
| isposinf | 1,024 elements | 2,318.6 | 269.9 | 8.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,689.0 | 312.5 | 8.60× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,364.4 | 20,826.7 | 8.61× faster |
| 3D vector dot product | pre-existing rows | 557.3 | 64.7 | 8.61× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,322.2 | 20,806.6 | 8.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,412.6 | 279.8 | 8.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,307.1 | 845.8 | 8.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,683.0 | 310.5 | 8.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,822.0 | 326.5 | 8.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,297.5 | 844.0 | 8.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,694.5 | 311.5 | 8.65× faster |
| interp.periodic | 3 elements | 9,986.4 | 1,154.2 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,609.0 | 301.5 | 8.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,762.0 | 319.0 | 8.66× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,407.0 | 393.4 | 8.66× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,199.0 | 369.3 | 8.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,811.0 | 7,136.2 | 8.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,002.3 | 7,155.5 | 8.67× faster |
| dot | 3 elements | 567.1 | 65.4 | 8.67× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,308.8 | 381.4 | 8.68× faster |
| 2D vector dot product | pre-existing rows | 560.4 | 64.6 | 8.68× faster |
| outer | 1,024 elements | 12,720.7 | 1,457.8 | 8.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,810.0 | 322.0 | 8.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,771.0 | 317.0 | 8.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,936.4 | 221.3 | 8.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,878.0 | 328.0 | 8.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,893.0 | 329.5 | 8.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 332.0 | 8.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,869.0 | 326.0 | 8.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,229.5 | 930.5 | 8.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,649.6 | 186.4 | 8.85× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,543.4 | 399.1 | 8.88× faster |
| Arguments: split axis | 8 × 3, float64 | 5,726.2 | 644.7 | 8.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,432.5 | 949.0 | 8.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,915.2 | 7,182.2 | 8.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,618.8 | 7,148.3 | 8.90× faster |
| sum | 1,024 elements | 1,732.3 | 194.6 | 8.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,328.9 | 2,283.5 | 8.90× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,380.5 | 828.4 | 8.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,194.5 | 357.0 | 8.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,800.5 | 424.0 | 8.96× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,141.5 | 350.0 | 8.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,486.8 | 7,180.4 | 8.98× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,642.9 | 182.9 | 8.98× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,359.0 | 261.5 | 9.02× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,094.4 | 35,372.6 | 9.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,204.5 | 576.8 | 9.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,273.8 | 7,122.9 | 9.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,602.5 | 952.1 | 9.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 317,075.7 | 35,034.4 | 9.05× faster |
| diagflat | 32 elements | 4,609.7 | 508.8 | 9.06× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 316,997.8 | 34,919.6 | 9.08× faster |
| linspace: dtype=bool | 512 samples | 6,875.6 | 756.5 | 9.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,459.0 | 376.5 | 9.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,474.5 | 34,373.5 | 9.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,736.3 | 34,388.7 | 9.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,963.0 | 320.5 | 9.24× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,735.0 | 17,268.4 | 9.25× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,809.4 | 303.6 | 9.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,510.5 | 34,234.9 | 9.27× faster |
| cumprod | 3 elements | 1,312.1 | 141.3 | 9.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,237.3 | 670.9 | 9.30× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,313.2 | 785.6 | 9.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,651.3 | 34,121.8 | 9.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,571.2 | 168.6 | 9.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,824.3 | 35,243.0 | 9.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,273.7 | 779.0 | 9.34× faster |
| squared length | 3 elements | 619.7 | 66.3 | 9.34× faster |
| array split | 3 elements | 5,070.7 | 542.6 | 9.35× faster |
| isposinf | 3 elements | 1,627.9 | 174.0 | 9.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,639.3 | 602.2 | 9.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,301.2 | 779.7 | 9.36× faster |
| 3D vector squared length | pre-existing rows | 620.3 | 66.2 | 9.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,215.2 | 8,753.8 | 9.39× faster |
| Output reuse: amin | 8 × 3, float64 | 2,127.5 | 226.2 | 9.41× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,790.6 | 402.0 | 9.43× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 46,480.9 | 4,927.1 | 9.43× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 161,401.7 | 17,104.6 | 9.44× faster |
| Output reuse: amax | 8 × 3, float64 | 2,147.9 | 227.1 | 9.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,421.0 | 679.0 | 9.46× faster |
| isclose | 1,024 elements | 17,918.9 | 1,888.0 | 9.49× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,977.7 | 313.7 | 9.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,140.0 | 436.0 | 9.50× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,579.0 | 2,162.0 | 9.52× faster |
| 2D vector squared length | pre-existing rows | 627.2 | 65.9 | 9.52× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,815.9 | 400.8 | 9.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,883.0 | 6,495.3 | 9.53× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,623.6 | 2,155.6 | 9.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,050.5 | 317.5 | 9.61× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,761.5 | 287.0 | 9.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,018.7 | 1,248.0 | 9.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,483.5 | 671.5 | 9.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,594.0 | 165.0 | 9.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,859.5 | 296.0 | 9.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,765.0 | 2,253.0 | 9.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,821.0 | 2,257.5 | 9.67× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,070.8 | 1,248.7 | 9.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,487.2 | 6,348.6 | 9.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,932.0 | 302.5 | 9.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,056.2 | 830.6 | 9.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,077.2 | 832.6 | 9.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,467.5 | 2,315.5 | 9.70× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,361.7 | 3,843.3 | 9.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,551.0 | 673.5 | 9.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,568.5 | 880.8 | 9.73× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,095.5 | 832.2 | 9.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,843.0 | 497.0 | 9.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,662.0 | 887.6 | 9.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,641.5 | 373.0 | 9.76× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 165,711.1 | 16,969.3 | 9.77× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,376.6 | 1,163.8 | 9.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,382.5 | 2,288.5 | 9.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,903.6 | 194.2 | 9.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,876.3 | 191.3 | 9.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,002.5 | 407.5 | 9.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,766.0 | 383.0 | 9.83× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,819.3 | 285.3 | 9.88× faster |
| diagflat | 3 elements | 3,984.9 | 402.6 | 9.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,158.5 | 420.0 | 9.90× faster |
| split | 3 elements | 5,502.3 | 554.3 | 9.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,291.5 | 633.5 | 9.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,935.5 | 495.5 | 9.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,687.4 | 6,289.8 | 9.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,029.5 | 604.5 | 9.97× faster |
| linspace: dtype=int64 | 8 samples | 6,028.7 | 604.3 | 9.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,006.0 | 601.5 | 9.99× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,042.3 | 805.1 | 9.99× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,529.5 | 252.8 | 10.00× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,785.3 | 2,076.2 | 10.01× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,134.4 | 311.6 | 10.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,194.1 | 6,176.8 | 10.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,715.5 | 468.0 | 10.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,335.5 | 430.0 | 10.08× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,035.6 | 796.8 | 10.09× faster |
| allclose | 1,024 elements | 20,144.3 | 1,992.8 | 10.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,215.5 | 416.5 | 10.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,376.4 | 6,259.9 | 10.12× faster |
| prod | 3 elements | 1,459.7 | 144.1 | 10.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,181.4 | 313.0 | 10.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,955.0 | 486.5 | 10.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,375.5 | 429.0 | 10.20× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,505.5 | 6,317.9 | 10.21× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,331,690.6 | 521,582.0 | 10.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,661.5 | 5,731.5 | 10.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,475.5 | 338.5 | 10.27× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,236.5 | 8,787.3 | 10.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,129.0 | 401.5 | 10.28× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,154.1 | 5,646.4 | 10.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,345.1 | 1,974.7 | 10.30× faster |
| argwhere | 3 elements | 1,937.0 | 187.5 | 10.33× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,352.6 | 808.3 | 10.33× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,082.2 | 201.4 | 10.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,625.0 | 1,118.6 | 10.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,273.0 | 411.0 | 10.40× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,515,811.0 | 530,420.0 | 10.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,153.5 | 396.5 | 10.48× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,274.0 | 311.5 | 10.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,491.0 | 427.0 | 10.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,069.8 | 1,145.6 | 10.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,441.3 | 4,966.3 | 10.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,539.6 | 2,031.7 | 10.60× faster |
| Output reuse: amax | 512 × 3, float64 | 19,230.2 | 1,811.3 | 10.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,514.5 | 2,026.0 | 10.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,046.3 | 286.8 | 10.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,568.3 | 4,934.7 | 10.65× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,178,804.2 | 1,048,932.4 | 10.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,560.5 | 334.0 | 10.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,220.3 | 395.8 | 10.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,758.0 | 5,603.9 | 10.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 180,755.6 | 16,942.0 | 10.67× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,430.6 | 3,601.3 | 10.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,039.3 | 1,127.0 | 10.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,999.5 | 467.5 | 10.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,872.0 | 1,951.0 | 10.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 12,125.3 | 1,131.6 | 10.72× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,739.8 | 255.4 | 10.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,340.0 | 2,081.0 | 10.74× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,042.8 | 1,119.2 | 10.76× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 64,002.6 | 5,945.4 | 10.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,131.5 | 475.0 | 10.80× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,300.6 | 5,473.8 | 10.83× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,247.1 | 572.4 | 10.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,542.5 | 416.0 | 10.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,325.5 | 484.5 | 10.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,731.3 | 6,248.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,836.4 | 2,432.0 | 11.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,734.0 | 1,967.5 | 11.05× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,854.3 | 257.5 | 11.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,271.0 | 295.0 | 11.09× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,059.8 | 1,087.4 | 11.09× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,041.3 | 453.6 | 11.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,582.5 | 6,250.4 | 11.13× faster |
| mean | 1,024 elements | 2,899.8 | 259.9 | 11.16× faster |
| amin | 3 elements | 1,445.5 | 129.2 | 11.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 155,481.7 | 13,752.7 | 11.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,100.8 | 1,864.7 | 11.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 155,318.7 | 13,654.7 | 11.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,068.5 | 357.5 | 11.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,246.3 | 1,860.2 | 11.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,390.6 | 384.3 | 11.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.5 | 423.0 | 11.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 12,117,405.0 | 1,056,395.2 | 11.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,833.5 | 421.0 | 11.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,782.5 | 414.5 | 11.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,372.5 | 465.0 | 11.55× faster |
| tile | 3 elements | 2,404.1 | 208.0 | 11.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,670.0 | 486.0 | 11.67× faster |
| Arguments: size axis | 512 × 3, float64 | 1,844.8 | 157.2 | 11.73× faster |
| in-place mod | 1,024 elements | 9,067.5 | 771.0 | 11.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,034.1 | 427.5 | 11.78× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 26,802.4 | 2,268.2 | 11.82× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,435.3 | 290.0 | 11.85× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,708.0 | 1,747.7 | 11.85× faster |
| linspace: dtype=bool | 8 samples | 5,621.4 | 470.3 | 11.95× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,067.0 | 172.1 | 12.01× faster |
| linspace: endpoint=False | 512 samples | 4,948.5 | 411.9 | 12.02× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,481.6 | 289.4 | 12.03× faster |
| Arguments: size axis | 8 × 3, float64 | 1,795.5 | 149.1 | 12.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,891.0 | 405.5 | 12.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,817.1 | 399.3 | 12.07× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,417.0 | 2,311.1 | 12.30× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,056.1 | 483.0 | 12.54× faster |
| sum | 3 elements | 1,419.2 | 113.1 | 12.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,023.5 | 478.5 | 12.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,940.3 | 866.6 | 12.62× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,944.9 | 866.7 | 12.63× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,827.2 | 21,636.8 | 12.70× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,096.5 | 637.4 | 12.70× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,018.8 | 158.9 | 12.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,871.0 | 461.5 | 12.72× faster |
| linspace | 1,024 elements | 5,637.3 | 441.5 | 12.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,946.2 | 855.9 | 12.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,160.0 | 1,419.5 | 12.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,258.5 | 411.0 | 12.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,724.5 | 1,456.5 | 12.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,368.0 | 417.5 | 12.86× faster |
| linspace: retstep=True | 512 samples | 5,525.1 | 429.1 | 12.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,533.5 | 352.0 | 12.88× faster |
| amax | 3 elements | 1,423.0 | 110.4 | 12.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,016.5 | 1,391.5 | 12.95× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,842.2 | 605.4 | 12.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,723.0 | 439.0 | 13.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,029.3 | 385.7 | 13.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,816.5 | 1,433.5 | 13.13× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,249.1 | 931.7 | 13.15× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,175.0 | 469.5 | 13.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,055.8 | 833.4 | 13.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,062.3 | 831.9 | 13.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,017.9 | 826.8 | 13.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,259.0 | 319.5 | 13.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,706.7 | 28,110.9 | 13.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,104.0 | 28,061.3 | 13.33× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,617.6 | 28,162.8 | 13.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,856.0 | 363.5 | 13.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,526.0 | 28,003.7 | 13.37× faster |
| roll | 1,024 elements | 6,700.6 | 500.7 | 13.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,798.4 | 28,062.7 | 13.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,532.5 | 413.0 | 13.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 376,436.3 | 28,081.9 | 13.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,102.5 | 380.0 | 13.43× faster |
| unique: axis=0, return counts | 512 × 2 | 197,641.6 | 14,626.0 | 13.51× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,957.6 | 218.1 | 13.56× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,613.1 | 929.5 | 13.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,481.5 | 1,361.5 | 13.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,330.2 | 318.8 | 13.58× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,653.4 | 927.2 | 13.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,407.2 | 175.5 | 13.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,882.0 | 1,300.5 | 13.75× faster |
| 3D vector squared distance | pre-existing rows | 1,073.0 | 77.3 | 13.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,338.0 | 383.5 | 13.92× faster |
| 2D vector length (norm) | pre-existing rows | 1,062.1 | 76.2 | 13.94× faster |
| any | 3 elements | 2,005.3 | 143.1 | 14.02× faster |
| linalg.norm | 3 elements | 1,079.6 | 76.8 | 14.06× faster |
| 2D vector distance | pre-existing rows | 1,610.3 | 114.4 | 14.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,034.3 | 925.2 | 14.09× faster |
| 3D vector length (norm) | pre-existing rows | 1,085.5 | 77.0 | 14.09× faster |
| Arguments: unique equal nan | 8 elements | 8,938.2 | 633.3 | 14.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 29,312.0 | 2,076.9 | 14.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,465.5 | 2,086.5 | 14.12× faster |
| linspace: dtype=float64 | 512 samples | 5,878.2 | 414.9 | 14.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,385.5 | 380.0 | 14.17× faster |
| 3D vector distance | pre-existing rows | 1,637.1 | 115.3 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,725.0 | 332.5 | 14.21× faster |
| 2D vector squared distance | pre-existing rows | 1,075.6 | 75.7 | 14.21× faster |
| distance | 3 elements | 1,641.4 | 115.0 | 14.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,648.5 | 394.0 | 14.34× faster |
| unique: axis=0, return index | 512 × 2 | 209,055.4 | 14,550.4 | 14.37× faster |
| squared distance | 3 elements | 1,120.5 | 77.8 | 14.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,774.0 | 400.3 | 14.42× faster |
| linspace: endpoint=False | 8 samples | 4,221.0 | 292.5 | 14.43× faster |
| Output reuse: amin | 512 × 3, float64 | 19,368.9 | 1,341.2 | 14.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,455.6 | 28,477.7 | 14.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,105.1 | 28,521.0 | 14.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,761.0 | 327.0 | 14.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,301.9 | 28,442.6 | 14.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,067.5 | 347.0 | 14.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,332.5 | 364.5 | 14.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,122.7 | 28,294.4 | 14.64× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,706.4 | 28,303.6 | 14.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,117.1 | 28,292.8 | 14.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,431.0 | 370.0 | 14.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,894.0 | 332.0 | 14.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,729.5 | 1,201.0 | 14.76× faster |
| nanmax | 1,024 elements, finite/NaN | 3,078.1 | 208.0 | 14.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,635.0 | 853.5 | 14.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,796.0 | 391.5 | 14.80× faster |
| nanmin | 1,024 elements, finite/NaN | 3,081.4 | 206.6 | 14.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,403.5 | 361.5 | 14.95× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,044.9 | 2,276.8 | 14.95× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,471.8 | 48,769.2 | 15.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,000.0 | 865.0 | 15.03× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 734,781.8 | 48,853.0 | 15.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,020.3 | 48,853.0 | 15.05× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,918.5 | 48,773.0 | 15.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,519.7 | 48,286.4 | 15.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,847.0 | 319.5 | 15.17× faster |
| linspace: retstep=True | 8 samples | 4,774.8 | 314.5 | 15.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,866.0 | 320.0 | 15.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,957.0 | 1,245.0 | 15.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,680.5 | 373.0 | 15.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,914.3 | 322.3 | 15.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,022.9 | 48,249.4 | 15.25× faster |
| Output reuse: var | 8 × 3, float64 | 9,892.7 | 648.5 | 15.26× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 912,750.8 | 59,808.6 | 15.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,417.5 | 354.5 | 15.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,442.0 | 356.0 | 15.29× faster |
| roll | 3 elements | 6,002.0 | 389.6 | 15.40× faster |
| normalize | 3 elements | 1,831.9 | 118.4 | 15.47× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,936.1 | 14,997.2 | 15.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,532.0 | 353.0 | 15.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 959,910.6 | 61,223.0 | 15.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,518.5 | 351.5 | 15.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,493.5 | 349.0 | 15.74× faster |
| mean | 3 elements | 2,501.0 | 158.8 | 15.75× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 182,067.0 | 11,551.0 | 15.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 87,016.3 | 5,509.3 | 15.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,789.5 | 365.0 | 15.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 87,039.3 | 5,434.3 | 16.02× faster |
| 3D vector normalization | pre-existing rows | 1,898.2 | 118.1 | 16.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,484.0 | 341.0 | 16.08× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,822.3 | 299.8 | 16.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,428.5 | 337.0 | 16.11× faster |
| Output reuse: mean | 8 × 3, float64 | 3,846.8 | 238.6 | 16.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,401.0 | 334.5 | 16.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,545.8 | 404.8 | 16.17× faster |
| Output reuse: std | 8 × 3, float64 | 10,473.0 | 645.4 | 16.23× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,726.1 | 28,340.9 | 16.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,343.1 | 28,298.8 | 16.34× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,162.5 | 28,342.8 | 16.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,360.1 | 28,183.0 | 16.37× faster |
| 2D vector normalization | pre-existing rows | 1,932.7 | 117.8 | 16.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,220.2 | 28,148.9 | 16.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,407.0 | 28,152.9 | 16.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,315.0 | 748.0 | 16.46× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,634.5 | 885.5 | 16.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,638.5 | 1,000.9 | 16.62× faster |
| any | 1,024 elements | 2,419.0 | 143.9 | 16.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,483.5 | 678.0 | 16.94× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 942,818.8 | 55,551.8 | 16.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,761.5 | 398.0 | 16.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,660.5 | 388.0 | 17.17× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,963.0 | 172.4 | 17.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 987,208.4 | 57,258.6 | 17.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,857.5 | 859.5 | 17.29× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,043.3 | 290.4 | 17.37× faster |
| linspace: dtype=float64 | 8 samples | 5,114.5 | 294.4 | 17.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,234.5 | 746.0 | 17.74× faster |
| nanmin | 3 elements, finite/NaN | 2,645.4 | 148.7 | 17.79× faster |
| all | 3 elements | 1,870.7 | 105.1 | 17.80× faster |
| nanmax | 3 elements, finite/NaN | 2,675.2 | 150.0 | 17.83× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,490.7 | 305.9 | 17.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,331.5 | 628.0 | 18.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,028.0 | 666.5 | 18.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,551.0 | 739.0 | 18.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,099.5 | 384.5 | 18.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,303.5 | 393.5 | 18.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,060.2 | 533.9 | 18.84× faster |
| Arguments: var correction | 8 × 3, float64 | 9,986.8 | 529.9 | 18.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,049.5 | 635.5 | 18.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,116.5 | 633.5 | 19.13× faster |
| Arguments: unique options | 8 elements | 18,260.0 | 953.1 | 19.16× faster |
| unique: return counts | 8 elements | 9,454.5 | 492.9 | 19.18× faster |
| random.seed | seed value | 1,467.1 | 76.2 | 19.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,405.0 | 643.0 | 19.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,143.5 | 728.0 | 19.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,125.5 | 623.0 | 19.46× faster |
| Array protocol: contains | 3 int64 elements | 1,413.3 | 72.4 | 19.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,301.5 | 630.0 | 19.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,932.6 | 501.6 | 19.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,771.9 | 534.6 | 20.15× faster |
| Arguments: std correction | 8 × 3, float64 | 10,740.7 | 530.7 | 20.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,649.5 | 670.0 | 20.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,292.3 | 942.4 | 20.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,019.5 | 634.0 | 20.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,297.5 | 645.5 | 20.60× faster |
| coplanar: integer points | 576 elements | 33,672.3 | 1,631.6 | 20.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,948.5 | 627.0 | 20.65× faster |
| sum | 128 values, packed bool | 2,284.6 | 109.9 | 20.78× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,493.6 | 504.1 | 20.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,622.2 | 1,037.8 | 20.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,567.0 | 550.5 | 21.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,401.0 | 256.6 | 21.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,185.0 | 528.0 | 21.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,979.5 | 605.0 | 21.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,882.5 | 552.0 | 21.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,241.5 | 521.5 | 21.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,117.5 | 515.0 | 21.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 604.5 | 21.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,311.5 | 520.0 | 21.75× faster |
| random.randint | 3 elements | 4,363.0 | 200.5 | 21.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,310.5 | 514.0 | 22.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,103.5 | 550.0 | 22.01× faster |
| sum | 16,384 values, packed bool | 10,096.4 | 456.7 | 22.11× faster |
| linspace | 3 elements | 4,404.1 | 199.1 | 22.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,009.0 | 587.5 | 22.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,242.0 | 642.0 | 22.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,301.5 | 554.5 | 22.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,163.0 | 546.5 | 22.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,223.5 | 547.5 | 22.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,331.5 | 597.0 | 22.33× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,577.5 | 995.8 | 22.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,924.5 | 522.5 | 22.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,834.0 | 518.5 | 22.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,810.0 | 559.5 | 22.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,415.0 | 584.0 | 22.97× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 647,778.1 | 28,197.3 | 22.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,015.5 | 566.0 | 23.00× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,651.2 | 28,160.8 | 23.10× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,251.1 | 28,076.5 | 23.16× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,103.3 | 28,063.2 | 23.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,729.5 | 28,068.8 | 23.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,539.1 | 28,060.8 | 23.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,936.5 | 510.0 | 23.40× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,454.1 | 862.8 | 23.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,223.0 | 599.5 | 23.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,961.5 | 503.5 | 23.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,098.5 | 582.0 | 24.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,074.5 | 538.5 | 24.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,165.0 | 538.0 | 24.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,213.5 | 539.5 | 24.49× faster |
| var | 1,024 elements | 10,847.5 | 440.7 | 24.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,961.5 | 564.5 | 24.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,981.0 | 559.5 | 24.99× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,743.5 | 228.4 | 25.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,083.1 | 954.6 | 25.23× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,048.2 | 1,337.6 | 25.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,875.0 | 539.0 | 25.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,019.0 | 544.5 | 25.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,376.9 | 593.2 | 25.92× faster |
| std | 1,024 elements | 11,575.2 | 446.2 | 25.94× faster |
| nansum | 1,024 elements, finite/NaN | 7,453.8 | 284.2 | 26.23× faster |
| nansum | 3 elements, finite/NaN | 4,032.1 | 151.9 | 26.55× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,753.0 | 465.7 | 33.82× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,786.7 | 464.0 | 34.02× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,451.9 | 502.2 | 34.75× faster |
| unique | 3 elements | 7,560.0 | 214.8 | 35.20× faster |
| var | 3 elements | 8,815.4 | 234.8 | 37.54× faster |
| allclose | 3 elements | 16,071.4 | 423.9 | 37.91× faster |
| std | 3 elements | 9,612.3 | 240.0 | 40.06× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,882.1 | 338.1 | 41.05× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,945.1 | 338.2 | 41.23× faster |
| unique: axis=0, return index | 8 × 2 | 35,000.9 | 842.4 | 41.55× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,469.1 | 349.7 | 44.24× faster |
| unique: axis=0, return counts | 8 × 2 | 41,820.4 | 931.2 | 44.91× faster |
| isclose | 3 elements | 13,772.0 | 306.0 | 45.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,862.6 | 955.9 | 46.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,705.2 | 1,043.9 | 52.40× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 123,627.2 | 2,238.2 | 55.24× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,583.8 | 244.8 | 129.02× faster |
| 3D vector cross product | pre-existing rows | 14,806.3 | 114.7 | 129.11× faster |
| cross | 3 elements | 15,033.5 | 114.6 | 131.23× faster |
| Array protocol: repr | 3 int64 elements | 20,074.9 | 108.9 | 184.43× faster |
| coplanar | 4 points | 20,605.9 | 94.6 | 217.84× faster |
| coplanar | 1,024 points | 1,227,487.6 | 1,737.8 | 706.34× faster |
| get vector math | Python setting | — | 61.5 | — |
| set vector math | Python setting | — | 52.2 | — |
| vector math | Python setting | — | 1,089.4 | — |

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

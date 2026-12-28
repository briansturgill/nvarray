# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-28 14:06 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4782/5042**
Output reuse at or above 2.0× NumPy: **867/1372**
Median nvarray vs NumPy: **2.81× faster** · Average nvarray vs NumPy: **4.15× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 396.0 | 845.7 | 2.14× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 388.9 | 815.7 | 2.10× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,033.8 | 58,892.8 | 1.96× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,070.8 | 58,799.8 | 1.96× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,656.0 | 274,050.4 | 1.83× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,862.3 | 276,075.7 | 1.83× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 150,264.9 | 274,028.3 | 1.82× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,584.6 | 276,035.0 | 1.82× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 40,596.0 | 73,550.4 | 1.81× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,587.8 | 51,249.0 | 1.79× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,584.0 | 51,201.8 | 1.79× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,392.0 | 275,340.3 | 1.77× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,708.3 | 275,666.0 | 1.77× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,645.9 | 20,051.4 | 1.72× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 93,935.0 | 161,428.2 | 1.72× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,734.9 | 19,910.3 | 1.70× slower |
| interp **NumPy wins** | 1,024 elements | 7,461.9 | 12,492.7 | 1.67× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,447.2 | 35,025.8 | 1.63× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,057.0 | 61,463.3 | 1.62× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,297.4 | 61,720.1 | 1.61× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,624.2 | 34,842.8 | 1.61× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 102,604.0 | 163,085.8 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,867.4 | 33,888.8 | 1.55× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,554.2 | 34,623.0 | 1.54× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,777.2 | 33,376.8 | 1.53× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,132.4 | 33,828.6 | 1.53× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,606.4 | 34,539.6 | 1.53× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,983.6 | 33,389.8 | 1.52× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,365.2 | 38,276.2 | 1.51× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,387.6 | 38,159.8 | 1.50× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,198.8 | 33,362.0 | 1.50× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,367.2 | 36,580.0 | 1.50× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,558.2 | 36,766.0 | 1.50× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 694.3 | 1,036.4 | 1.49× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 342,584.3 | 509,844.6 | 1.49× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,706.8 | 36,688.4 | 1.48× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,930.6 | 36,872.2 | 1.48× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,921.8 | 32,419.4 | 1.48× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,567.4 | 33,051.8 | 1.46× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,173.4 | 32,393.4 | 1.46× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 682.0 | 993.2 | 1.46× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,498.2 | 35,501.4 | 1.45× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,210.2 | 37,926.4 | 1.45× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,658.6 | 37,036.0 | 1.44× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,262.2 | 37,877.0 | 1.44× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,782.0 | 35,738.2 | 1.44× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,429.0 | 35,116.8 | 1.44× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,059.6 | 37,332.2 | 1.43× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,503.8 | 35,052.4 | 1.43× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,360.6 | 36,781.0 | 1.40× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,992.6 | 36,408.2 | 1.35× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,597.9 | 12,814.6 | 1.34× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,303.8 | 41,543.0 | 1.33× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,736.6 | 40,679.4 | 1.32× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,007.4 | 26,457.8 | 1.32× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 40,110.6 | 52,766.4 | 1.32× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,043.6 | 24,974.9 | 1.31× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,890.8 | 12,932.8 | 1.31× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,779.8 | 39,937.4 | 1.30× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,001.0 | 24,549.1 | 1.29× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,566.8 | 39,356.6 | 1.29× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,759.2 | 39,499.8 | 1.28× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,980.4 | 39,698.6 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,020.2 | 25,505.2 | 1.27× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,831.4 | 36,610.0 | 1.27× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 56.0 | 71.0 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,840.0 | 36,546.2 | 1.27× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,278.8 | 4,142.2 | 1.26× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.5 | 71.2 | 1.26× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 347,304.5 | 434,917.6 | 1.25× slower |
| arccos **NumPy wins** | 1,024 elements | 6,305.0 | 7,858.3 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,824.2 | 35,838.8 | 1.24× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 364,795.5 | 450,557.6 | 1.24× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,127.6 | 24,771.0 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,053.0 | 38,211.0 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,712.0 | 35,288.8 | 1.23× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,137.2 | 38,245.8 | 1.23× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,494.7 | 9,163.6 | 1.22× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,966.6 | 29,171.6 | 1.22× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,690.2 | 9,346.2 | 1.22× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,089.8 | 24,271.0 | 1.21× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,097.2 | 24,220.2 | 1.21× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,946.4 | 23,840.8 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,528.6 | 24,455.0 | 1.19× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,032.8 | 23,819.4 | 1.19× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 365,336.5 | 432,671.9 | 1.18× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,583.0 | 27,812.0 | 1.18× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,152.2 | 28,283.8 | 1.17× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,698.2 | 27,715.0 | 1.17× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,440.0 | 16,876.4 | 1.17× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,629.8 | 13,565.3 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,380.2 | 23,767.2 | 1.17× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,851.8 | 4,487.9 | 1.17× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,954.2 | 27,766.6 | 1.16× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,408.2 | 28,139.4 | 1.15× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,661.4 | 27,097.6 | 1.15× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,978.4 | 27,401.4 | 1.14× slower |
| squared length **NumPy wins** | 16,384 values, stepped bool | 5,890.3 | 6,725.0 | 1.14× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,651.0 | 4,139.1 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,512.0 | 24,349.4 | 1.13× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 668,888.6 | 754,477.4 | 1.13× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,339.2 | 1,510.4 | 1.13× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 727,937.9 | 820,600.3 | 1.13× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 666,513.9 | 747,163.2 | 1.12× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,495.6 | 23,995.4 | 1.12× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,463.8 | 23,878.2 | 1.11× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,889.3 | 6,534.0 | 1.11× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,431.4 | 2,679.1 | 1.10× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,365.8 | 27,818.8 | 1.10× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 840,921.1 | 919,949.6 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,159.4 | 26,379.6 | 1.09× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,162.0 | 26,309.6 | 1.09× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 835,579.5 | 908,712.4 | 1.09× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,357.4 | 26,479.4 | 1.09× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,377.2 | 27,573.4 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,623.4 | 22,404.2 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,438.0 | 26,491.0 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,050.0 | 71,550.2 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 54,677.8 | 58,886.4 | 1.08× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 679.9 | 731.9 | 1.08× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,403.3 | 16,576.1 | 1.08× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,226.0 | 71,248.2 | 1.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,388.6 | 23,002.2 | 1.08× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 706.3 | 757.0 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,022.4 | 70,737.2 | 1.07× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,049.8 | 28,971.6 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 682.3 | 730.2 | 1.07× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,058.5 | 6,459.7 | 1.07× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 854,686.4 | 909,884.2 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,517.4 | 22,884.0 | 1.06× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 768,396.2 | 816,895.8 | 1.06× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 858,092.1 | 912,061.9 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,658.6 | 36,833.8 | 1.06× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,258.2 | 28,958.6 | 1.06× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,268.0 | 33,187.8 | 1.06× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,485.4 | 22,795.0 | 1.06× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,302.8 | 26,838.0 | 1.06× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,482.0 | 65,143.2 | 1.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 62,192.2 | 65,786.0 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 52,149.8 | 55,159.4 | 1.06× slower |
| unique **NumPy wins** | 1,024 elements | 11,066.4 | 11,704.9 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 83.5 | 88.2 | 1.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,252.6 | 33,026.6 | 1.06× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,921.2 | 36,831.4 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,519.6 | 62,734.6 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 56,465.6 | 59,449.2 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,134.0 | 32,765.6 | 1.05× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 69,045.8 | 72,662.0 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,822.6 | 29,263.2 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,649.2 | 29,074.0 | 1.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,122.0 | 25,348.0 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 56,361.0 | 59,130.8 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 54,914.8 | 57,589.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.5 | 1.05× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,877.3 | 4,059.1 | 1.05× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,172.4 | 25,303.0 | 1.05× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 698.1 | 730.5 | 1.05× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,399.8 | 64,236.0 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,191.4 | 25,287.4 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 46,438.8 | 48,524.4 | 1.04× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,311.2 | 11,818.9 | 1.04× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,513.0 | 1,580.7 | 1.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 741.5 | 773.5 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 672.5 | 701.5 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 55,533.2 | 57,869.6 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 84.2 | 87.8 | 1.04× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,295.4 | 11,761.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.0 | 87.3 | 1.04× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,172.0 | 85,365.3 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 695.2 | 721.6 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 675.0 | 700.7 | 1.04× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,327.6 | 6,567.8 | 1.04× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 69,519.3 | 72,134.3 | 1.04× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,180.3 | 9,524.7 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,475.0 | 28,498.2 | 1.04× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,032.2 | 24,916.2 | 1.04× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,435.3 | 85,430.0 | 1.04× slower |
| stack: rank 3, int64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 83,169.7 | 86,123.0 | 1.04× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 711.6 | 736.8 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 973.1 | 1,007.5 | 1.04× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 678.9 | 702.7 | 1.04× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,393.4 | 11,790.7 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,624.2 | 32,719.6 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,753.4 | 35,908.0 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,239.0 | 28,138.0 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 713.5 | 736.6 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 35,405.0 | 36,545.4 | 1.03× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 680.6 | 702.5 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,496.6 | 27,335.4 | 1.03× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,641.7 | 85,244.7 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 539,966.4 | 556,773.8 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,747.6 | 76,037.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 53,764.2 | 55,405.6 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,472.8 | 32,427.2 | 1.03× slower |
| stack: rank 3, int64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 95,922.0 | 98,759.7 | 1.03× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,545.2 | 28,359.8 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 46,451.0 | 47,816.8 | 1.03× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 238,694.6 | 245,706.2 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,952.6 | 69,933.6 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,452.5 | 6,639.4 | 1.03× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,355.9 | 11,684.5 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,196.0 | 32,054.2 | 1.03× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,293.8 | 6,466.7 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,417.8 | 27,142.2 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,889.3 | 75,880.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,912.0 | 75,901.9 | 1.03× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,380.4 | 11,685.7 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,896.4 | 35,809.2 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 746.8 | 766.2 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,658.8 | 28,375.4 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,601.0 | 69,338.0 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 783,374.2 | 802,535.0 | 1.02× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 35,359.8 | 36,199.8 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,316.4 | 76,037.3 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 746.1 | 763.3 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,541.6 | 6,690.3 | 1.02× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 735.3 | 750.4 | 1.02× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,964.1 | 15,249.4 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,528.0 | 27,022.2 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 62,007.4 | 63,149.6 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 751.3 | 764.6 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 57,223.8 | 58,193.8 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 740.8 | 753.2 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 764.0 | 776.8 | 1.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,220.0 | 31,739.2 | 1.02× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 791,153.2 | 803,738.6 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 157,283.0 | 159,715.8 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,399.8 | 31,865.0 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 64,128.2 | 65,073.4 | 1.01× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 70,184.0 | 71,211.3 | 1.01× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 758.0 | 769.0 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,380.6 | 11,526.4 | 1.01× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,328.0 | 101,550.0 | 1.01× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,696.1 | 8,777.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,445.4 | 76,122.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,435.3 | 76,110.7 | 1.01× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,595.0 | 11,693.2 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,537.4 | 6,592.6 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 46,494.0 | 46,878.8 | 1.01× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,350.6 | 9,426.7 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,402.0 | 67,944.8 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 749.6 | 755.6 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,474.7 | 76,044.7 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 61,933.8 | 62,397.2 | 1.01× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,704.6 | 11,791.2 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 48,693.2 | 48,908.6 | 1.00× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,671.1 | 11,721.1 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 46,753.2 | 46,951.0 | 1.00× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,333.6 | 40,496.6 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,882.4 | 76,185.4 | 1.00× slower |
| stack: rank 3, int64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 68,940.7 | 69,179.3 | 1.00× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,574.4 | 11,607.5 | 1.00× slower |
| stack: rank 3, float64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 99,117.7 | 99,384.3 | 1.00× slower |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 81,349.1 | 81,559.9 | 1.00× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,639.6 | 11,659.4 | 1.00× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,176.2 | 10,187.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 57.1 | 57.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.3 | 52.3 | 1.00× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,326.7 | 15,334.0 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 35,476.2 | 35,481.0 | 1.00× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,188.7 | 49,180.0 | 1.00× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 546,363.4 | 545,956.8 | 1.00× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 739.2 | 738.6 | 1.00× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 730.4 | 729.8 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,669.1 | 21,648.9 | 1.00× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,076.7 | 40,023.0 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,894.6 | 8,882.2 | 1.00× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 40,600.0 | 40,529.4 | 1.00× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 40,512.0 | 40,436.0 | 1.00× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 15,295.2 | 15,259.5 | 1.00× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 730.7 | 728.4 | 1.00× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 740.8 | 738.4 | 1.00× faster |
| minimum | 35,937 × 1, float64 | 15,105.6 | 15,056.6 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 35,594.0 | 35,468.8 | 1.00× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,654.1 | 11,612.6 | 1.00× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 49,168.6 | 48,986.6 | 1.00× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,533.1 | 6,506.5 | 1.00× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 82,808.8 | 82,451.6 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,513.6 | 116,976.4 | 1.00× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,300.7 | 40,111.4 | 1.00× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,319.0 | 40,119.3 | 1.00× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 11,608.8 | 11,549.7 | 1.01× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 245,484.2 | 243,867.6 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,369.2 | 116,590.2 | 1.01× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,769.9 | 11,691.1 | 1.01× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,674.8 | 10,593.5 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 11,631.3 | 11,538.9 | 1.01× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 69,499.6 | 68,940.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,836.8 | 27,610.4 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 61,422.0 | 60,885.8 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 70,251.0 | 69,571.4 | 1.01× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,407.2 | 3,372.9 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,786.6 | 40,354.6 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,467.9 | 26,170.0 | 1.01× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 40,766.3 | 40,298.6 | 1.01× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,925.7 | 40,455.0 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,751.7 | 10,627.7 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,472.4 | 116,098.6 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,092.3 | 20,836.5 | 1.01× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 103,571.7 | 102,140.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,314.8 | 11,157.2 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,734.2 | 10,578.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,501.6 | 15,269.5 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,210.0 | 40,586.6 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 15,524.5 | 15,288.6 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 48,883.0 | 48,083.6 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,168.0 | 16,878.1 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,825.0 | 11,617.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,059.5 | 49,180.5 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,662.6 | 10,468.7 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,997.0 | 21,592.9 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 292,082.9 | 286,614.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,231.5 | 40,434.5 | 1.02× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,520.8 | 15,218.9 | 1.02× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,821.3 | 9,623.5 | 1.02× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,286.0 | 11,055.1 | 1.02× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 509.0 | 498.5 | 1.02× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,168.3 | 49,110.7 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,461.8 | 11,211.6 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,941.5 | 11,672.9 | 1.02× faster |
| Contour: minimum identical | 10,000 elements | 2,844.8 | 2,780.8 | 1.02× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,335.7 | 14,973.9 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,316.1 | 11,020.3 | 1.03× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 50,869.0 | 49,532.0 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,821.6 | 8,587.6 | 1.03× faster |
| sinh | 1,024 elements | 13,954.5 | 13,580.2 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,795.5 | 12,448.2 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,066.9 | 24,373.2 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,817.5 | 19,265.5 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 87,572.6 | 85,129.0 | 1.03× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 49,153.8 | 47,779.4 | 1.03× faster |
| arcsinh | 1,024 elements | 17,062.6 | 16,584.4 | 1.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,002.4 | 48,598.7 | 1.03× faster |
| tan | 1,024 elements | 8,248.4 | 8,013.6 | 1.03× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 15,349.5 | 14,895.3 | 1.03× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,698.2 | 4,557.7 | 1.03× faster |
| pow | 1,024 elements | 16,714.1 | 16,209.1 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,185.2 | 14,716.6 | 1.03× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 15,340.4 | 14,862.7 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 126,446.2 | 122,507.2 | 1.03× faster |
| Arguments: interp boundaries | 512 elements | 3,228.7 | 3,126.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,411.1 | 20,721.9 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 126,490.2 | 122,406.6 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,192.9 | 10,826.4 | 1.03× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.7 | 713.3 | 1.03× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 88,371.6 | 85,441.6 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,006.0 | 19,342.1 | 1.03× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,387,105.2 | 1,340,999.2 | 1.03× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,466.4 | 14,951.9 | 1.03× faster |
| Contour: minimum identical | 16,384 elements | 5,270.2 | 5,094.6 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,465.3 | 14,942.6 | 1.03× faster |
| arctan2 | 1,024 elements | 16,722.4 | 16,155.3 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,193.6 | 122,875.2 | 1.04× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 737.8 | 712.2 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 11,195.2 | 10,806.7 | 1.04× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 737.0 | 711.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,637.0 | 20,884.0 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,533.0 | 120,179.8 | 1.04× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 271.9 | 262.3 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,939.2 | 11,515.4 | 1.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,415.1 | 4,255.3 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 119,706.4 | 115,350.8 | 1.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 23,863.4 | 22,983.6 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,955.8 | 120,333.2 | 1.04× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,041.0 | 122,316.4 | 1.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,401.0 | 4,235.6 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,378.1 | 10,946.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,867.5 | 23,913.0 | 1.04× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,398,631.2 | 1,344,161.4 | 1.04× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,379.3 | 14,777.1 | 1.04× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,304.7 | 1,253.5 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,416.9 | 10,966.6 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,700.6 | 16,997.6 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,345.6 | 14,733.3 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,063.9 | 17,340.4 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,174.0 | 24,165.5 | 1.04× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,576.3 | 14,951.6 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 163,117.2 | 156,573.6 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,571.4 | 119,537.0 | 1.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,155.0 | 49,064.1 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,702.0 | 21,770.2 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,151.2 | 119,937.4 | 1.04× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 741.8 | 710.8 | 1.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,397.0 | 63,577.0 | 1.04× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 15,011.1 | 14,370.8 | 1.04× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 11,203.5 | 10,717.4 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,396.0 | 14,715.0 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,284.1 | 10,780.3 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 120,485.6 | 115,105.6 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 860.5 | 821.4 | 1.05× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 33,921.6 | 32,379.6 | 1.05× faster |
| expm1 | 1,024 elements | 7,509.6 | 7,157.7 | 1.05× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,903.6 | 3,719.6 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 121,361.2 | 115,529.2 | 1.05× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,231.8 | 14,492.5 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 15,379.0 | 14,631.4 | 1.05× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,302.6 | 14,558.5 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,385.0 | 10,829.6 | 1.05× faster |
| Arguments: tobytes order | 512 × 3, float64 | 919.6 | 874.7 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,004.9 | 19,966.0 | 1.05× faster |
| arctan | 1,024 elements | 6,253.3 | 5,942.4 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,251.6 | 17,338.9 | 1.05× faster |
| power | 1,024 elements | 17,098.7 | 16,243.1 | 1.05× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 67,339.4 | 63,951.7 | 1.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,394,472.8 | 1,324,103.8 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,366.8 | 14,589.2 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,104.3 | 62,700.7 | 1.05× faster |
| Contour: read-only buffer | 100 × 2, float64 | 507.1 | 480.8 | 1.05× faster |
| log1p | 1,024 elements | 8,376.7 | 7,933.7 | 1.06× faster |
| log | 1,024 elements | 6,124.2 | 5,797.6 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,742.8 | 10,163.1 | 1.06× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,843.6 | 9,311.1 | 1.06× faster |
| Contour: minimum identical | 4,096 elements | 1,345.4 | 1,270.8 | 1.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,489.7 | 62,785.3 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 67,319.3 | 63,566.0 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 579,087.1 | 546,080.1 | 1.06× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 67,957.4 | 64,070.3 | 1.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,217.7 | 63,370.4 | 1.06× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,477.5 | 1,392.6 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,609.1 | 26,009.4 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,523.3 | 8,960.7 | 1.06× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 33,688.3 | 31,691.4 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 577,480.4 | 542,304.4 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 810.2 | 760.7 | 1.07× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,404.6 | 14,462.7 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 15,323.8 | 14,384.3 | 1.07× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 66,323.7 | 62,244.4 | 1.07× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,939.1 | 8,382.7 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,941.5 | 24,322.9 | 1.07× faster |
| sin | 1,024 elements | 7,019.0 | 6,579.6 | 1.07× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 68,015.0 | 63,745.6 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,969.4 | 8,406.3 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,711.7 | 37,186.4 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,607.7 | 30,502.6 | 1.07× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,069.3 | 999.8 | 1.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 87,660.3 | 81,946.0 | 1.07× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 66,809.0 | 62,453.3 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,290.1 | 13,358.4 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,584.0 | 17,352.9 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,294.3 | 23,611.0 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,508.5 | 20,047.5 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,574.0 | 23,830.4 | 1.07× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 801.0 | 745.8 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,056.2 | 26,121.2 | 1.07× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,115.4 | 8,482.3 | 1.07× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,941.2 | 4,595.8 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,660.9 | 12,704.6 | 1.08× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 68,311.0 | 63,492.7 | 1.08× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 802.8 | 746.0 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,082.5 | 26,092.9 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 89,030.6 | 82,717.7 | 1.08× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 15,376.0 | 14,281.1 | 1.08× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 68,703.7 | 63,748.3 | 1.08× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,415.5 | 1,312.2 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 3,975.8 | 3,684.1 | 1.08× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,421,477.4 | 1,316,451.2 | 1.08× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,248.3 | 61,349.3 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 34,034.7 | 31,511.3 | 1.08× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 15,523.1 | 14,370.4 | 1.08× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 68,378.9 | 63,275.3 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,962.9 | 8,291.6 | 1.08× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,013.5 | 936.6 | 1.08× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,729.8 | 10,836.3 | 1.08× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 15,534.9 | 14,349.8 | 1.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,695.7 | 23,729.0 | 1.08× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 15,559.2 | 14,356.5 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,496.6 | 30,860.4 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,855.4 | 17,362.5 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 808.6 | 744.5 | 1.09× faster |
| bincount | 1,024 elements | 1,365.9 | 1,257.2 | 1.09× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 47,647.4 | 43,846.0 | 1.09× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,487.9 | 3,209.3 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,842.6 | 1,695.0 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,554.9 | 18,899.2 | 1.09× faster |
| log2 | 1,024 elements | 7,428.4 | 6,818.1 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,403.5 | 24,216.9 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,959.7 | 30,209.0 | 1.09× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,502.3 | 3,209.5 | 1.09× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,128,316.4 | 1,033,976.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,030.0 | 19,243.6 | 1.09× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 531.0 | 485.7 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,185,422.2 | 1,083,531.4 | 1.09× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,824.5 | 4,407.6 | 1.09× faster |
| Contour: read-only buffer | 12 × 2, float64 | 505.4 | 461.7 | 1.09× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,707.0 | 4,299.3 | 1.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 26,074.3 | 23,811.4 | 1.10× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,129,726.0 | 1,030,823.2 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,615.5 | 1,474.1 | 1.10× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,540.5 | 3,219.2 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,077.6 | 70,050.1 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 141.2 | 128.2 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,691.8 | 9,705.7 | 1.10× faster |
| log10 | 1,024 elements | 9,420.9 | 8,551.9 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,968.6 | 68,043.6 | 1.10× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,453.4 | 23,096.3 | 1.10× faster |
| Contour: read-only buffer | 36 × 2, float64 | 506.6 | 459.5 | 1.10× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,136,672.0 | 1,027,684.6 | 1.11× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,581.8 | 18,598.2 | 1.11× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,129,192.4 | 1,019,742.6 | 1.11× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,545.6 | 23,052.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 25,767.7 | 23,220.4 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,187,790.0 | 1,068,145.6 | 1.11× faster |
| searchsorted | 1,024 elements | 13,747.0 | 12,357.0 | 1.11× faster |
| cos | 1,024 elements | 7,610.9 | 6,838.4 | 1.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,937.0 | 23,276.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,911.6 | 23,250.6 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 26,380.6 | 23,656.4 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,538.6 | 19,304.0 | 1.12× faster |
| Arguments: tobytes order | 8 × 3, float64 | 365.1 | 327.0 | 1.12× faster |
| ravel multi index | 3 elements | 1,058.3 | 947.5 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,208.4 | 1,080.5 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 25,949.0 | 23,187.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.5 | 116.6 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 232.9 | 208.0 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 26,106.0 | 23,269.6 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,314.3 | 24,324.7 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,759.1 | 2,455.7 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,043.0 | 23,136.9 | 1.13× faster |
| in-place power | 1,024 elements | 749.5 | 665.4 | 1.13× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,665.0 | 20,114.7 | 1.13× faster |
| arcsin | 1,024 elements | 6,298.3 | 5,588.9 | 1.13× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 693.0 | 614.8 | 1.13× faster |
| Array method: reshape | 1,024 elements | 208.5 | 184.9 | 1.13× faster |
| Array method: transpose | 3 elements | 244.1 | 216.2 | 1.13× faster |
| Arguments: ravel multi index modes | 8 elements | 961.9 | 851.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,605.3 | 22,652.6 | 1.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,877.9 | 21,104.6 | 1.13× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,841.8 | 20,172.9 | 1.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,141.8 | 13,356.7 | 1.13× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,613.1 | 3,183.6 | 1.13× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,591.6 | 19,009.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 145.5 | 128.1 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 953.9 | 839.1 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,958.0 | 23,707.9 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 970.9 | 853.6 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,099.4 | 966.5 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,506.1 | 20,656.4 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 977.4 | 858.0 | 1.14× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,223,961.0 | 1,073,601.2 | 1.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,695.0 | 22,519.0 | 1.14× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 17,484.8 | 15,317.6 | 1.14× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,899.5 | 27,039.3 | 1.14× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 602,775.0 | 526,758.0 | 1.14× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,496.5 | 1,307.2 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,529.8 | 20,524.2 | 1.15× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 604,597.0 | 527,293.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 26,136.9 | 22,763.4 | 1.15× faster |
| Array method: tolist | 3 elements | 129.9 | 113.1 | 1.15× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 705.7 | 614.2 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,943.4 | 14,737.9 | 1.15× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,229,498.0 | 1,066,537.2 | 1.15× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,385.5 | 2,934.4 | 1.15× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,581.0 | 13,484.6 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,582.6 | 21,269.0 | 1.16× faster |
| Arguments: bincount minlength | 512 elements | 906.8 | 784.2 | 1.16× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,029.7 | 12,089.5 | 1.16× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,972.4 | 13,757.4 | 1.16× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,210.5 | 18,265.8 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 133.5 | 114.9 | 1.16× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 931.9 | 801.5 | 1.16× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,273.0 | 60,401.2 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 26,036.0 | 22,376.3 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,231.2 | 12,223.3 | 1.16× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,182.6 | 12,176.5 | 1.16× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,277.0 | 24,149.0 | 1.17× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,389.4 | 12,287.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.9 | 125.3 | 1.17× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 722.3 | 615.7 | 1.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,152.8 | 2,687.1 | 1.17× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,083.2 | 60,521.6 | 1.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,016.1 | 865.0 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,564.6 | 13,249.7 | 1.17× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,435.3 | 12,283.2 | 1.18× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,125.8 | 12,018.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 238.3 | 202.8 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,473.1 | 12,301.0 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,649.4 | 13,296.5 | 1.18× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,350,480.6 | 1,146,634.2 | 1.18× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 541,962.0 | 459,805.2 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,484.4 | 14,808.5 | 1.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 9,025.4 | 7,638.8 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,551.6 | 12,313.0 | 1.18× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,608.5 | 3,052.1 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,439.8 | 14,743.0 | 1.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,973.4 | 20,200.0 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,486.0 | 14,706.3 | 1.19× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 951.1 | 798.5 | 1.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,560.8 | 19,742.6 | 1.19× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 735.3 | 615.9 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 286.0 | 238.8 | 1.20× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 552,781.0 | 460,993.2 | 1.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,206.6 | 61,041.7 | 1.20× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,830.7 | 6,524.4 | 1.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,113.2 | 8,424.7 | 1.20× faster |
| Array method: tobytes | 3 elements | 108.6 | 90.4 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.8 | 156.2 | 1.20× faster |
| exp | 1,024 elements | 6,052.6 | 5,033.0 | 1.20× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,385.1 | 2,811.7 | 1.20× faster |
| take | 1,024 elements | 2,386.8 | 1,981.2 | 1.20× faster |
| mean: empty rows | 10,000 elements | 14,396.9 | 11,943.0 | 1.21× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,897.8 | 9,039.4 | 1.21× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,781.6 | 19,723.4 | 1.21× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,846.6 | 19,773.2 | 1.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,254.3 | 60,653.0 | 1.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,117.5 | 8,370.9 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 1,018.9 | 842.4 | 1.21× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,291.6 | 16,768.5 | 1.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,673.4 | 12,104.6 | 1.21× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 19,934.8 | 16,438.9 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,357,451.6 | 1,119,089.4 | 1.21× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,930.4 | 6,533.9 | 1.21× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,260.1 | 8,450.8 | 1.21× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,471.0 | 14,359.7 | 1.22× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 211,693.0 | 173,758.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,182.7 | 2,611.7 | 1.22× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,306.0 | 8,454.4 | 1.22× faster |
| Arguments: identity dtype | 512 × 512, int64 | 46,697.5 | 38,303.5 | 1.22× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,352.1 | 8,486.9 | 1.22× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,426.0 | 8,543.7 | 1.22× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,576.2 | 2,929.8 | 1.22× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,952.2 | 6,513.7 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,686.5 | 3,019.5 | 1.22× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 213,013.0 | 174,411.0 | 1.22× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,405.5 | 8,516.9 | 1.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,695.0 | 20,177.0 | 1.22× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 15,171.9 | 12,389.4 | 1.22× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 15,227.1 | 12,421.3 | 1.23× faster |
| where(condition): 1d | 8 elements | 375.0 | 305.5 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,651.2 | 14,369.5 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,103.3 | 2,520.6 | 1.23× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 729.2 | 591.9 | 1.23× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 15,104.3 | 12,260.3 | 1.23× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,848.9 | 12,045.1 | 1.23× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 15,080.3 | 12,230.6 | 1.23× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 728.9 | 590.9 | 1.23× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 15,361.5 | 12,420.5 | 1.24× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,584.3 | 1,280.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,725.3 | 20,780.7 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,534.6 | 8,494.1 | 1.24× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 731.2 | 589.5 | 1.24× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 15,080.6 | 12,152.0 | 1.24× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,086.4 | 29,076.6 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,590.5 | 10,143.5 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,192.3 | 2,569.7 | 1.24× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,423.4 | 9,996.6 | 1.24× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 731.5 | 587.5 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,272.4 | 2,625.5 | 1.25× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 15,138.5 | 12,143.4 | 1.25× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,323.5 | 1,863.3 | 1.25× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 35,609.5 | 28,545.3 | 1.25× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,272.4 | 9,813.0 | 1.25× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,187.5 | 10,539.8 | 1.25× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,359.6 | 1,885.6 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,400.2 | 53,056.6 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,805.7 | 3,040.5 | 1.25× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,395.5 | 1,912.2 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 893.5 | 712.5 | 1.25× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,683.4 | 10,103.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,145.9 | 2,505.3 | 1.26× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,590.1 | 47,428.6 | 1.26× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,665.0 | 18,034.7 | 1.26× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 208,462.7 | 165,690.0 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,817.8 | 8,595.7 | 1.26× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,341.1 | 1,858.1 | 1.26× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 15,076.2 | 11,948.3 | 1.26× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 580,238.2 | 459,133.8 | 1.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,365.6 | 10,573.0 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,220.5 | 1,755.5 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 773.0 | 611.1 | 1.27× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,678.4 | 6,062.2 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,855.7 | 8,566.0 | 1.27× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,793.5 | 7,723.2 | 1.27× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,349.0 | 1,852.0 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 11,084.2 | 8,737.7 | 1.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,841.9 | 11,691.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,627.0 | 20,185.6 | 1.27× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,651.5 | 6,024.5 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,968.5 | 8,635.3 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,729.9 | 10,014.5 | 1.27× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,160.8 | 5,631.8 | 1.27× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 709.9 | 556.4 | 1.28× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 17,497.0 | 13,684.1 | 1.28× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,990.6 | 11,720.4 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,420.2 | 9,710.1 | 1.28× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,598.6 | 6,719.2 | 1.28× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,555.9 | 6,678.0 | 1.28× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 588.9 | 459.6 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,742.8 | 9,939.8 | 1.28× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,364.6 | 1,843.3 | 1.28× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,454.6 | 46,236.3 | 1.29× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,897.6 | 6,141.7 | 1.29× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 494.8 | 384.4 | 1.29× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,671.0 | 8,277.4 | 1.29× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,770.3 | 17,661.0 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,928.2 | 6,149.2 | 1.29× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,598.0 | 8,219.3 | 1.29× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 273.5 | 212.1 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,356.7 | 2,601.3 | 1.29× faster |
| Array method: ravel | 1,024 elements | 141.6 | 109.6 | 1.29× faster |
| Array method: ravel | 3 elements | 141.7 | 109.6 | 1.29× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 209,369.4 | 161,766.3 | 1.29× faster |
| Arguments: empty dtype | 8 × 3, int64 | 269.3 | 208.0 | 1.29× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 35,270.0 | 27,221.4 | 1.30× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,910.8 | 8,418.0 | 1.30× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,625.1 | 2,024.3 | 1.30× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 59,509.0 | 45,863.3 | 1.30× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,702.1 | 6,703.2 | 1.30× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 584,790.8 | 450,421.2 | 1.30× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,697.3 | 6,694.9 | 1.30× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 549,200.2 | 422,666.2 | 1.30× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 59,550.9 | 45,802.3 | 1.30× faster |
| Array method: reshape | 3 elements | 208.4 | 160.2 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,999.9 | 6,916.6 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.2 | 123.0 | 1.30× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,538.0 | 29,513.8 | 1.31× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,457.9 | 7,209.8 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,474.6 | 2,647.7 | 1.31× faster |
| where(condition): 2d | 8 × 2 | 684.5 | 521.3 | 1.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,817.4 | 53,100.6 | 1.31× faster |
| integer pow | 1,024 elements, int64 | 2,394.5 | 1,820.6 | 1.32× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,747.3 | 8,924.7 | 1.32× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,985.5 | 8,344.8 | 1.32× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 69,292.8 | 52,629.8 | 1.32× faster |
| sqrt | 1,024 elements | 1,186.9 | 901.5 | 1.32× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,848.3 | 53,018.3 | 1.32× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 690.9 | 524.4 | 1.32× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,883.8 | 7,500.5 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,268.7 | 53,307.0 | 1.32× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,188.7 | 57,009.7 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,803.5 | 9,702.2 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,881.0 | 9,757.0 | 1.32× faster |
| integer power | 1,024 elements, int64 | 2,398.3 | 1,816.3 | 1.32× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 51,126.0 | 38,707.9 | 1.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 555,997.0 | 420,821.8 | 1.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,015.5 | 1,524.0 | 1.32× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 70,081.6 | 52,982.3 | 1.32× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 550,966.4 | 416,414.4 | 1.32× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 340.1 | 256.3 | 1.33× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,940.7 | 7,481.6 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,394.1 | 1,048.4 | 1.33× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,548.0 | 10,938.8 | 1.33× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 545,225.4 | 409,935.8 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.6 | 811.2 | 1.33× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,998.2 | 8,249.3 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,069.7 | 6,051.8 | 1.33× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,295.1 | 9,208.3 | 1.34× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,981.7 | 56,868.7 | 1.34× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,248.4 | 6,170.4 | 1.34× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 11,162.6 | 8,343.5 | 1.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,621.6 | 56,516.3 | 1.34× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 75,895.0 | 56,700.3 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,531.6 | 7,118.4 | 1.34× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,090.2 | 9,023.7 | 1.34× faster |
| hypot | 1,024 elements | 9,093.9 | 6,786.7 | 1.34× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,352.0 | 1,006.6 | 1.34× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,215.2 | 1,649.3 | 1.34× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 70,955.0 | 52,691.7 | 1.35× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,931.8 | 52,664.2 | 1.35× faster |
| integer operator.power | 1,024 elements, int64 | 2,446.4 | 1,815.5 | 1.35× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 11,146.7 | 8,270.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,238.3 | 6,853.2 | 1.35× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,420.4 | 1,792.6 | 1.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,732.0 | 7,941.6 | 1.35× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,031.4 | 56,163.0 | 1.35× faster |
| Contour: minimum identical | 2,048 elements | 935.5 | 689.9 | 1.36× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 74,754.7 | 54,976.3 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,207.3 | 1,622.7 | 1.36× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,533.6 | 9,211.4 | 1.36× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,965.1 | 9,518.6 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.7 | 110.6 | 1.36× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,881.0 | 5,045.4 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,578.3 | 52,431.1 | 1.37× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,367.0 | 26,633.7 | 1.37× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,403.7 | 26,660.4 | 1.37× faster |
| in-place power | 3 elements | 424.1 | 310.4 | 1.37× faster |
| Array method: astype | 1,024 elements | 828.3 | 605.9 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,620.0 | 7,032.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,733.3 | 7,840.4 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,337.5 | 6,801.7 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,325.2 | 2,420.4 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 11,088.5 | 8,006.6 | 1.38× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 21,305.7 | 15,367.5 | 1.39× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,710.3 | 26,431.0 | 1.39× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 11,499.7 | 8,276.3 | 1.39× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,868.9 | 4,936.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,626.7 | 7,633.2 | 1.39× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 74,965.0 | 53,833.3 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 11,060.5 | 7,941.4 | 1.39× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,025.2 | 735.7 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,775.0 | 1,988.7 | 1.40× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,880.0 | 4,928.3 | 1.40× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,591.3 | 2,572.0 | 1.40× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 37,193.7 | 26,609.0 | 1.40× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,477.0 | 10,354.5 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 11,154.4 | 7,976.4 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,459.3 | 3,891.2 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,494.7 | 3,912.0 | 1.40× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,270.0 | 902.6 | 1.41× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,294.0 | 3,757.0 | 1.41× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 129,123.0 | 91,549.8 | 1.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,854.3 | 7,684.4 | 1.41× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 11,088.8 | 7,845.2 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,583.0 | 1,119.9 | 1.41× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,146.7 | 1,518.0 | 1.41× faster |
| Arguments: empty dtype | 512 × 3, int64 | 327.2 | 231.3 | 1.42× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,344.6 | 5,889.4 | 1.42× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 832.0 | 585.7 | 1.42× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,081.9 | 761.2 | 1.42× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,143.0 | 14,164.3 | 1.42× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 541.4 | 380.7 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,876.9 | 2,022.2 | 1.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,666.9 | 7,485.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,779.7 | 7,559.6 | 1.43× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,027.1 | 719.4 | 1.43× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,647.7 | 10,253.3 | 1.43× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,027.3 | 13,998.3 | 1.43× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 333.8 | 233.0 | 1.43× faster |
| sqrt out **Below 2.0×** | 512 elements | 780.6 | 544.6 | 1.43× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,304.9 | 3,697.7 | 1.43× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 553.7 | 385.9 | 1.44× faster |
| float64 | scalar 3 | 132.2 | 92.1 | 1.44× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,241.2 | 2,952.4 | 1.44× faster |
| float64 | scalar 1,024 | 133.0 | 92.5 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,186.8 | 6,387.5 | 1.44× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,683.7 | 13,682.1 | 1.44× faster |
| Arguments: unique equal nan | 512 elements | 11,326.2 | 7,865.9 | 1.44× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,250.1 | 4,339.2 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,475.6 | 1,024.1 | 1.44× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,768.5 | 6,083.0 | 1.44× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,471.2 | 1,019.3 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 8,881.2 | 6,149.5 | 1.44× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,639.1 | 10,822.5 | 1.45× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 582.3 | 402.8 | 1.45× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 670.3 | 463.6 | 1.45× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 845.5 | 583.9 | 1.45× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,735.0 | 13,598.3 | 1.45× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 872.1 | 600.8 | 1.45× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,890.1 | 6,111.9 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 858,386.4 | 589,377.4 | 1.46× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,257.5 | 6,355.0 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 539.9 | 369.5 | 1.46× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,039.0 | 711.1 | 1.46× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,012.9 | 692.8 | 1.46× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 675.0 | 461.7 | 1.46× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,763.1 | 10,777.2 | 1.46× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 528.9 | 361.3 | 1.46× faster |
| Array method: prod | 1,024 elements | 1,785.4 | 1,219.7 | 1.46× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 652.1 | 445.0 | 1.47× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 858.6 | 585.9 | 1.47× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 854.2 | 582.2 | 1.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,573.3 | 5,836.5 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 15,014.7 | 10,212.8 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,054.8 | 6,154.4 | 1.47× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,266.0 | 13,763.6 | 1.47× faster |
| divide | 1,024 elements | 978.1 | 663.3 | 1.47× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,184.7 | 13,679.7 | 1.48× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,587.3 | 3,107.9 | 1.48× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,817.3 | 5,972.4 | 1.48× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 659.1 | 446.2 | 1.48× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,268.8 | 2,212.9 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,689.0 | 1,819.8 | 1.48× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 829.1 | 560.8 | 1.48× faster |
| Contour: bound column add | 1,000 × 2, float64 | 768.0 | 519.4 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,436.0 | 6,380.3 | 1.48× faster |
| Arguments: bincount minlength | 8 elements | 433.1 | 292.8 | 1.48× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,441.4 | 11,781.7 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,592.2 | 6,477.1 | 1.48× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 515.5 | 348.1 | 1.48× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 491.7 | 331.9 | 1.48× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 494.0 | 333.4 | 1.48× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,494.1 | 9,103.8 | 1.48× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 500.4 | 337.5 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 491.9 | 331.7 | 1.48× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,032.0 | 695.8 | 1.48× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 974.0 | 656.7 | 1.48× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,209.7 | 1,488.2 | 1.48× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,209.6 | 1,486.9 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,431.8 | 5,672.9 | 1.49× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,061.0 | 713.6 | 1.49× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 818.2 | 550.2 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,236.9 | 831.3 | 1.49× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 385.6 | 259.1 | 1.49× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,819.9 | 71,099.2 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,376.6 | 924.9 | 1.49× faster |
| true divide | 1,024 elements | 985.0 | 661.1 | 1.49× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 664.5 | 445.3 | 1.49× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,569.4 | 11,750.8 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,437.8 | 961.5 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,361.6 | 910.5 | 1.50× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,024.0 | 684.3 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,360.5 | 909.0 | 1.50× faster |
| arange: bool | 1 elements | 323.4 | 216.1 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,224.8 | 2,820.4 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,243.5 | 6,164.6 | 1.50× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 520.6 | 346.9 | 1.50× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 512.5 | 341.2 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,335.9 | 889.4 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,923.3 | 4,607.0 | 1.50× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,438.1 | 2,285.7 | 1.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,681.4 | 4,440.3 | 1.50× faster |
| zeros | 1,024 elements | 317.8 | 211.0 | 1.51× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 669.7 | 444.1 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 813.1 | 539.0 | 1.51× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 837.1 | 554.8 | 1.51× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,620.7 | 9,025.8 | 1.51× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,242.4 | 104,118.9 | 1.51× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 524.5 | 347.1 | 1.51× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,360.0 | 71,048.4 | 1.51× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,232.1 | 104,049.0 | 1.51× faster |
| fmin | 1,024 elements | 811.9 | 537.2 | 1.51× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,647.0 | 3,072.1 | 1.51× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,846.8 | 1,219.8 | 1.51× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,638.8 | 3,063.6 | 1.51× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 818.9 | 540.7 | 1.51× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,057.1 | 7,947.2 | 1.52× faster |
| signbit | 1,024 elements | 571.1 | 376.4 | 1.52× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,517.5 | 999.4 | 1.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,664.2 | 3,067.8 | 1.52× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,896.4 | 4,534.5 | 1.52× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 863.4 | 566.9 | 1.52× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 861.6 | 565.7 | 1.52× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,081.5 | 709.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,512.8 | 6,236.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,816.7 | 1,190.5 | 1.53× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,092.3 | 5,950.4 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,640.6 | 4,344.8 | 1.53× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,223.8 | 7,994.4 | 1.53× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,091.6 | 7,906.9 | 1.53× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 760.3 | 496.6 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 709.8 | 463.3 | 1.53× faster |
| in-place floor divide | 1,024 elements | 1,924.9 | 1,256.5 | 1.53× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 160,106.6 | 104,402.8 | 1.53× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,330,572.0 | 6,735,387.4 | 1.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,406.0 | 2,871.5 | 1.53× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 710.4 | 462.7 | 1.54× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 754.7 | 491.6 | 1.54× faster |
| empty | 1,024 elements | 225.5 | 146.8 | 1.54× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,013.4 | 659.1 | 1.54× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 818.6 | 532.2 | 1.54× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,406.6 | 914.3 | 1.54× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,428.6 | 13,273.2 | 1.54× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,705.7 | 3,055.8 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 714.1 | 463.6 | 1.54× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,981.2 | 2,583.1 | 1.54× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,013.8 | 657.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,837.6 | 1,191.8 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 713.8 | 462.5 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,087.8 | 703.9 | 1.55× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,285.4 | 9,241.0 | 1.55× faster |
| zeros | 3 elements | 169.9 | 109.9 | 1.55× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 826.4 | 533.7 | 1.55× faster |
| empty | 3 elements | 170.0 | 109.7 | 1.55× faster |
| arange: bool | 2 elements | 333.9 | 215.5 | 1.55× faster |
| less | 1,024 elements | 557.2 | 359.5 | 1.55× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 816.5 | 526.5 | 1.55× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,428.3 | 6,720.4 | 1.55× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,055.5 | 680.1 | 1.55× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 716.6 | 461.5 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 726.3 | 467.1 | 1.55× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,017.4 | 2,582.3 | 1.56× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 639.0 | 410.6 | 1.56× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,492.6 | 958.2 | 1.56× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,816.7 | 3,091.7 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 871.5 | 559.2 | 1.56× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,836.3 | 3,097.2 | 1.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,402.3 | 2,817.5 | 1.56× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 723.4 | 462.9 | 1.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,900.4 | 3,774.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 14,071.9 | 8,995.4 | 1.56× faster |
| less equal | 1,024 elements | 562.7 | 359.5 | 1.57× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,814.0 | 3,713.6 | 1.57× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,808.1 | 13,287.9 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,344.9 | 857.5 | 1.57× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,479.9 | 7,947.8 | 1.57× faster |
| iterable | 1,024 elements | 132.1 | 84.1 | 1.57× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,998.5 | 3,180.2 | 1.57× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 882.7 | 561.6 | 1.57× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,869.0 | 3,096.9 | 1.57× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 394,873.4 | 251,045.0 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,445.8 | 919.0 | 1.57× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,573.5 | 4,175.2 | 1.57× faster |
| not equal | 1,024 elements | 566.9 | 359.8 | 1.58× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 83,088.5 | 52,718.2 | 1.58× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,925.4 | 3,759.3 | 1.58× faster |
| iterable | 3 elements | 132.5 | 84.1 | 1.58× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,020.1 | 3,817.8 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 14,001.0 | 8,878.7 | 1.58× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 892.1 | 565.5 | 1.58× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,659.3 | 2,319.4 | 1.58× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,913.3 | 3,746.2 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.8 | 880.9 | 1.58× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,180,185.6 | 3,280,762.6 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 769.6 | 486.9 | 1.58× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,932.5 | 3,749.4 | 1.58× faster |
| integer power | 3 elements, int64 | 381.2 | 240.8 | 1.58× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,470.9 | 7,245.0 | 1.58× faster |
| nvarray | 1,024 elements | 295.0 | 186.3 | 1.58× faster |
| determinant | 32 × 32 | 9,787.6 | 6,179.7 | 1.58× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,545.2 | 9,183.3 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,163.8 | 1,997.0 | 1.58× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,163.7 | 24,067.6 | 1.59× faster |
| linalg.det | 32 × 32 | 9,846.0 | 6,192.0 | 1.59× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,337.5 | 841.0 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,097.2 | 1,946.3 | 1.59× faster |
| greater equal | 1,024 elements | 570.5 | 358.4 | 1.59× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,859.0 | 3,678.7 | 1.59× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 758.7 | 476.1 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,247.5 | 2,036.8 | 1.59× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 738.3 | 463.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,168.9 | 8,878.9 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 759.2 | 475.4 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 739.7 | 462.9 | 1.60× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 390,353.3 | 244,052.9 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 746.9 | 466.7 | 1.60× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.9 | 462.8 | 1.60× faster |
| fmin.different | 1,024 elements | 805.2 | 502.4 | 1.60× faster |
| Arguments: bincount weights | 8 elements | 495.7 | 309.0 | 1.60× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,350.3 | 7,073.0 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 742.9 | 462.6 | 1.61× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 969.8 | 602.0 | 1.61× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,045.5 | 649.0 | 1.61× faster |
| minimum | 1,024 elements | 695.9 | 431.8 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,939,049.8 | 6,787,125.0 | 1.61× faster |
| nvarray | 3 elements | 169.6 | 105.2 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 993.6 | 616.2 | 1.61× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,363.8 | 3,326.1 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 14,055.0 | 8,713.9 | 1.61× faster |
| integer pow | 3 elements, int64 | 383.0 | 237.4 | 1.61× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,979.1 | 3,085.6 | 1.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 839.3 | 520.0 | 1.61× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,382.9 | 2,095.6 | 1.61× faster |
| Arguments: argsort axis | 512 × 3, float64 | 26,488.7 | 16,408.9 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,512.0 | 8,989.7 | 1.61× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,365.9 | 845.8 | 1.61× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,367.3 | 23,720.8 | 1.62× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,308.2 | 3,897.3 | 1.62× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,114.6 | 3,769.2 | 1.62× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,513.3 | 4,010.1 | 1.62× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,506.7 | 4,005.7 | 1.62× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,263.4 | 3,234.5 | 1.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,342.9 | 3,897.7 | 1.63× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 637.2 | 391.1 | 1.63× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,984.6 | 5,513.6 | 1.63× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,315.1 | 45,599.5 | 1.63× faster |
| Contour: isfinite all | 16,384 elements | 4,738.2 | 2,906.4 | 1.63× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 763.1 | 468.0 | 1.63× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,617.3 | 4,056.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 845.5 | 517.9 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 855.4 | 523.8 | 1.63× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 671.6 | 410.7 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 688.6 | 420.8 | 1.64× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 360,909.9 | 220,455.2 | 1.64× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,369.2 | 3,279.4 | 1.64× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,225.8 | 104,560.1 | 1.64× faster |
| equal | 1,024 elements | 587.7 | 358.8 | 1.64× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 361,093.9 | 220,409.1 | 1.64× faster |
| fmax | 1,024 elements | 793.7 | 484.4 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,164.9 | 8,643.1 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,544.0 | 941.9 | 1.64× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,301.0 | 6,277.0 | 1.64× faster |
| greater | 1,024 elements | 588.6 | 358.3 | 1.64× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,483.3 | 4,548.6 | 1.65× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,335.3 | 6,887.4 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,530.9 | 8,828.4 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,104.0 | 8,567.9 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,481.1 | 899.3 | 1.65× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,764.2 | 4,104.7 | 1.65× faster |
| maximum | 1,024 elements | 707.5 | 429.2 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 148,574.7 | 90,088.7 | 1.65× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,979.6 | 5,444.3 | 1.65× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 752.5 | 456.0 | 1.65× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,213.3 | 236,432.9 | 1.65× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,312.0 | 6,853.0 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 737.2 | 446.1 | 1.65× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,052.3 | 5,476.9 | 1.65× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 736.6 | 445.6 | 1.65× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,743.0 | 3,472.6 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 558.7 | 337.8 | 1.65× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 6,459.3 | 3,901.5 | 1.66× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 736.8 | 444.9 | 1.66× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 742.6 | 448.4 | 1.66× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.7 | 445.0 | 1.66× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,601.9 | 3,377.7 | 1.66× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,153.3 | 6,120.7 | 1.66× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 736.8 | 444.0 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 739.7 | 445.2 | 1.66× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 749.2 | 450.7 | 1.66× faster |
| Array method: astype | 3 elements | 318.1 | 191.3 | 1.66× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,138.5 | 24,106.3 | 1.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,465,150.8 | 3,281,246.4 | 1.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 382,718.1 | 229,764.3 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 539.1 | 323.6 | 1.67× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,018.5 | 3,612.5 | 1.67× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,400.2 | 2,040.9 | 1.67× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 742.0 | 445.2 | 1.67× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,064.4 | 3,636.9 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 862.5 | 517.2 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,480.3 | 89,625.7 | 1.67× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 742.6 | 445.1 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,261.9 | 756.0 | 1.67× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 940.9 | 563.7 | 1.67× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,054.7 | 5,420.9 | 1.67× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 908.9 | 544.1 | 1.67× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,115.5 | 3,660.1 | 1.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,174.4 | 702.6 | 1.67× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,564.5 | 3,326.0 | 1.67× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 920.1 | 549.9 | 1.67× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 862.9 | 515.2 | 1.67× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,193.0 | 3,695.3 | 1.68× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,145.4 | 5,456.6 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,516.3 | 3,887.7 | 1.68× faster |
| pow | 3 elements | 412.7 | 246.1 | 1.68× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,198.6 | 714.8 | 1.68× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 809.0 | 482.3 | 1.68× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,201.9 | 3,696.7 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,103.7 | 89,439.3 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 151,298.7 | 90,133.6 | 1.68× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,211.1 | 3,699.7 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,846.1 | 4,077.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,420.0 | 89,583.3 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,085.3 | 88,765.0 | 1.68× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 540.2 | 321.6 | 1.68× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,634.2 | 52,757.8 | 1.68× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,221.4 | 3,702.9 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,558.7 | 88,931.7 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 556.6 | 330.8 | 1.68× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 691.1 | 410.7 | 1.68× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,074.2 | 3,608.0 | 1.68× faster |
| power | 3 elements | 414.5 | 246.2 | 1.68× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,961.9 | 5,320.3 | 1.68× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,218.4 | 722.6 | 1.69× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 548.7 | 325.4 | 1.69× faster |
| integer less equal | 1,024 elements, int64 | 711.7 | 422.0 | 1.69× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 339.6 | 201.3 | 1.69× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 807.7 | 478.4 | 1.69× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,154.4 | 23,780.0 | 1.69× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,107.6 | 5,392.5 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,774.7 | 89,261.4 | 1.69× faster |
| integer greater equal | 1,024 elements, int64 | 710.7 | 420.5 | 1.69× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,164.4 | 3,646.7 | 1.69× faster |
| arcsinh | 3 elements | 426.8 | 252.2 | 1.69× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,078.3 | 5,954.6 | 1.69× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 778.0 | 459.3 | 1.69× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 657.4 | 388.1 | 1.69× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 6,212.0 | 3,665.1 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 385.8 | 227.5 | 1.70× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,320.5 | 5,485.8 | 1.70× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 852.5 | 501.6 | 1.70× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,785.6 | 5,167.2 | 1.70× faster |
| sinh | 3 elements | 421.1 | 247.7 | 1.70× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 791.8 | 465.6 | 1.70× faster |
| sin out **Below 2.0×** | 8 elements | 429.4 | 252.4 | 1.70× faster |
| integer operator.power | 3 elements, int64 | 389.5 | 228.9 | 1.70× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 783.3 | 460.1 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,113.6 | 29,428.4 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 172,217.1 | 101,090.6 | 1.70× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 782.6 | 459.4 | 1.70× faster |
| squared length | 128 values, stepped bool | 295.5 | 173.4 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,558.1 | 914.2 | 1.70× faster |
| integer less | 1,024 elements, int64 | 728.2 | 426.6 | 1.71× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 784.3 | 459.2 | 1.71× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,319.3 | 772.3 | 1.71× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 858.8 | 502.7 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 852.7 | 498.9 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,432,306.8 | 3,177,145.4 | 1.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 382,168.6 | 223,392.1 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,445.6 | 29,486.1 | 1.71× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 663.8 | 388.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,261.6 | 29,370.3 | 1.71× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,782.4 | 3,378.6 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,754.0 | 1,609.1 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,729.7 | 29,638.7 | 1.71× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,992.8 | 5,252.6 | 1.71× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 492.1 | 287.2 | 1.71× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,193.3 | 5,948.0 | 1.71× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,702.3 | 3,326.6 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,156.1 | 1,840.3 | 1.71× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,021,624.4 | 6,426,339.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,085.7 | 29,198.4 | 1.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 849.2 | 494.5 | 1.72× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 844.6 | 491.3 | 1.72× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,003.9 | 58,165.6 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 706.3 | 410.6 | 1.72× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 870.1 | 505.5 | 1.72× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 706.9 | 410.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,383.6 | 29,250.7 | 1.72× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 981.2 | 569.5 | 1.72× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 720.1 | 417.9 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 707.1 | 410.2 | 1.72× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,716.7 | 3,315.7 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,617.7 | 29,348.3 | 1.72× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 150,333.3 | 87,151.6 | 1.72× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 793.2 | 459.8 | 1.72× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 362,464.3 | 209,965.8 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 861.0 | 498.7 | 1.73× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,124.8 | 4,703.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,462.3 | 29,211.3 | 1.73× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,371.0 | 2,529.2 | 1.73× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 543.8 | 314.4 | 1.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 494.5 | 285.8 | 1.73× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 146,181.3 | 84,480.0 | 1.73× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 711.9 | 411.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 714.7 | 412.3 | 1.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,196.0 | 3,573.1 | 1.73× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 844.4 | 486.9 | 1.73× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 48,982.8 | 28,246.4 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,147.8 | 1,815.1 | 1.73× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,778.2 | 3,908.4 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 716.9 | 412.7 | 1.74× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,403.2 | 2,533.6 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 357,497.9 | 205,685.2 | 1.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,810.7 | 51,086.2 | 1.74× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 562.7 | 323.6 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,907.4 | 83,871.7 | 1.74× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 807.2 | 463.5 | 1.74× faster |
| Arguments: astype dtype | 8 × 3, float64 | 344.2 | 197.6 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,940.3 | 83,728.4 | 1.74× faster |
| arcsin | 3 elements | 400.7 | 229.9 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,480.7 | 83,967.3 | 1.74× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 683.3 | 391.5 | 1.75× faster |
| isfinite | 3 elements | 399.8 | 228.9 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,844.0 | 83,481.0 | 1.75× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 363,298.6 | 207,857.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,489.0 | 83,761.4 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 723.7 | 413.7 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,069.0 | 83,453.0 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,072.0 | 83,451.3 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,132.3 | 28,620.0 | 1.75× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,934.9 | 1,104.5 | 1.75× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,916.0 | 1,663.6 | 1.75× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 719.1 | 410.0 | 1.75× faster |
| arange: integer step | 10,000 elements | 3,454.7 | 1,969.5 | 1.75× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 827.6 | 471.8 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,156.3 | 658.9 | 1.75× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 342,339.4 | 195,031.4 | 1.76× faster |
| Arguments: sort axis | 512 × 3, float64 | 29,721.2 | 16,929.6 | 1.76× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 558,927.6 | 318,274.0 | 1.76× faster |
| integer equal | 1,024 elements, int64 | 631.3 | 359.4 | 1.76× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 153,782.9 | 87,487.7 | 1.76× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 154,465.4 | 87,837.0 | 1.76× faster |
| in-place true divide | 1,024 elements | 1,654.0 | 940.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,156.7 | 28,516.3 | 1.76× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 834.9 | 474.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,249.7 | 28,542.3 | 1.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,187.2 | 4,649.9 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,351.6 | 28,595.9 | 1.76× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 575.8 | 326.8 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,748.3 | 28,795.3 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,766.9 | 28,783.0 | 1.76× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,434.2 | 3,647.7 | 1.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,324.5 | 750.6 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,273.6 | 28,490.3 | 1.76× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 747.2 | 423.3 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,459.1 | 28,576.0 | 1.77× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,401.1 | 9,851.9 | 1.77× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,072.2 | 5,135.4 | 1.77× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,109.0 | 7,415.9 | 1.77× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 397.6 | 224.9 | 1.77× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 147,313.7 | 83,287.0 | 1.77× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 611.8 | 345.8 | 1.77× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 558,744.0 | 315,653.4 | 1.77× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,925.2 | 7,300.9 | 1.77× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,297.7 | 5,248.9 | 1.77× faster |
| isclose | 128 × 128, strided int64, broadcast column | 76,887.1 | 43,389.4 | 1.77× faster |
| expm1 | 3 elements | 399.5 | 225.3 | 1.77× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,308.5 | 737.6 | 1.77× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,852.0 | 3,861.4 | 1.77× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 809.1 | 455.9 | 1.77× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,392.9 | 5,290.2 | 1.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,229.9 | 692.4 | 1.78× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 322,997.3 | 181,841.1 | 1.78× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 929.0 | 522.8 | 1.78× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,852.1 | 84,329.3 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 473.3 | 266.3 | 1.78× faster |
| nonzero | 1,024 elements | 3,028.9 | 1,701.1 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,184.2 | 665.1 | 1.78× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 733.2 | 411.8 | 1.78× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 755.2 | 423.9 | 1.78× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,940.4 | 1,089.3 | 1.78× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 751.0 | 421.5 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 997.8 | 559.7 | 1.78× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 906.1 | 507.7 | 1.78× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,238.1 | 5,173.7 | 1.79× faster |
| integer operator.greater equal | 1,024 elements, int64 | 737.8 | 413.1 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,188.6 | 665.5 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 448.0 | 250.8 | 1.79× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 338,759.4 | 189,457.8 | 1.79× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,170.7 | 7,365.3 | 1.79× faster |
| arange: integer step | 576 elements | 743.6 | 415.7 | 1.79× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 734.8 | 410.7 | 1.79× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,604.6 | 5,362.2 | 1.79× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 734.9 | 410.2 | 1.79× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,935.0 | 7,218.6 | 1.79× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 155,955.5 | 86,977.4 | 1.79× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 734.7 | 409.7 | 1.79× faster |
| where(condition): 2d | 512 × 2 | 5,559.2 | 3,100.0 | 1.79× faster |
| log1p | 3 elements | 407.1 | 226.9 | 1.79× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 155,039.1 | 86,412.6 | 1.79× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,319.3 | 11,324.3 | 1.79× faster |
| log10 | 3 elements | 407.6 | 227.0 | 1.80× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 504.0 | 280.6 | 1.80× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,161.7 | 646.6 | 1.80× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 580.5 | 323.0 | 1.80× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,797.2 | 9,899.1 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 520.2 | 289.2 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,188.0 | 660.3 | 1.80× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 592.4 | 329.2 | 1.80× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,939.7 | 1,077.7 | 1.80× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,694.5 | 2,604.5 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,178.2 | 653.5 | 1.80× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 596.9 | 331.0 | 1.80× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 739.7 | 409.7 | 1.81× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 945.9 | 523.9 | 1.81× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,439.3 | 797.0 | 1.81× faster |
| arctan2 | 3 elements | 416.4 | 230.6 | 1.81× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 458.9 | 254.1 | 1.81× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 737.8 | 408.3 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,419.1 | 3,550.1 | 1.81× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 582.5 | 321.8 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,163.0 | 11,138.2 | 1.81× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 577.4 | 318.6 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 267.7 | 147.7 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,084.4 | 11,071.6 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,177.6 | 11,121.7 | 1.81× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 747.2 | 411.7 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,064.7 | 6,642.3 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,110.4 | 151,463.0 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,194.9 | 11,115.4 | 1.82× faster |
| tan | 3 elements | 342.8 | 188.7 | 1.82× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 589.0 | 324.1 | 1.82× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,454.0 | 5,200.8 | 1.82× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,365.2 | 3,500.2 | 1.82× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 951.3 | 522.5 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,010.2 | 151,047.9 | 1.82× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,588.3 | 5,264.9 | 1.82× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,342.0 | 11,167.0 | 1.82× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,336.3 | 5,124.8 | 1.82× faster |
| integer not equal | 1,024 elements, int64 | 659.6 | 361.8 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,594.0 | 11,288.6 | 1.82× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 595.1 | 326.0 | 1.83× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,042.7 | 1,665.6 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,303.2 | 11,113.7 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,297.0 | 11,106.0 | 1.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,890.0 | 14,713.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,136.1 | 621.0 | 1.83× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,596.0 | 5,243.5 | 1.83× faster |
| exp | 3 elements | 396.1 | 216.3 | 1.83× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 91,033.1 | 49,682.0 | 1.83× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,883.6 | 3,755.5 | 1.83× faster |
| arctan | 3 elements | 399.7 | 218.0 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,524.3 | 11,195.9 | 1.83× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,368.0 | 5,110.0 | 1.83× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,146.2 | 5,531.0 | 1.83× faster |
| log | 3 elements | 397.8 | 216.8 | 1.83× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,598.5 | 1,415.6 | 1.84× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 159,873.1 | 87,090.3 | 1.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.5 | 272.5 | 1.84× faster |
| Column-major output: add | 16 × 8, int64, transposed | 672.7 | 366.2 | 1.84× faster |
| sin | 3 elements | 341.9 | 186.1 | 1.84× faster |
| cos | 3 elements | 345.3 | 187.8 | 1.84× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 590.9 | 321.4 | 1.84× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,438.6 | 5,130.9 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,885.6 | 10,808.7 | 1.84× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,869.6 | 3,732.9 | 1.84× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 938.7 | 509.7 | 1.84× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 741.5 | 402.5 | 1.84× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 805.4 | 436.9 | 1.84× faster |
| log2 | 3 elements | 403.5 | 218.9 | 1.84× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 573,422.0 | 310,795.8 | 1.85× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 557.8 | 302.3 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,013.7 | 10,843.3 | 1.85× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,857.6 | 2,089.7 | 1.85× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,207.0 | 5,523.3 | 1.85× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 583,082.2 | 315,386.2 | 1.85× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 186,265.1 | 100,734.5 | 1.85× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 751.9 | 406.4 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,391.8 | 3,453.1 | 1.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,374.1 | 2,902.6 | 1.85× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,849.4 | 2,618.7 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,899.0 | 10,743.1 | 1.85× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 536.0 | 289.4 | 1.85× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,937.6 | 2,125.0 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,007.0 | 10,791.9 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,160.1 | 1,162.4 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,139.0 | 10,836.0 | 1.86× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 600.5 | 323.1 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 555.5 | 298.4 | 1.86× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,719.0 | 2,533.1 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,560.7 | 5,128.0 | 1.86× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,984.0 | 2,136.2 | 1.87× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,728.6 | 5,216.3 | 1.87× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 731.8 | 392.1 | 1.87× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 731.8 | 392.0 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,077.7 | 10,754.8 | 1.87× faster |
| Array protocol: iter | 1,024 int64 elements | 27,051.8 | 14,485.8 | 1.87× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 732.7 | 392.2 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,450.8 | 2,917.5 | 1.87× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,023.3 | 2,153.1 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 526.5 | 281.7 | 1.87× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,928.2 | 2,100.8 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,408.6 | 10,904.7 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,479.4 | 10,941.9 | 1.87× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 275,624.3 | 147,233.8 | 1.87× faster |
| size | 1,024 elements | 238.5 | 127.4 | 1.87× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 732.9 | 391.4 | 1.87× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,702.9 | 6,782.0 | 1.87× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 275,717.1 | 147,161.4 | 1.87× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 736.6 | 392.4 | 1.88× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,542.2 | 5,081.1 | 1.88× faster |
| integer operator.equal | 1,024 elements, int64 | 659.8 | 351.3 | 1.88× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,402.8 | 5,537.4 | 1.88× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 728.6 | 387.7 | 1.88× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 170,883.5 | 90,690.4 | 1.88× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 729.7 | 386.9 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 492.5 | 261.0 | 1.89× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 731.4 | 387.5 | 1.89× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 170,293.7 | 90,205.3 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 342,654.3 | 181,500.7 | 1.89× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 456.8 | 241.9 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,431.2 | 3,406.2 | 1.89× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 170,398.5 | 90,226.6 | 1.89× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 342,346.4 | 181,163.6 | 1.89× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,718.1 | 7,257.4 | 1.89× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 737.2 | 389.9 | 1.89× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 735.8 | 389.0 | 1.89× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,329.1 | 5,460.8 | 1.89× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,737.9 | 6,722.9 | 1.89× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,332.4 | 5,452.5 | 1.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,381.3 | 2,839.1 | 1.90× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 314,501.0 | 165,926.0 | 1.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 314,488.6 | 165,768.4 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 661.2 | 348.5 | 1.90× faster |
| around.decimals | 1,024 elements | 3,728.9 | 1,963.2 | 1.90× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,516.1 | 5,535.6 | 1.90× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,914.9 | 7,314.4 | 1.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,465.8 | 9,704.6 | 1.90× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 170,130.7 | 89,402.8 | 1.90× faster |
| Column-major output: square | 16 × 8, float64, transposed | 610.8 | 320.9 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 470.5 | 247.2 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 601.1 | 315.7 | 1.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,535.2 | 2,905.8 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,535.4 | 7,103.5 | 1.91× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 586.7 | 307.9 | 1.91× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,900.7 | 7,294.2 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,161.8 | 609.4 | 1.91× faster |
| arange: float stop | 576 elements | 972.0 | 509.5 | 1.91× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,427.8 | 5,460.8 | 1.91× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 317,954.8 | 166,454.8 | 1.91× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 266,082.3 | 139,283.4 | 1.91× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,381.1 | 1,246.1 | 1.91× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 314,970.5 | 164,771.0 | 1.91× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,888.1 | 3,603.1 | 1.91× faster |
| Column-major output: add | 16 × 8, float64, transposed | 584.3 | 305.6 | 1.91× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,254.9 | 135,989.6 | 1.91× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,293.4 | 4,333.4 | 1.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 386,144.9 | 201,745.3 | 1.91× faster |
| Column-major output: add | 99 × 331, int64, transposed | 14,013.3 | 7,317.6 | 1.92× faster |
| frombuffer.writable | 3 elements | 266.4 | 139.1 | 1.92× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 601.3 | 313.8 | 1.92× faster |
| Column-major output: less | 16 × 8, float64, transposed | 554.1 | 289.1 | 1.92× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,241.8 | 647.4 | 1.92× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,160.7 | 5,816.7 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,479.7 | 2,855.3 | 1.92× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,461.8 | 5,445.9 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,596.7 | 3,954.1 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,557.8 | 3,932.9 | 1.92× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,546.8 | 7,048.9 | 1.92× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 171,275.0 | 89,119.5 | 1.92× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,545.7 | 135,560.9 | 1.92× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 126,602.3 | 65,869.0 | 1.92× faster |
| Contour: isfinite all | 10,000 elements | 3,362.3 | 1,748.8 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,450.8 | 3,873.4 | 1.92× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,137.0 | 5,788.6 | 1.92× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 704,119.0 | 365,900.7 | 1.92× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 557.7 | 289.6 | 1.93× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,970.3 | 66,444.4 | 1.93× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,272.5 | 3,774.4 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,638.9 | 3,962.4 | 1.93× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,940.2 | 7,230.1 | 1.93× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,337.1 | 3,802.2 | 1.93× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,445.5 | 2,821.8 | 1.93× faster |
| Array method: copy | 3 elements | 243.0 | 125.8 | 1.93× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,627.5 | 7,055.3 | 1.93× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 536.3 | 277.4 | 1.93× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,477.3 | 2,833.2 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,522.2 | 3,889.0 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,505.5 | 3,880.3 | 1.93× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 669.5 | 346.1 | 1.93× faster |
| integer multiply | 1,024 elements, int64 | 820.4 | 424.0 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,781.2 | 2,986.6 | 1.94× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,844.8 | 3,535.4 | 1.94× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 687.7 | 355.2 | 1.94× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 545.1 | 281.4 | 1.94× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 431.1 | 222.6 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 638.9 | 329.8 | 1.94× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 170,924.6 | 88,229.9 | 1.94× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,804.1 | 6,091.9 | 1.94× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,543.1 | 2,859.2 | 1.94× faster |
| Column-major output: add | 15 × 9, int64, transposed | 670.1 | 345.6 | 1.94× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 543.4 | 280.2 | 1.94× faster |
| concatenate | 1,024 elements | 1,140.4 | 588.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,451.8 | 748.5 | 1.94× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,171.6 | 191,278.4 | 1.94× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,055.7 | 7,242.1 | 1.94× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 476.6 | 245.4 | 1.94× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,252.4 | 3,219.0 | 1.94× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,616.2 | 7,008.9 | 1.94× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 573.6 | 295.2 | 1.94× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,089,033.2 | 1,074,827.0 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 782.9 | 402.8 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,690.7 | 3,956.3 | 1.94× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,992.7 | 7,198.2 | 1.94× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 300,988.5 | 154,804.5 | 1.94× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 776.2 | 398.7 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,598.7 | 6,980.5 | 1.95× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,617.0 | 6,988.7 | 1.95× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 582.7 | 299.0 | 1.95× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,253.5 | 1,156.2 | 1.95× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,766.9 | 7,062.7 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,233.0 | 65,759.0 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,600.2 | 3,893.1 | 1.95× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 604.3 | 309.5 | 1.95× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 632.0 | 323.5 | 1.95× faster |
| arccos | 3 elements | 352.8 | 180.5 | 1.95× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 598.8 | 306.3 | 1.96× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,178.0 | 12,873.5 | 1.96× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 304,740.6 | 155,808.6 | 1.96× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 605.7 | 309.7 | 1.96× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,947.1 | 12,753.3 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,778.5 | 3,975.2 | 1.96× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,595.6 | 3,880.1 | 1.96× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,762.8 | 3,964.2 | 1.96× faster |
| Column-major output: add | 128 × 256, int64, transposed | 14,286.8 | 7,293.5 | 1.96× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 579.1 | 295.5 | 1.96× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,926.4 | 982.5 | 1.96× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,350.6 | 64,936.6 | 1.96× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,009.5 | 12,749.3 | 1.96× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,389.0 | 708.0 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,620.9 | 6,942.4 | 1.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,776.9 | 2,943.8 | 1.96× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,092.7 | 2,084.8 | 1.96× faster |
| Column-major output: less | 15 × 9, float64, transposed | 606.3 | 308.8 | 1.96× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,738.1 | 3,940.5 | 1.96× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 579.8 | 295.1 | 1.96× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,541.3 | 3,836.3 | 1.97× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,247.7 | 12,843.2 | 1.97× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,311.7 | 3,206.6 | 1.97× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,158.5 | 1,604.5 | 1.97× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 593.4 | 301.1 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,462.7 | 2,770.8 | 1.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,236.1 | 10,262.4 | 1.97× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,140.7 | 1,592.0 | 1.97× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,146,159.6 | 1,087,607.6 | 1.97× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 308,009.8 | 156,012.8 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,678.7 | 3,889.4 | 1.97× faster |
| integer operator.not equal | 1,024 elements, int64 | 695.8 | 352.4 | 1.97× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 638.1 | 323.1 | 1.97× faster |
| size | 3 elements | 235.6 | 119.3 | 1.98× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 638.7 | 323.3 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,290.4 | 653.0 | 1.98× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.8 | 245.8 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,482.9 | 2,772.8 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,024.3 | 4,057.9 | 1.98× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,750.6 | 155,047.6 | 1.98× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,101.8 | 3,588.9 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,026.9 | 4,056.4 | 1.98× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 625.9 | 316.2 | 1.98× faster |
| integer operator.multiply | 1,024 elements, int64 | 800.1 | 403.8 | 1.98× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 493.9 | 249.2 | 1.98× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,164.9 | 1,091.4 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 150,014.3 | 75,569.3 | 1.99× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 456.7 | 230.0 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,875.3 | 3,964.7 | 1.99× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 307,700.8 | 154,885.0 | 1.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,791.9 | 194,512.2 | 1.99× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 440.8 | 221.6 | 1.99× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 631.0 | 316.4 | 1.99× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,620.6 | 66,485.3 | 1.99× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 771.3 | 386.6 | 1.99× faster |
| Arguments: full array fill | 8 × 3, float64 | 664.4 | 333.1 | 1.99× faster |
| Column-major output: square | 15 × 9, float64, transposed | 592.7 | 296.9 | 2.00× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,823.6 | 10,419.5 | 2.00× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 350,811.2 | 175,434.3 | 2.00× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 388,765.3 | 194,296.8 | 2.00× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 350,764.5 | 175,254.9 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,526.9 | 2,259.9 | 2.00× faster |
| round.decimals | 1,024 elements | 3,781.1 | 1,887.3 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 785.1 | 391.8 | 2.00× faster |
| Output reuse: assign int to bool | 576 elements | 496.0 | 247.5 | 2.00× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,924.2 | 959.5 | 2.01× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,858.7 | 3,418.6 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,463.4 | 2,222.5 | 2.01× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,269.8 | 2,126.1 | 2.01× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 132,717.0 | 66,057.0 | 2.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,618.0 | 2,794.8 | 2.01× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 10,199.9 | 5,072.6 | 2.01× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,871.1 | 3,416.4 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 295,854.0 | 147,011.0 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,002.4 | 2,484.6 | 2.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,022.2 | 2,494.4 | 2.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 387,933.7 | 192,627.4 | 2.01× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,074.6 | 3,015.3 | 2.01× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,808.6 | 1,393.5 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,239.8 | 2,598.8 | 2.02× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,550.4 | 5,232.5 | 2.02× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,767.8 | 10,299.0 | 2.02× faster |
| frombuffer | 1,024 elements | 272.1 | 135.0 | 2.02× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,576.4 | 3,258.7 | 2.02× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 295,668.0 | 146,498.0 | 2.02× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 717,338.7 | 355,398.0 | 2.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,608.2 | 2,778.1 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,643.9 | 2,795.5 | 2.02× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,353.4 | 66,037.1 | 2.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,313.5 | 3,125.6 | 2.02× faster |
| integer mod | 3 elements, int64 | 385.9 | 190.9 | 2.02× faster |
| flatnonzero | 1,024 elements | 3,540.0 | 1,750.1 | 2.02× faster |
| interp.periodic | 1,024 elements | 39,474.0 | 19,514.3 | 2.02× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 557.6 | 275.7 | 2.02× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,764.9 | 1,861.0 | 2.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,628.2 | 6,241.8 | 2.02× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,885.6 | 3,402.7 | 2.02× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 13,967.9 | 6,901.6 | 2.02× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,922.0 | 3,419.0 | 2.02× faster |
| Column-major output: add | 15 × 9, float64, transposed | 648.5 | 320.2 | 2.03× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,674.0 | 2,800.8 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,760.6 | 2,348.1 | 2.03× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,247.3 | 4,067.7 | 2.03× faster |
| Output reuse: assign int to float | 576 elements | 611.5 | 301.4 | 2.03× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,247.0 | 2,092.7 | 2.03× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 596.2 | 293.7 | 2.03× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,932.8 | 952.1 | 2.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,738.3 | 1,839.4 | 2.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,303.4 | 1,624.5 | 2.03× faster |
| count nonzero | 3 elements | 296.7 | 145.9 | 2.03× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 485.0 | 238.3 | 2.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,841.6 | 2,869.4 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,137.8 | 558.7 | 2.04× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,519.5 | 746.0 | 2.04× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 540.6 | 265.4 | 2.04× faster |
| Output reuse: assign bool to int | 576 elements | 607.2 | 298.0 | 2.04× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 483.6 | 237.3 | 2.04× faster |
| Output reuse: assign bool to float | 576 elements | 617.1 | 302.8 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 778.0 | 381.6 | 2.04× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,677.7 | 2,783.8 | 2.04× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 516.2 | 253.1 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 387.7 | 189.9 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 149,092.3 | 73,035.3 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 339.9 | 166.5 | 2.04× faster |
| arange: fractional step | 576 elements | 976.2 | 478.0 | 2.04× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 523.9 | 256.5 | 2.04× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 490.0 | 239.7 | 2.04× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 593.8 | 290.4 | 2.04× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,966.2 | 960.8 | 2.05× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 627.8 | 306.7 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,676.2 | 2,771.0 | 2.05× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,275.8 | 10,873.7 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 981.8 | 479.2 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,695.0 | 2,779.5 | 2.05× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,304.4 | 10,881.8 | 2.05× faster |
| Array method: flatten | 3 elements | 256.7 | 125.2 | 2.05× faster |
| cumprod | 1,024 elements | 5,202.0 | 2,535.9 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,119.4 | 545.5 | 2.05× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 181,388.1 | 88,380.7 | 2.05× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 637.8 | 310.7 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,588.1 | 773.3 | 2.05× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 596.5 | 290.4 | 2.05× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 455.8 | 221.7 | 2.06× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 664.6 | 323.1 | 2.06× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,965.5 | 955.0 | 2.06× faster |
| Output reuse: divmod interleaved | 10,000 elements | 89,527.6 | 43,484.4 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,342.0 | 2,594.5 | 2.06× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 626.3 | 304.1 | 2.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,042.0 | 7,301.7 | 2.06× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 232,895,431.5 | 113,004,115.8 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,914.0 | 2,383.1 | 2.06× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 183,044.6 | 88,766.9 | 2.06× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,631.1 | 10,971.8 | 2.06× faster |
| Array method: flatten | 1,024 elements | 446.0 | 216.1 | 2.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,136.3 | 4,909.8 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,903.3 | 2,854.4 | 2.07× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 183,105.3 | 88,521.1 | 2.07× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 578.7 | 279.7 | 2.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 658.1 | 318.0 | 2.07× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 678.2 | 327.5 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,082.2 | 1,971.0 | 2.07× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,391.3 | 1,636.8 | 2.07× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 579.2 | 279.5 | 2.07× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,337.5 | 1,610.3 | 2.07× faster |
| Output reuse: assign int to int | 576 elements | 608.3 | 293.4 | 2.07× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,404.3 | 5,017.4 | 2.07× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,995.1 | 2,406.5 | 2.08× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,567.9 | 1,718.5 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,141.0 | 1,993.7 | 2.08× faster |
| bitwise not | 1,024 elements | 571.8 | 275.3 | 2.08× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 616.8 | 296.8 | 2.08× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 682.8 | 328.4 | 2.08× faster |
| where | 1,024 elements | 1,751.6 | 842.2 | 2.08× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,601.0 | 10,866.5 | 2.08× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,791.4 | 2,784.2 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,145.8 | 1,992.9 | 2.08× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.4 | 229.9 | 2.08× faster |
| Output reuse: assign float to int | 576 elements | 620.1 | 297.8 | 2.08× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,843.7 | 2,805.3 | 2.08× faster |
| remainder | 3 elements | 392.4 | 188.4 | 2.08× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 552.2 | 264.9 | 2.08× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,578.6 | 1,716.4 | 2.08× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 600.5 | 287.9 | 2.09× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,076.2 | 515.8 | 2.09× faster |
| Output reuse: assign float to float | 576 elements | 604.8 | 289.8 | 2.09× faster |
| floor divide | 3 elements | 392.4 | 187.8 | 2.09× faster |
| integer remainder | 3 elements, int64 | 397.7 | 190.2 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 451.6 | 215.8 | 2.09× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,314.5 | 1,105.7 | 2.09× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,416.4 | 2,109.5 | 2.09× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,469.1 | 2,134.0 | 2.09× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,679.4 | 5,095.2 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,947.3 | 2,357.2 | 2.10× faster |
| Contour: fill rows | 40 × 2, float64 | 716.3 | 341.3 | 2.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,078.4 | 1,940.4 | 2.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 390.6 | 185.8 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,133.9 | 539.3 | 2.10× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,098.2 | 1,948.3 | 2.10× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 690.2 | 327.9 | 2.10× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,343.8 | 3,963.4 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 804.0 | 381.6 | 2.11× faster |
| Output reuse: square | 8 × 3, float64 | 375.2 | 178.0 | 2.11× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,127.7 | 1,482.6 | 2.11× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,295.4 | 1,087.3 | 2.11× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,436.6 | 2,100.8 | 2.11× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,563.7 | 219,414.9 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,927.5 | 2,805.0 | 2.11× faster |
| bincount | 3 elements | 420.7 | 199.1 | 2.11× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,505.9 | 2,130.7 | 2.11× faster |
| Arguments: interp boundaries | 8 elements | 1,500.1 | 709.1 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,431.2 | 2,094.5 | 2.12× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,931.7 | 2,330.6 | 2.12× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,589.6 | 5,002.9 | 2.12× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 644.7 | 304.3 | 2.12× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,051.1 | 1,911.6 | 2.12× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,127.8 | 1,474.7 | 2.12× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,811.9 | 6,038.0 | 2.12× faster |
| arange: integer step float dtype | 10,000 elements | 5,574.9 | 2,627.3 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 587.7 | 276.8 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 403.7 | 189.9 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,591.7 | 748.3 | 2.13× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,669.4 | 3,604.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 432.5 | 203.1 | 2.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,373.2 | 2,521.4 | 2.13× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 598.2 | 280.6 | 2.13× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 623.1 | 292.2 | 2.13× faster |
| unravel index | 3 elements | 866.1 | 406.2 | 2.13× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 138,411.3 | 64,850.9 | 2.13× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 995.9 | 466.5 | 2.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,355.9 | 1,571.8 | 2.14× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 744.7 | 348.7 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 589.5 | 276.0 | 2.14× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,387.6 | 2,521.5 | 2.14× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,292.5 | 1,072.5 | 2.14× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,412.6 | 1,127.7 | 2.14× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 616.1 | 287.8 | 2.14× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,098.5 | 1,913.9 | 2.14× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,354.4 | 1,566.2 | 2.14× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 602.7 | 281.4 | 2.14× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 614.5 | 286.7 | 2.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 680.1 | 317.3 | 2.14× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 491.0 | 229.0 | 2.14× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 613.6 | 286.2 | 2.14× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 604.4 | 281.9 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,692.8 | 1,253.5 | 2.15× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,461.7 | 3,007.7 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,281.0 | 1,992.1 | 2.15× faster |
| Contour: same column | 10,000 × 2, float64 | 246.5 | 114.6 | 2.15× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,662.0 | 3,098.2 | 2.15× faster |
| mod | 3 elements | 405.4 | 188.5 | 2.15× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,154.2 | 1,930.8 | 2.15× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 616.0 | 286.3 | 2.15× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,611.4 | 748.9 | 2.15× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,872.2 | 5,980.0 | 2.15× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,517.8 | 2,098.4 | 2.15× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,116.9 | 1,909.1 | 2.16× faster |
| Output reuse: sqrt | 8 × 3, float64 | 363.6 | 168.6 | 2.16× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,142.8 | 1,920.9 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,309.8 | 1,998.0 | 2.16× faster |
| multiply | 1,024 elements | 676.6 | 313.6 | 2.16× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 557.6 | 258.5 | 2.16× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 641.6 | 297.3 | 2.16× faster |
| square | 3 elements | 393.3 | 182.2 | 2.16× faster |
| Output reuse: invert | 512 × 3, int64 | 719.6 | 333.1 | 2.16× faster |
| Column-major output: square | 128 × 256, float64, transposed | 11,084.9 | 5,132.2 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,254.3 | 1,969.5 | 2.16× faster |
| bitwise invert | 1,024 elements | 591.5 | 273.8 | 2.16× faster |
| Contour: readonly view | 100 × 2, float64 | 258.1 | 119.5 | 2.16× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,535.5 | 1,635.1 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,951.6 | 2,289.5 | 2.16× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,468.6 | 4,838.8 | 2.16× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,098.5 | 1,894.4 | 2.16× faster |
| rad2deg | 3 elements | 327.9 | 151.4 | 2.16× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 697.3 | 322.0 | 2.17× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 689.7 | 318.0 | 2.17× faster |
| fabs | 3 elements | 386.1 | 178.0 | 2.17× faster |
| array | 3 elements | 345.6 | 159.2 | 2.17× faster |
| Contour: readonly view | 1,000 × 2, float64 | 260.1 | 119.8 | 2.17× faster |
| minimum | 512 × 1, float64 | 698.5 | 321.8 | 2.17× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 699.1 | 321.9 | 2.17× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,215.5 | 1,937.8 | 2.18× faster |
| Contour: readonly view | 12 × 2, float64 | 259.9 | 119.4 | 2.18× faster |
| isnan | 1,024 elements | 598.8 | 275.1 | 2.18× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,403.9 | 1,563.8 | 2.18× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 215,531.4 | 98,973.8 | 2.18× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 664.8 | 305.1 | 2.18× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,856.5 | 851.8 | 2.18× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 574.5 | 263.5 | 2.18× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 779.5 | 357.5 | 2.18× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 563.1 | 258.1 | 2.18× faster |
| right shift | 1,024 elements | 786.0 | 360.1 | 2.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,855.5 | 848.8 | 2.19× faster |
| Array method: readonly_view | 3 elements | 252.5 | 115.4 | 2.19× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,729.4 | 4,902.7 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 382.7 | 174.5 | 2.19× faster |
| sqrt out | 8 elements | 375.6 | 171.2 | 2.19× faster |
| rint | 3 elements | 382.4 | 174.1 | 2.20× faster |
| Contour: readonly view | 36 × 2, float64 | 262.1 | 119.3 | 2.20× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,599.7 | 4,822.5 | 2.20× faster |
| radians | 3 elements | 327.7 | 149.1 | 2.20× faster |
| empty like | 3 elements | 306.5 | 139.4 | 2.20× faster |
| divmod | 1,024 elements | 10,228.8 | 4,651.4 | 2.20× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 605.1 | 275.1 | 2.20× faster |
| integer abs | 1,024 elements, int64 | 643.4 | 292.4 | 2.20× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,611.2 | 1,641.0 | 2.20× faster |
| Output reuse: negative | 512 × 3, float64 | 729.5 | 331.4 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 370.1 | 168.1 | 2.20× faster |
| arange: float stop | 10,000 elements | 5,527.5 | 2,507.5 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 982.0 | 445.3 | 2.21× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,397.1 | 2,446.5 | 2.21× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,332.0 | 3,776.8 | 2.21× faster |
| deg2rad | 3 elements | 333.8 | 151.3 | 2.21× faster |
| Array method: readonly_view | 1,024 elements | 254.6 | 115.3 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,004.5 | 1,360.6 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,080.1 | 1,847.5 | 2.21× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 735.9 | 333.2 | 2.21× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 848,516.7 | 383,988.7 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 781.6 | 353.5 | 2.21× faster |
| ravel multi index | 1,024 elements | 6,487.9 | 2,934.5 | 2.21× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,404.8 | 3,348.6 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,923.0 | 2,226.2 | 2.21× faster |
| frombuffer | 3 elements | 274.3 | 124.0 | 2.21× faster |
| Output reuse: abs | 512 × 3, float64 | 780.1 | 352.5 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,490.3 | 673.2 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,570.0 | 708.8 | 2.21× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,380.1 | 2,426.7 | 2.22× faster |
| arange: descending float | 576 elements | 988.2 | 445.5 | 2.22× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 814.1 | 366.7 | 2.22× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,070.1 | 1,833.0 | 2.22× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,947.8 | 4,479.4 | 2.22× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 715.3 | 322.1 | 2.22× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 638.4 | 287.5 | 2.22× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 693.5 | 312.2 | 2.22× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,303.3 | 26,700.1 | 2.22× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 687.6 | 309.4 | 2.22× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 10,878.8 | 4,895.0 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 384.6 | 172.9 | 2.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,955.2 | 1,777.0 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,608.4 | 1,620.9 | 2.23× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,541.6 | 1,590.1 | 2.23× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,646.2 | 4,775.8 | 2.23× faster |
| negative | 1,024 elements | 555.4 | 249.0 | 2.23× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,921.4 | 1,758.1 | 2.23× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,449.0 | 10,057.6 | 2.23× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,977.4 | 4,917.2 | 2.23× faster |
| signbit | 3 elements | 387.9 | 173.6 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,339.9 | 1,942.0 | 2.23× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,187.1 | 6,795.9 | 2.23× faster |
| ndim | 3 elements | 197.2 | 88.2 | 2.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,443.4 | 10,029.6 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 655.2 | 292.7 | 2.24× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 496.8 | 221.7 | 2.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,920.7 | 1,749.8 | 2.24× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,992.8 | 4,905.5 | 2.24× faster |
| isinf | 1,024 elements | 625.0 | 278.8 | 2.24× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 121,712.9 | 54,265.0 | 2.24× faster |
| ndim | 1,024 elements | 198.1 | 88.3 | 2.24× faster |
| arange: descending float | 10,000 elements | 5,609.6 | 2,499.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 582.3 | 259.5 | 2.24× faster |
| Contour: isfinite all | 4,096 elements | 2,005.0 | 893.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,348.9 | 1,937.8 | 2.24× faster |
| integer maximum | 1,024 elements, int64 | 817.3 | 364.1 | 2.24× faster |
| Output reuse: isfinite | 8 × 3, float64 | 385.7 | 171.8 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,729.9 | 1,214.9 | 2.25× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,943.7 | 4,868.8 | 2.25× faster |
| Output reuse: isnan | 8 × 3, float64 | 383.5 | 170.6 | 2.25× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,347.9 | 599.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,966.6 | 1,318.8 | 2.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,933.0 | 27,946.3 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,608.4 | 714.1 | 2.25× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,883.4 | 3,500.0 | 2.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,894.7 | 27,921.4 | 2.25× faster |
| isinf | 3 elements | 402.3 | 178.6 | 2.25× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,639.4 | 727.5 | 2.25× faster |
| invert | 1,024 elements | 573.1 | 254.3 | 2.25× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 21,437.7 | 9,505.7 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,684.5 | 746.9 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,361.8 | 1,933.5 | 2.26× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,957.6 | 27,902.7 | 2.26× faster |
| Output reuse: radians | 8 × 3, float64 | 389.9 | 172.8 | 2.26× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,944.0 | 1,747.6 | 2.26× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,071.0 | 27,941.6 | 2.26× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,983.9 | 3,536.3 | 2.26× faster |
| Contour: same column | 1,000 × 2, float64 | 238.4 | 105.5 | 2.26× faster |
| Output reuse: positive | 8 × 3, float64 | 377.7 | 167.2 | 2.26× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,228.7 | 1,871.6 | 2.26× faster |
| Arguments: diag offset | 8 × 3, float64 | 891.2 | 394.4 | 2.26× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,105.4 | 1,816.1 | 2.26× faster |
| arange: fractional step | 10,000 elements | 5,650.3 | 2,497.4 | 2.26× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,237.2 | 4,523.8 | 2.26× faster |
| bitwise xor | 1,024 elements | 698.6 | 308.6 | 2.26× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,992.4 | 3,528.7 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,389.1 | 1,937.8 | 2.27× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,810.5 | 1,682.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 328.0 | 144.8 | 2.27× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,037,761.6 | 458,029.2 | 2.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,613.1 | 711.5 | 2.27× faster |
| integer minimum | 1,024 elements, int64 | 822.4 | 362.4 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,928.5 | 2,171.8 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,869.1 | 2,145.3 | 2.27× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,124.7 | 495.5 | 2.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 389.0 | 171.4 | 2.27× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,354.3 | 1,036.9 | 2.27× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,108.6 | 1,808.3 | 2.27× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,369.9 | 1,482.7 | 2.27× faster |
| hypot | 3 elements | 390.6 | 171.8 | 2.27× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 21,464.4 | 9,436.5 | 2.27× faster |
| integer subtract | 1,024 elements, int64 | 690.6 | 303.5 | 2.28× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,157.6 | 1,827.3 | 2.28× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,980.7 | 1,748.5 | 2.28× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,353.8 | 594.4 | 2.28× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,637.1 | 1,596.6 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,333.9 | 3,656.4 | 2.28× faster |
| arange | 1,024 elements | 727.6 | 319.1 | 2.28× faster |
| bitwise or | 1,024 elements | 692.8 | 303.8 | 2.28× faster |
| bitwise and | 1,024 elements | 699.1 | 306.4 | 2.28× faster |
| abs | 1,024 elements | 622.2 | 272.4 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 365.5 | 160.0 | 2.29× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 179,975.2 | 78,728.9 | 2.29× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,488.8 | 1,088.6 | 2.29× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,088.3 | 1,788.1 | 2.29× faster |
| nonzero | 3 elements | 555.2 | 242.8 | 2.29× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,663.5 | 727.0 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 387.6 | 169.3 | 2.29× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,047.4 | 3,077.8 | 2.29× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,360.1 | 4,524.4 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 365.1 | 159.4 | 2.29× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,665.0 | 726.4 | 2.29× faster |
| operator.right shift | 1,024 elements | 800.7 | 349.1 | 2.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,151.6 | 6,606.0 | 2.29× faster |
| arange: float dtype | 10,000 elements | 5,699.7 | 2,484.3 | 2.29× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,647.4 | 717.5 | 2.30× faster |
| add | 1,024 elements | 698.8 | 304.2 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,449.2 | 1,935.6 | 2.30× faster |
| isnan | 3 elements | 399.7 | 173.9 | 2.30× faster |
| Contour: same column | 40 × 2, float64 | 235.7 | 102.4 | 2.30× faster |
| integer add | 1,024 elements, int64 | 713.8 | 310.2 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,074.0 | 2,202.9 | 2.30× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 65,960.7 | 28,632.3 | 2.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,450.4 | 3,233.6 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,468.1 | 1,939.1 | 2.30× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,429.3 | 619.6 | 2.31× faster |
| positive | 3 elements | 334.8 | 145.1 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,996.6 | 67,168.3 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,928.6 | 67,115.4 | 2.31× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,419.0 | 614.6 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 649.2 | 281.1 | 2.31× faster |
| count nonzero | 16,384 values, packed bool | 1,109.9 | 480.3 | 2.31× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 583.7 | 252.6 | 2.31× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 16,346.2 | 7,072.5 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,483.1 | 1,938.0 | 2.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,208.6 | 522.3 | 2.31× faster |
| operator.floordiv | 3 elements | 421.5 | 182.1 | 2.31× faster |
| fmin | 3 elements | 453.7 | 196.0 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,775.6 | 22,799.3 | 2.31× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 135,809.3 | 58,664.9 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,186.0 | 67,030.6 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,629.8 | 703.9 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,220.1 | 2,254.4 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 155,137.3 | 66,997.7 | 2.32× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,265.5 | 1,841.7 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 424.0 | 183.1 | 2.32× faster |
| fmax | 3 elements | 451.4 | 194.9 | 2.32× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 65,938.3 | 28,456.0 | 2.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 380,212.5 | 164,082.5 | 2.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,768.7 | 22,766.3 | 2.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,213.8 | 523.7 | 2.32× faster |
| prod | 1,024 elements | 2,641.1 | 1,138.4 | 2.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,843.3 | 22,772.0 | 2.32× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,969.7 | 62,895.7 | 2.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,710.7 | 22,709.3 | 2.32× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,593.5 | 6,717.4 | 2.32× faster |
| trunc | 3 elements | 400.5 | 172.5 | 2.32× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 146,112.9 | 62,938.0 | 2.32× faster |
| copysign | 3 elements | 442.1 | 190.3 | 2.32× faster |
| isclose | 128 × 128, strided float64, broadcast column | 74,246.3 | 31,941.8 | 2.32× faster |
| column stack | 1,024 elements | 2,786.8 | 1,198.8 | 2.32× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,197.5 | 1,805.5 | 2.32× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 17,171.0 | 7,384.5 | 2.33× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,931.2 | 9,858.6 | 2.33× faster |
| squared length | 16,384 values, packed bool | 1,070.3 | 459.7 | 2.33× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,688.0 | 8,885.8 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 651.5 | 279.8 | 2.33× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,644.0 | 8,862.7 | 2.33× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 65,412.4 | 28,079.7 | 2.33× faster |
| Output reuse: rint | 512 × 3, float64 | 759.4 | 326.0 | 2.33× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 65,579.0 | 28,142.7 | 2.33× faster |
| degrees | 3 elements | 346.1 | 148.5 | 2.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,599.6 | 686.0 | 2.33× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,290.2 | 1,839.7 | 2.33× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 8,010.7 | 3,433.4 | 2.33× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,885.4 | 1,664.6 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,086.4 | 2,178.4 | 2.33× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,750.3 | 8,883.3 | 2.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,638.6 | 8,834.6 | 2.34× faster |
| Output reuse: floor | 8 × 3, float64 | 377.4 | 161.5 | 2.34× faster |
| floor | 3 elements | 339.2 | 145.1 | 2.34× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,199.1 | 3,079.8 | 2.34× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,436.9 | 3,181.4 | 2.34× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,765.5 | 6,739.1 | 2.34× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,448.8 | 3,610.2 | 2.34× faster |
| Output reuse: floor | 512 × 3, float64 | 763.0 | 325.8 | 2.34× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,945.0 | 2,965.4 | 2.34× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 10,525.4 | 4,493.7 | 2.34× faster |
| subtract | 1,024 elements | 688.3 | 293.8 | 2.34× faster |
| isfinite | 1,024 elements | 645.2 | 275.3 | 2.34× faster |
| sqrt | 3 elements | 327.5 | 139.7 | 2.34× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 17,201.2 | 7,337.0 | 2.34× faster |
| ceil | 1,024 elements | 612.3 | 261.0 | 2.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,628.9 | 3,250.7 | 2.35× faster |
| vecdot | 1,024 elements | 900.4 | 383.5 | 2.35× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 135,688.3 | 57,787.0 | 2.35× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,048.4 | 1,723.3 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 377.5 | 160.6 | 2.35× faster |
| arange: float dtype | 576 elements | 1,053.4 | 447.8 | 2.35× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 212,136.1 | 90,171.7 | 2.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,060.4 | 1,725.8 | 2.35× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,087.1 | 9,793.4 | 2.36× faster |
| Output reuse: negative | 8 × 3, float64 | 379.1 | 160.8 | 2.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,398.0 | 3,133.9 | 2.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 375.6 | 158.9 | 2.36× faster |
| Arguments: diag offset | 512 × 3, float64 | 959.4 | 405.8 | 2.36× faster |
| squared length | 128 values, packed bool | 266.2 | 112.6 | 2.36× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,929,176.0 | 4,199,614.0 | 2.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,695.1 | 3,252.8 | 2.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 150,235.4 | 63,503.0 | 2.37× faster |
| integer negative | 1,024 elements, int64 | 587.1 | 248.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,852.4 | 2,049.5 | 2.37× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 180,253.7 | 76,104.8 | 2.37× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,521.7 | 8,656.0 | 2.37× faster |
| Column-major output: add | 99 × 331, float64, transposed | 17,427.6 | 7,345.0 | 2.37× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,812.8 | 226,202.0 | 2.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,712.7 | 3,249.9 | 2.37× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,856.6 | 2,888.6 | 2.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 537,441.4 | 226,390.4 | 2.37× faster |
| integer abs | 3 elements, int64 | 330.2 | 139.0 | 2.38× faster |
| Output reuse: sign | 8 × 3, float64 | 394.7 | 166.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 580.3 | 244.1 | 2.38× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 132,672.3 | 55,778.4 | 2.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 774.4 | 325.6 | 2.38× faster |
| bitwise not | 3 elements | 334.4 | 140.5 | 2.38× faster |
| integer absolute | 3 elements, int64 | 330.9 | 139.0 | 2.38× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 686.6 | 288.3 | 2.38× faster |
| allclose | 128 × 128, strided float64, broadcast column | 76,587.5 | 32,158.0 | 2.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 137,004.0 | 57,521.3 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,134.6 | 476.2 | 2.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,762.7 | 3,258.0 | 2.38× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 830,880.4 | 348,445.6 | 2.38× faster |
| absolute | 1,024 elements | 643.6 | 269.9 | 2.38× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,422.8 | 1,435.4 | 2.38× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 972.6 | 407.7 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 668.0 | 280.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,282.0 | 2,212.9 | 2.39× faster |
| random.rand | 1,024 elements | 6,294.6 | 2,637.0 | 2.39× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 180,779.3 | 75,724.5 | 2.39× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 131,798.1 | 55,201.1 | 2.39× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,886.0 | 2,883.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,190.2 | 498.2 | 2.39× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,140.9 | 477.1 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,707.9 | 1,967.1 | 2.39× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 640.0 | 267.3 | 2.39× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 181,146.2 | 75,658.0 | 2.39× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 380,086.4 | 158,736.0 | 2.39× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 16,440.4 | 6,863.7 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,547.2 | 1,897.8 | 2.40× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 536,081.1 | 223,614.9 | 2.40× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,433.9 | 3,517.6 | 2.40× faster |
| invert | 3 elements | 334.3 | 139.4 | 2.40× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 137,049.6 | 57,121.7 | 2.40× faster |
| concatenate | 3 elements | 643.7 | 268.2 | 2.40× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,146.3 | 1,310.8 | 2.40× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,455.5 | 9,769.4 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,565.2 | 1,901.3 | 2.40× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 127,710.9 | 53,158.5 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 537,851.9 | 223,841.7 | 2.40× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 127,911.7 | 53,183.9 | 2.41× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,886.9 | 4,525.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,946.0 | 2,055.5 | 2.41× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 128,669.3 | 53,466.8 | 2.41× faster |
| bitwise invert | 3 elements | 334.3 | 138.9 | 2.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,504.4 | 9,764.0 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,219.5 | 506.3 | 2.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 155,044.8 | 64,322.3 | 2.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 734.1 | 304.3 | 2.41× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 5,056.7 | 2,095.3 | 2.41× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 644.4 | 267.0 | 2.41× faster |
| integer operator.add | 1,024 elements, int64 | 695.6 | 288.0 | 2.42× faster |
| ceil | 3 elements | 339.8 | 140.5 | 2.42× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 379,993.9 | 157,091.6 | 2.42× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 130,381.1 | 53,882.5 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 4,199.3 | 1,735.1 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,273.7 | 526.2 | 2.42× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 134,857.3 | 55,687.7 | 2.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,611.1 | 664.8 | 2.42× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,331.4 | 549.4 | 2.42× faster |
| add | 3 elements | 368.3 | 151.9 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 682.8 | 281.2 | 2.43× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,417.8 | 1,407.6 | 2.43× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,399,328.0 | 576,167.6 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 682.2 | 280.9 | 2.43× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 833.2 | 343.0 | 2.43× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 379,074.2 | 156,016.7 | 2.43× faster |
| integer operator.subtract | 1,024 elements, int64 | 706.3 | 290.2 | 2.43× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,764.8 | 8,530.0 | 2.43× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,416.3 | 580.9 | 2.44× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 605.2 | 248.2 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,266.2 | 518.7 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,278.0 | 523.3 | 2.44× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,836.1 | 32,687.9 | 2.44× faster |
| subtract | 3 elements | 367.4 | 150.4 | 2.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 317.4 | 129.9 | 2.44× faster |
| multiply | 3 elements | 368.5 | 150.6 | 2.45× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 622.2 | 254.2 | 2.45× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 629.2 | 256.9 | 2.45× faster |
| left shift | 1,024 elements | 733.3 | 299.3 | 2.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 792.0 | 323.3 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 342.8 | 139.7 | 2.45× faster |
| divide | 3 elements | 370.6 | 150.9 | 2.46× faster |
| square | 1,024 elements | 715.5 | 291.4 | 2.46× faster |
| fromiter | 3 elements | 611.5 | 249.0 | 2.46× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,277.7 | 927.1 | 2.46× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 321.2 | 130.7 | 2.46× faster |
| abs | 3 elements | 342.8 | 139.5 | 2.46× faster |
| right shift | 3 elements | 361.8 | 147.1 | 2.46× faster |
| Output reuse: divide: rank 2, same shape, separate | 100,000 × 3, float64 | 224,788.2 | 91,382.4 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,990.9 | 3,654.3 | 2.46× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 636.9 | 258.8 | 2.46× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 318.6 | 129.4 | 2.46× faster |
| bitwise xor | 3 elements | 362.6 | 147.2 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,744.1 | 1,114.1 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 342.8 | 139.2 | 2.46× faster |
| true divide | 3 elements | 371.1 | 150.6 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,842.6 | 747.2 | 2.47× faster |
| transpose | 16 × 64 | 396.3 | 160.6 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,448.7 | 1,803.0 | 2.47× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,406.2 | 1,380.0 | 2.47× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,330.6 | 2,968.1 | 2.47× faster |
| absolute | 3 elements | 344.1 | 139.3 | 2.47× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 187,724.4 | 75,971.3 | 2.47× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 625,036.6 | 252,893.9 | 2.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,018,908.0 | 2,030,243.0 | 2.47× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 747,903.8 | 302,504.8 | 2.47× faster |
| integer add | 3 elements, int64 | 366.6 | 148.3 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,297.4 | 524.4 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,273.5 | 514.7 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,297.1 | 2,139.6 | 2.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 323.0 | 130.4 | 2.48× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,926.3 | 5,622.0 | 2.48× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,014.8 | 3,638.7 | 2.48× faster |
| logical not | 3 elements | 351.3 | 141.8 | 2.48× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 628,445.7 | 253,614.9 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.5 | 2,058.0 | 2.48× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,864.6 | 5,593.6 | 2.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,955.9 | 10,870.2 | 2.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,479.9 | 8,257.9 | 2.48× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,370.7 | 955.7 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,221.3 | 492.3 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,283.5 | 2,129.7 | 2.48× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 627,053.4 | 252,609.4 | 2.48× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 132,375.6 | 53,327.7 | 2.48× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,050.5 | 199,371.0 | 2.48× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,149.3 | 462.7 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,190.3 | 479.0 | 2.48× faster |
| around.decimals | 3 elements | 2,382.8 | 957.4 | 2.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,533.2 | 10,255.4 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,786.1 | 1,922.1 | 2.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,176.5 | 2,078.9 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,471.5 | 1,795.1 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,223.9 | 2,097.1 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,476.2 | 1,796.9 | 2.49× faster |
| floor | 1,024 elements | 639.7 | 256.8 | 2.49× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 128,404.1 | 51,481.7 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,228.4 | 492.5 | 2.49× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,343.5 | 939.5 | 2.49× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,817.5 | 728.5 | 2.49× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 226,313.8 | 90,690.0 | 2.50× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 130,038.8 | 52,108.0 | 2.50× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 985.3 | 394.7 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,324.1 | 2,131.5 | 2.50× faster |
| integer subtract | 3 elements, int64 | 365.5 | 146.3 | 2.50× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 127,329.2 | 50,941.2 | 2.50× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,729.2 | 8,292.6 | 2.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,357.4 | 542.8 | 2.50× faster |
| logical xor | 3 elements | 369.7 | 147.8 | 2.50× faster |
| arange | 3 elements | 383.2 | 153.2 | 2.50× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 799.1 | 319.3 | 2.50× faster |
| Output reuse: clip | 512 × 3, float64 | 2,549.2 | 1,018.6 | 2.50× faster |
| atleast 2d | 1,024 elements | 503.0 | 200.9 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,159.3 | 463.0 | 2.50× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 627,049.8 | 250,350.2 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 647.5 | 258.4 | 2.51× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,159.7 | 462.2 | 2.51× faster |
| left shift | 3 elements | 366.9 | 146.2 | 2.51× faster |
| count nonzero | 128 values, packed bool | 265.2 | 105.7 | 2.51× faster |
| integer negative | 3 elements, int64 | 342.0 | 136.2 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 781.5 | 311.1 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,323.6 | 526.8 | 2.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,928.0 | 1,960.0 | 2.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,942.2 | 1,965.1 | 2.51× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,412,515.8 | 958,914.2 | 2.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,654.3 | 15,357.7 | 2.52× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,911.9 | 1,951.3 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 313.7 | 124.5 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,529.7 | 1,798.4 | 2.52× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,643,509.7 | 1,446,443.7 | 2.52× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,780.0 | 706.6 | 2.52× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,373.9 | 942.1 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 989.7 | 392.6 | 2.52× faster |
| integer maximum | 3 elements, int64 | 384.9 | 152.6 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,251.5 | 495.8 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,237.4 | 490.2 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,236.2 | 489.5 | 2.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,156.7 | 42,427.0 | 2.53× faster |
| round.decimals | 3 elements | 2,452.9 | 971.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 614.2 | 243.1 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.1 | 485.7 | 2.53× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,516.2 | 994.9 | 2.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,205.5 | 2,453.6 | 2.53× faster |
| result type | 1,024 elements | 191.1 | 75.6 | 2.53× faster |
| result type | 3 elements | 191.0 | 75.5 | 2.53× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,106.8 | 3,594.9 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,326.4 | 2,101.5 | 2.53× faster |
| sign | 1,024 elements | 1,210.9 | 477.6 | 2.54× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 226,587.3 | 89,362.4 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,279.8 | 504.2 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,253.8 | 493.8 | 2.54× faster |
| transpose | 1 × 3 | 400.1 | 157.5 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,587.8 | 1,018.8 | 2.54× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 134,357.6 | 52,838.3 | 2.54× faster |
| integer operator.negative | 1,024 elements, int64 | 603.1 | 237.2 | 2.54× faster |
| logical and | 3 elements | 390.5 | 153.5 | 2.54× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,695,120.3 | 1,452,947.0 | 2.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,731.2 | 1,860.1 | 2.54× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,202.3 | 3,618.0 | 2.54× faster |
| isscalar | 1,024 elements | 706.3 | 277.6 | 2.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,371.3 | 931.5 | 2.55× faster |
| integer minimum | 3 elements, int64 | 385.0 | 151.2 | 2.55× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,095.8 | 5,535.0 | 2.55× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,839.8 | 95,746.1 | 2.55× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 130,003.9 | 51,027.7 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 968.2 | 380.0 | 2.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,189.7 | 10,279.5 | 2.55× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 135,762.2 | 53,282.3 | 2.55× faster |
| operator.divmod | 3 elements | 962.7 | 377.8 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 317.3 | 124.4 | 2.55× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,117.8 | 5,535.2 | 2.55× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 136,211.0 | 53,403.7 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,474.5 | 1,754.1 | 2.55× faster |
| logical or | 3 elements | 390.7 | 153.1 | 2.55× faster |
| rint | 1,024 elements | 693.7 | 271.8 | 2.55× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 242,095.8 | 94,836.9 | 2.55× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,517.9 | 42,486.0 | 2.55× faster |
| reshape | 1,024 elements | 707.2 | 276.8 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,577.1 | 1,008.3 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,727.5 | 1,848.7 | 2.56× faster |
| sign | 3 elements | 358.8 | 140.2 | 2.56× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 39,928.7 | 15,588.7 | 2.56× faster |
| isscalar | 3 elements | 703.6 | 274.7 | 2.56× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,166.1 | 845.6 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 241,959.1 | 94,444.4 | 2.56× faster |
| bitwise and | 3 elements | 377.6 | 147.3 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,323.6 | 516.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,246.5 | 485.8 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 952.1 | 371.1 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,274.0 | 496.4 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.5 | 487.2 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,333.5 | 519.5 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,012.3 | 394.2 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,198.3 | 80,648.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,199.3 | 466.6 | 2.57× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,189.1 | 851.6 | 2.57× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,007.1 | 7,004.2 | 2.57× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,403.5 | 934.8 | 2.57× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 573,848.2 | 223,145.6 | 2.57× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,412.5 | 937.8 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,412.6 | 1,714.7 | 2.57× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,570.4 | 2,163.5 | 2.57× faster |
| bitwise or | 3 elements | 376.9 | 146.2 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,140.4 | 442.1 | 2.58× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,420.6 | 938.3 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 504.8 | 195.6 | 2.58× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 784.9 | 303.7 | 2.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 591.1 | 228.7 | 2.58× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 574,856.5 | 222,436.1 | 2.58× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,425.7 | 938.4 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,875.0 | 1,885.1 | 2.59× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,930.6 | 8,478.5 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 953.8 | 368.7 | 2.59× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 770,287.4 | 297,619.6 | 2.59× faster |
| atleast 1d | 1,024 elements | 262.7 | 101.4 | 2.59× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,859.4 | 4,965.0 | 2.59× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 574,839.0 | 221,717.3 | 2.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,464.3 | 3,649.0 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,627.6 | 1,012.6 | 2.60× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 208,543.7 | 80,349.9 | 2.60× faster |
| atleast 1d | 3 elements | 263.5 | 101.3 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,298.6 | 498.7 | 2.60× faster |
| maximum | 3 elements | 395.4 | 151.8 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 574,527.0 | 220,447.5 | 2.61× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,678.0 | 1,027.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,275.2 | 489.0 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,542.0 | 1,740.6 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,204.4 | 461.3 | 2.61× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,678.3 | 19,009.1 | 2.61× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,681.4 | 4,467.3 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,202.1 | 459.7 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,022.6 | 390.9 | 2.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 760.6 | 290.7 | 2.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,167.6 | 1,210.3 | 2.62× faster |
| trunc | 1,024 elements | 715.5 | 273.3 | 2.62× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,457.6 | 938.8 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 968.1 | 369.7 | 2.62× faster |
| minimum | 3 elements | 395.5 | 151.1 | 2.62× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 896.5 | 342.3 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,494.4 | 1,715.7 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,647.6 | 1,773.9 | 2.62× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,713.2 | 1,035.2 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,011.2 | 385.4 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,522.3 | 580.1 | 2.62× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,454.7 | 935.3 | 2.62× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,267.6 | 1,243.1 | 2.63× faster |
| Arguments: repeat counts | 8 × 3, float64 | 850.9 | 323.5 | 2.63× faster |
| empty like | 1,024 elements | 372.5 | 141.6 | 2.63× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,258.0 | 182,092.9 | 2.63× faster |
| atleast 2d | 3 elements | 505.2 | 191.9 | 2.63× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,401.8 | 78,383.2 | 2.63× faster |
| negative | 3 elements | 360.0 | 136.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,251.6 | 474.6 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,977.9 | 1,887.1 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,639.4 | 1,757.3 | 2.64× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,083.2 | 8,363.8 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 973.9 | 368.7 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 969.5 | 366.9 | 2.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,685.9 | 1,773.1 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,297.2 | 490.9 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,600.1 | 1,740.2 | 2.64× faster |
| integer multiply | 3 elements, int64 | 386.8 | 146.1 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,679.3 | 78,071.7 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,216.9 | 459.4 | 2.65× faster |
| Arguments: take clip | 8 × 3, float64 | 971.4 | 366.7 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,156.7 | 436.6 | 2.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,737.5 | 1,788.0 | 2.65× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 288,396.0 | 108,832.3 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.7 | 437.6 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,935.6 | 1,861.4 | 2.65× faster |
| integer positive | 1,024 elements, int64 | 621.5 | 234.3 | 2.65× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,060.2 | 399.6 | 2.65× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,014.6 | 78,009.6 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,224.5 | 461.2 | 2.65× faster |
| Arguments: take wrap | 8 × 3, float64 | 977.3 | 368.1 | 2.66× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 18,962.5 | 7,140.6 | 2.66× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,231.2 | 78,030.4 | 2.66× faster |
| shape | 3 elements | 220.0 | 82.8 | 2.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 773.1 | 291.0 | 2.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,722.1 | 1,023.1 | 2.66× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,010.4 | 3,010.1 | 2.66× faster |
| integer less | 3 elements, int64 | 370.6 | 139.1 | 2.66× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,907.5 | 1,842.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,259.3 | 472.6 | 2.66× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,965.0 | 5,615.8 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,054.4 | 1,521.5 | 2.66× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,216.3 | 831.3 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,295.1 | 485.5 | 2.67× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 34,043.9 | 12,758.5 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 208,171.2 | 78,011.0 | 2.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,224.8 | 833.7 | 2.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,892.3 | 1,083.6 | 2.67× faster |
| interp | 3 elements | 894.8 | 335.2 | 2.67× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 289,774.3 | 108,492.3 | 2.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,703.8 | 1,011.5 | 2.67× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,638.2 | 986.7 | 2.67× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,662.9 | 8,097.8 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,841.9 | 1,809.0 | 2.68× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,965.5 | 5,591.2 | 2.68× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,636.2 | 984.8 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 896,202.8 | 334,804.6 | 2.68× faster |
| integer less equal | 3 elements, int64 | 374.4 | 139.7 | 2.68× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,153.0 | 235,869.7 | 2.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,914.2 | 1,085.9 | 2.68× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,179.8 | 3,045.8 | 2.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,709.6 | 8,082.6 | 2.69× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 19,771.0 | 7,357.1 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,265.1 | 470.7 | 2.69× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,638.9 | 981.6 | 2.69× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,639.5 | 981.4 | 2.69× faster |
| Contour: isfinite all | 2,048 elements | 1,534.1 | 569.9 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 993.8 | 368.7 | 2.70× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,250.0 | 1,205.6 | 2.70× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 63,005.2 | 23,367.2 | 2.70× faster |
| less equal | 3 elements | 377.2 | 139.9 | 2.70× faster |
| fmin.different | 3 elements | 440.5 | 163.4 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,684.4 | 1,737.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,122.0 | 2,270.0 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.9 | 422.2 | 2.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,910.1 | 180,695.4 | 2.70× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 20,084.5 | 7,432.7 | 2.70× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,966.8 | 180,582.7 | 2.70× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,369.5 | 3,467.0 | 2.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,160.6 | 3,019.2 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,869.0 | 1,800.9 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,197.0 | 2,292.0 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.3 | 425.3 | 2.70× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 14,843.5 | 5,481.7 | 2.71× faster |
| fliplr | 1,024 elements | 405.5 | 149.7 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 990.8 | 365.8 | 2.71× faster |
| less | 3 elements | 377.7 | 139.4 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,033.4 | 381.3 | 2.71× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,255.1 | 1,201.1 | 2.71× faster |
| shape | 1,024 elements | 228.4 | 84.3 | 2.71× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 493,594.1 | 182,056.1 | 2.71× faster |
| frombuffer.offset | 3 elements | 502.0 | 184.7 | 2.72× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 14,853.2 | 5,460.7 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.4 | 385.7 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 694.3 | 255.1 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,042.8 | 1,484.6 | 2.72× faster |
| greater | 3 elements | 378.3 | 138.8 | 2.72× faster |
| interp.unordered | 3 elements | 919.6 | 337.4 | 2.73× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,003.9 | 4,771.6 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,002.1 | 367.6 | 2.73× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 865.2 | 317.2 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,025.2 | 1,108.8 | 2.73× faster |
| integer divmod | 3 elements, int64 | 939.2 | 344.0 | 2.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,978.6 | 4,752.9 | 2.73× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 939.9 | 344.2 | 2.73× faster |
| greater equal | 3 elements | 377.3 | 138.1 | 2.73× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,194.9 | 2,998.9 | 2.73× faster |
| integer not equal | 3 elements, int64 | 381.3 | 139.5 | 2.73× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,613,300.4 | 1,321,152.9 | 2.73× faster |
| dot | 1,024 elements | 673.5 | 246.2 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,234.6 | 1,912.6 | 2.74× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,769.4 | 1,739.9 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 964.1 | 351.6 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,348.6 | 491.3 | 2.74× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,833.8 | 154,717.8 | 2.75× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,994,476.0 | 726,057.4 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,769.8 | 1,735.8 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,427.5 | 1,974.8 | 2.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,585.7 | 576.6 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,357.0 | 493.4 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.8 | 1,987.4 | 2.75× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,896.2 | 154,809.0 | 2.75× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 63,967.9 | 23,235.0 | 2.75× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,546.4 | 14,712.6 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 982.9 | 356.5 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 968.4 | 351.3 | 2.76× faster |
| reshape | 3 elements | 700.1 | 253.9 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,552.2 | 562.8 | 2.76× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,422.0 | 3,416.0 | 2.76× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,073.8 | 389.3 | 2.76× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 995.8 | 361.0 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 983.1 | 356.4 | 2.76× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,659.3 | 600.6 | 2.76× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,315.9 | 476.1 | 2.76× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 290,164.0 | 104,979.4 | 2.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 976.7 | 353.1 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,481.1 | 1,981.5 | 2.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,302.6 | 1,916.9 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 979.4 | 354.0 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 972.2 | 351.3 | 2.77× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,163.6 | 781.6 | 2.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 403.4 | 145.7 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,177.6 | 425.0 | 2.77× faster |
| count nonzero | 1,024 elements | 822.4 | 296.8 | 2.77× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,654.6 | 957.8 | 2.77× faster |
| Output reuse: add | 512 × 3, float64 | 967.8 | 349.2 | 2.77× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,174.3 | 784.3 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 953.2 | 343.8 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 992.2 | 357.8 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,293.2 | 1,907.7 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 990.0 | 356.7 | 2.78× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,409.2 | 507.7 | 2.78× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,635,382.0 | 1,309,123.0 | 2.78× faster |
| integer equal | 3 elements, int64 | 381.2 | 137.0 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 997.0 | 358.4 | 2.78× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,187.9 | 4,739.8 | 2.78× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,314.0 | 2,987.0 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 933.7 | 335.4 | 2.78× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,473.8 | 528.8 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,001.5 | 359.1 | 2.79× faster |
| integer greater | 3 elements, int64 | 386.6 | 138.6 | 2.79× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,352.3 | 2,277.0 | 2.79× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,555.4 | 557.5 | 2.79× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 289,683.4 | 103,773.0 | 2.79× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,337.4 | 1,195.4 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,557.1 | 1,990.0 | 2.79× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,233,639.0 | 1,157,573.0 | 2.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,217.1 | 435.5 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,541.8 | 1,982.5 | 2.80× faster |
| not equal | 3 elements | 394.2 | 141.0 | 2.80× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 46,071.7 | 16,478.8 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,239.8 | 800.1 | 2.80× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 917.1 | 327.3 | 2.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,305.5 | 9,743.8 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.3 | 1,986.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 983.0 | 350.7 | 2.80× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,412.2 | 14,411.6 | 2.80× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 845.6 | 301.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,286.5 | 1,527.5 | 2.81× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,693.0 | 959.4 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,972.6 | 1,058.8 | 2.81× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,879.8 | 6,367.4 | 2.81× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,160.7 | 1,481.5 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 938.5 | 334.1 | 2.81× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 42,066.0 | 14,977.2 | 2.81× faster |
| divmod | 3 elements | 947.2 | 337.0 | 2.81× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,507.1 | 43,216.6 | 2.81× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,726.5 | 969.7 | 2.81× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,264.9 | 14,312.1 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 355.4 | 2.81× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,380.4 | 14,347.9 | 2.81× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,099.9 | 6,426.7 | 2.82× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,641.3 | 582.1 | 2.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 982.8 | 348.5 | 2.82× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,732.0 | 967.9 | 2.82× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,288.0 | 456.3 | 2.82× faster |
| integer greater equal | 3 elements, int64 | 386.5 | 136.9 | 2.82× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 20,174.9 | 7,131.6 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 992.4 | 350.5 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 957.7 | 338.0 | 2.83× faster |
| equal | 3 elements | 393.8 | 139.0 | 2.83× faster |
| operator.left shift | 1,024 elements | 818.2 | 288.7 | 2.83× faster |
| 3D vector component-wise division | pre-existing rows | 392.4 | 138.4 | 2.83× faster |
| fromiter | 1,024 elements | 26,352.5 | 9,271.4 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,101.1 | 2,146.5 | 2.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,114.3 | 1,094.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 954.2 | 335.2 | 2.85× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,122.7 | 1,447.7 | 2.85× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,737.6 | 960.1 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 952.7 | 333.4 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,002.3 | 350.6 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 350.3 | 122.5 | 2.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,205.2 | 420.8 | 2.86× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,061.9 | 1,415.5 | 2.87× faster |
| operator.xor | 1,024 elements | 749.3 | 261.0 | 2.87× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 684.2 | 238.1 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,032.1 | 1,055.2 | 2.87× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,161.6 | 404.2 | 2.87× faster |
| diagonal | 1 × 3 | 654.8 | 227.8 | 2.87× faster |
| diagonal | 32 × 32 | 659.7 | 229.5 | 2.87× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,814.3 | 3,056.5 | 2.88× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,055.0 | 712.1 | 2.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,525.7 | 528.5 | 2.89× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,318.5 | 2,188.0 | 2.89× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,768.9 | 3,032.9 | 2.89× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,820.6 | 3,050.4 | 2.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,326.3 | 2,187.1 | 2.89× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,016.3 | 71,196.5 | 2.89× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,332.8 | 2,188.2 | 2.89× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,796.8 | 3,037.7 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,003.5 | 1,726.4 | 2.90× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,272.2 | 1,127.4 | 2.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.2 | 392.8 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,167.2 | 401.9 | 2.90× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,843.8 | 3,043.3 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,035.6 | 356.3 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,488.0 | 1,886.9 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.7 | 388.7 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 355.7 | 122.3 | 2.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,341.0 | 804.4 | 2.91× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,728.2 | 4,709.4 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,249.1 | 2,142.5 | 2.92× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,828.3 | 3,026.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 967.1 | 331.4 | 2.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.1 | 392.8 | 2.92× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,534.3 | 868.5 | 2.92× faster |
| 2D vector addition | pre-existing rows | 403.3 | 138.2 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 970.4 | 332.1 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,506.4 | 1,884.1 | 2.92× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,820.6 | 3,018.1 | 2.92× faster |
| operator.right shift | 3 elements | 394.5 | 134.9 | 2.92× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,877.8 | 3,036.0 | 2.92× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,998.0 | 6,491.5 | 2.93× faster |
| operator.left shift | 3 elements | 400.3 | 136.8 | 2.93× faster |
| squeeze | 1 × 3 | 329.3 | 112.4 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 980.7 | 334.7 | 2.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 207,941.6 | 70,966.1 | 2.93× faster |
| hstack | 1,024 elements | 1,852.7 | 631.9 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,116.9 | 3,107.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,446.5 | 1,515.0 | 2.93× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,445.5 | 492.2 | 2.94× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,985.7 | 1,356.7 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,049.0 | 357.0 | 2.94× faster |
| 2D vector component-wise division | pre-existing rows | 407.1 | 138.5 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,843.3 | 5,729.2 | 2.94× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,328.6 | 451.7 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,780.4 | 5,700.0 | 2.94× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,794.5 | 949.2 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 937.2 | 318.0 | 2.95× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,663.2 | 564.1 | 2.95× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,278.6 | 433.7 | 2.95× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,187.6 | 402.5 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 368.6 | 124.9 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.9 | 443.7 | 2.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,018.3 | 344.7 | 2.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.6 | 143.6 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 364.9 | 123.3 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,108.2 | 1,388.1 | 2.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,117.0 | 1,728.1 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,514.9 | 25,793.1 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,043.5 | 351.4 | 2.97× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,390,933.4 | 468,303.6 | 2.97× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,832.1 | 953.1 | 2.97× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,664.8 | 560.2 | 2.97× faster |
| 2D vector negation | pre-existing rows | 366.1 | 123.2 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,009.1 | 1,346.6 | 2.98× faster |
| 3D vector negation | pre-existing rows | 366.3 | 123.0 | 2.98× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,449.9 | 486.5 | 2.98× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,260.6 | 1,093.0 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,575.8 | 1,867.7 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 945.2 | 316.5 | 2.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 408.5 | 136.8 | 2.99× faster |
| integer operator.bitwise and | 3 elements, int64 | 400.9 | 134.1 | 2.99× faster |
| 3D vector addition | pre-existing rows | 415.3 | 138.8 | 2.99× faster |
| normalize | 1,024 elements | 2,799.2 | 935.5 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,102.5 | 1,036.7 | 2.99× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,339.8 | 447.5 | 2.99× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,448.8 | 145,081.3 | 2.99× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,763.0 | 145,000.7 | 3.00× faster |
| Array method: min | 1,024 elements | 750.4 | 250.2 | 3.00× faster |
| 3D vector subtraction | pre-existing rows | 417.2 | 139.0 | 3.00× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,540.2 | 513.2 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,117.9 | 372.4 | 3.00× faster |
| operator.xor | 3 elements | 400.4 | 133.4 | 3.00× faster |
| random.uniform | 1,024 elements | 8,078.6 | 2,687.8 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,122.0 | 373.0 | 3.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,349.0 | 1,113.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 372.4 | 123.6 | 3.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,331.8 | 442.0 | 3.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,189.6 | 1,720.5 | 3.02× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,473.4 | 7,442.9 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,150.3 | 1,042.7 | 3.02× faster |
| Arguments: full like array fill | 8 × 3, float64 | 851.0 | 281.6 | 3.02× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,533.5 | 838.2 | 3.02× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,175.4 | 1,381.3 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 958.0 | 316.7 | 3.02× faster |
| 2D vector subtraction | pre-existing rows | 416.9 | 137.8 | 3.03× faster |
| integer operator.multiply | 3 elements, int64 | 405.1 | 133.9 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 965.3 | 318.9 | 3.03× faster |
| integer operator.positive | 1,024 elements, int64 | 651.1 | 215.0 | 3.03× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 20,722.2 | 6,834.9 | 3.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,202.4 | 1,715.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,672.7 | 1,869.8 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 974.6 | 321.2 | 3.03× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,565.3 | 2,489.0 | 3.04× faster |
| 3D vector unary plus | pre-existing rows | 373.2 | 122.7 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,131.3 | 372.1 | 3.04× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,010.0 | 332.1 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,604.4 | 3,158.0 | 3.04× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,804.9 | 2,562.6 | 3.05× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,061.1 | 2,646.5 | 3.05× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,891.1 | 25,232.6 | 3.05× faster |
| integer operator.equal | 3 elements, int64 | 391.6 | 128.5 | 3.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,732.9 | 1,551.4 | 3.05× faster |
| logical not | 1,024 elements | 1,096.8 | 359.4 | 3.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 752.3 | 246.4 | 3.05× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,184.9 | 1,697.2 | 3.06× faster |
| integer operator.not equal | 3 elements, int64 | 393.7 | 128.6 | 3.06× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,827.8 | 2,882.2 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,195.6 | 1,368.5 | 3.07× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,915.0 | 950.2 | 3.07× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,014.9 | 330.7 | 3.07× faster |
| sort | 3 elements, non-monotonic | 832.7 | 271.4 | 3.07× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,256.9 | 21,911.2 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 970.7 | 316.2 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 987.9 | 321.8 | 3.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,144.1 | 372.5 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,466.0 | 4,383.5 | 3.07× faster |
| flip | 1,024 elements | 475.7 | 154.8 | 3.07× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,669.5 | 63,008.2 | 3.07× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,666.7 | 1,843.6 | 3.07× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,063.5 | 62,154.5 | 3.07× faster |
| flip | 3 elements | 477.3 | 155.2 | 3.08× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 191,168.6 | 62,128.8 | 3.08× faster |
| integer operator.less equal | 3 elements, int64 | 396.3 | 128.6 | 3.08× faster |
| ix | 1,024 elements | 1,970.2 | 639.4 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,167.1 | 1,027.8 | 3.08× faster |
| Array method: max | 1,024 elements | 753.1 | 244.3 | 3.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,011.1 | 2,596.3 | 3.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,960.4 | 153,908.5 | 3.09× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 194,408.9 | 62,988.2 | 3.09× faster |
| Arguments: fromiter count | 512 Python integers | 12,559.7 | 4,068.4 | 3.09× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,728.0 | 4,769.4 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,139.5 | 369.0 | 3.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,319.6 | 154,206.4 | 3.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,033.8 | 2,599.2 | 3.09× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 427,550.8 | 138,264.8 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,429.1 | 1,755.4 | 3.09× faster |
| Output reuse: positive | 512 × 3, float64 | 1,010.7 | 326.7 | 3.09× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,618.5 | 1,816.0 | 3.09× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,600.2 | 2,456.3 | 3.09× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,734.8 | 1,853.2 | 3.09× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,418.7 | 458.2 | 3.10× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,431.8 | 462.3 | 3.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,071.0 | 345.8 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,656.9 | 1,180.5 | 3.10× faster |
| Output reuse: round | 512 × 3, float64 | 1,407.0 | 453.9 | 3.10× faster |
| argwhere | 1,024 elements | 5,326.4 | 1,718.1 | 3.10× faster |
| fliplr | 3 elements | 399.4 | 128.8 | 3.10× faster |
| clip | 1,024 elements | 2,485.1 | 801.2 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,176.7 | 1,023.7 | 3.10× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,050.2 | 982.8 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,135.5 | 1,009.7 | 3.11× faster |
| Array method: prod | 3 elements | 713.2 | 229.7 | 3.11× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,475.2 | 474.8 | 3.11× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,704.3 | 869.2 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,727.6 | 1,519.2 | 3.11× faster |
| integer operator.subtract | 3 elements, int64 | 416.4 | 133.7 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,158.0 | 1,012.6 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 986.7 | 316.3 | 3.12× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 462,770.1 | 148,325.6 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,350.0 | 4,275.0 | 3.12× faster |
| integer operator.add | 3 elements, int64 | 423.1 | 135.5 | 3.12× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,683.2 | 1,819.4 | 3.12× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,401.4 | 2,049.3 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,156.6 | 690.2 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,680.3 | 1,177.1 | 3.13× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,168.5 | 1,652.8 | 3.13× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,064.9 | 340.2 | 3.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 481,270.2 | 153,653.8 | 3.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,176.4 | 16,010.4 | 3.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 481,882.7 | 153,655.6 | 3.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,972.6 | 1,266.5 | 3.14× faster |
| bool | scalar 1,024 | 263.7 | 84.1 | 3.14× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,218.6 | 1,025.6 | 3.14× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,262.0 | 16,012.4 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,149.5 | 365.9 | 3.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,289.3 | 16,008.3 | 3.14× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,756.6 | 16,146.3 | 3.14× faster |
| array equal | 1,024 elements | 1,763.4 | 560.9 | 3.14× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,718.9 | 864.9 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,006.3 | 320.0 | 3.15× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,549.8 | 2,398.8 | 3.15× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,964.3 | 941.6 | 3.15× faster |
| bool | scalar 3 | 261.8 | 83.2 | 3.15× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,782.7 | 1,836.7 | 3.15× faster |
| trace | 1 × 3 | 1,096.0 | 348.0 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,003.6 | 318.6 | 3.15× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,613.6 | 512.0 | 3.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,090.2 | 2,566.3 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,146.7 | 363.7 | 3.15× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,798.5 | 1,838.0 | 3.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 420.4 | 133.3 | 3.15× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,100.7 | 2,567.6 | 3.15× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 437,430.8 | 138,563.0 | 3.16× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,609.3 | 46,121.3 | 3.16× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,950.0 | 138,369.2 | 3.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,065.4 | 970.2 | 3.16× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,825.0 | 1,843.5 | 3.16× faster |
| trace | 32 × 32 | 1,115.0 | 352.8 | 3.16× faster |
| random.rand | 3 elements | 591.3 | 187.1 | 3.16× faster |
| diag | 3 elements | 1,104.5 | 349.2 | 3.16× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,064.3 | 1,284.2 | 3.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 780.0 | 246.2 | 3.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,626.3 | 1,775.8 | 3.17× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,848.2 | 1,844.6 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,002.6 | 316.0 | 3.17× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 24,025.0 | 7,567.7 | 3.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,270.2 | 1,660.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,012.2 | 318.6 | 3.18× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,736.2 | 9,042.8 | 3.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,329.8 | 5,766.3 | 3.18× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,086.9 | 341.6 | 3.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,437.3 | 45,985.7 | 3.18× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,716.9 | 12,156.4 | 3.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.7 | 440.6 | 3.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,187.5 | 372.6 | 3.19× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.3 | 441.2 | 3.19× faster |
| integer operator.less | 3 elements, int64 | 411.0 | 128.8 | 3.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.7 | 409.8 | 3.19× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,522.0 | 1,103.4 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.0 | 362.5 | 3.19× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,443.2 | 7,031.1 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,168.8 | 366.0 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,693.0 | 45,934.3 | 3.19× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,404.0 | 7,007.4 | 3.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.7 | 443.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.3 | 363.1 | 3.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,434.3 | 42,656.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,522.5 | 2,663.9 | 3.20× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,990.0 | 42,806.7 | 3.20× faster |
| where | 3 elements | 810.4 | 253.1 | 3.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,884.3 | 3,086.2 | 3.20× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,074.2 | 959.8 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,222.4 | 5,687.6 | 3.20× faster |
| integer operator.greater equal | 3 elements, int64 | 412.3 | 128.6 | 3.21× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 409.6 | 3.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,518.0 | 1,721.1 | 3.21× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,022.3 | 318.8 | 3.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,945.3 | 45,488.0 | 3.21× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,341.4 | 12,256.9 | 3.21× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,598.6 | 2,365.3 | 3.21× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,289.3 | 1,957.0 | 3.21× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,521.7 | 784.2 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,131.1 | 351.7 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,402.4 | 45,478.3 | 3.22× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 176,662.1 | 54,865.8 | 3.22× faster |
| integer operator.greater | 3 elements, int64 | 413.0 | 128.3 | 3.22× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,853.0 | 42,495.9 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,249.3 | 5,663.4 | 3.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.5 | 376.3 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,736.9 | 1,159.5 | 3.22× faster |
| copy | 3 elements | 449.3 | 139.4 | 3.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,593.0 | 42,338.4 | 3.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 838.2 | 259.7 | 3.23× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 177,019.0 | 54,842.4 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.3 | 361.5 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,780.2 | 7,050.3 | 3.23× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,747.2 | 1,159.6 | 3.23× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 370.8 | 3.23× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.4 | 371.7 | 3.24× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,804.1 | 7,047.0 | 3.24× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,115.2 | 344.4 | 3.24× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,682.9 | 519.4 | 3.24× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,298,617.0 | 400,798.0 | 3.24× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 24,160.7 | 7,455.8 | 3.24× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,110.2 | 959.7 | 3.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,096.1 | 338.1 | 3.24× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,818.2 | 868.8 | 3.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,327.8 | 2,258.5 | 3.24× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,542.8 | 783.6 | 3.25× faster |
| Output reuse: divide | 8 × 3, float64 | 572.6 | 176.3 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,180.4 | 1,286.6 | 3.25× faster |
| Array method: sum | 1,024 elements | 807.7 | 248.5 | 3.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,328.5 | 2,254.6 | 3.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,641.4 | 1,735.5 | 3.25× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,416.1 | 57,955.7 | 3.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,801.7 | 58,052.2 | 3.25× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,522.7 | 57,886.5 | 3.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,219.9 | 374.6 | 3.26× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,270.2 | 19,425.2 | 3.26× faster |
| operator.matmul | 1,024 elements | 874.9 | 268.5 | 3.26× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,776.8 | 1,158.1 | 3.26× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.8 | 460.7 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,677.9 | 1,740.4 | 3.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,336.0 | 409.3 | 3.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.2 | 372.7 | 3.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,903.0 | 2,723.9 | 3.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,411.8 | 2,267.4 | 3.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,798.7 | 1,773.5 | 3.27× faster |
| diag | 32 elements | 1,527.4 | 467.0 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 601.0 | 183.7 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,293.2 | 700.8 | 3.27× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,802.1 | 53,949.2 | 3.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.8 | 337.7 | 3.28× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,407.0 | 12,309.1 | 3.28× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,071.0 | 2,457.8 | 3.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,830.0 | 557.2 | 3.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,131,934.8 | 952,049.4 | 3.29× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,055.2 | 624.4 | 3.29× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 176,869.9 | 53,718.6 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,419.8 | 1,949.7 | 3.29× faster |
| ix | 3 elements | 1,969.0 | 597.9 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 605.8 | 183.9 | 3.29× faster |
| squared length | 1,024 elements | 771.0 | 234.1 | 3.29× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,553.3 | 774.9 | 3.29× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,546.5 | 772.7 | 3.30× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,546.8 | 772.4 | 3.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 584.7 | 177.2 | 3.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 929.6 | 281.5 | 3.30× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,475.4 | 1,960.0 | 3.30× faster |
| inner | 1,024 elements | 933.8 | 282.6 | 3.30× faster |
| Output reuse: maximum | 8 × 3, float64 | 598.5 | 181.1 | 3.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,030.7 | 12,102.8 | 3.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.4 | 338.1 | 3.31× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,302.6 | 11,882.4 | 3.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 600.4 | 181.4 | 3.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,556.9 | 3,488.6 | 3.31× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,960.0 | 893.5 | 3.31× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,568.4 | 775.0 | 3.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,041.1 | 11,763.6 | 3.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,918.0 | 6,001.1 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,062.1 | 319.7 | 3.32× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,975.1 | 895.5 | 3.32× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,114.8 | 335.4 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,716.0 | 1,117.8 | 3.32× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,065.1 | 621.0 | 3.33× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,729.2 | 13,450.8 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,714.5 | 167,405.3 | 3.33× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,307,920.0 | 393,138.3 | 3.33× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,121.5 | 337.1 | 3.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,633.8 | 2,294.1 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,102.0 | 1,232.4 | 3.33× faster |
| Output reuse: add | 8 × 3, float64 | 585.9 | 176.0 | 3.33× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,645.2 | 793.9 | 3.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,838.7 | 11,955.4 | 3.33× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,061.7 | 167,165.8 | 3.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,594.6 | 2,578.9 | 3.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,799.7 | 539.7 | 3.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,845.2 | 166,967.3 | 3.34× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 371,424.2 | 111,369.0 | 3.34× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,063.1 | 167,019.7 | 3.34× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,198.8 | 166,747.8 | 3.34× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,653.1 | 166,840.3 | 3.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,747.9 | 6,817.6 | 3.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.7 | 336.1 | 3.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,169.3 | 350.3 | 3.34× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,642.5 | 791.6 | 3.34× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,646.2 | 8,579.6 | 3.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.1 | 366.0 | 3.34× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,310.2 | 3,386.9 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,962.2 | 587.4 | 3.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,941.2 | 1,178.4 | 3.34× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 205,055.3 | 61,303.0 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,468.4 | 438.8 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,881.1 | 1,159.7 | 3.35× faster |
| unique: return index | 512 elements | 14,221.5 | 4,248.1 | 3.35× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,349.9 | 12,045.1 | 3.35× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,451.6 | 9,680.2 | 3.35× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,474.4 | 2,229.4 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,257.4 | 1,269.9 | 3.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,265.7 | 377.3 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,309.7 | 5,158.1 | 3.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.2 | 110.0 | 3.36× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,049.2 | 1,205.9 | 3.36× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.4 | 361.6 | 3.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 589.1 | 175.3 | 3.36× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,618.8 | 1,076.6 | 3.36× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,976.1 | 11,891.4 | 3.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 204,431.3 | 60,794.7 | 3.36× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 743.1 | 221.0 | 3.36× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,807.7 | 2,321.5 | 3.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,796.1 | 2,614.6 | 3.36× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,297.7 | 385.7 | 3.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,406.3 | 1,605.5 | 3.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,131.9 | 335.9 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,224.3 | 363.2 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,231.4 | 365.3 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,885.6 | 1,152.5 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,295.1 | 5,125.2 | 3.37× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,848.7 | 2,325.4 | 3.38× faster |
| array equiv | 1,024 elements | 2,065.9 | 611.9 | 3.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,306.0 | 386.8 | 3.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,226.2 | 363.1 | 3.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,271.7 | 376.3 | 3.38× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,979.4 | 6,500.5 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.4 | 364.8 | 3.38× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,528.5 | 2,224.1 | 3.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.5 | 408.0 | 3.39× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,003.3 | 1,182.1 | 3.39× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,923,023.8 | 18,866,925.7 | 3.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.8 | 408.1 | 3.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,145.9 | 337.9 | 3.39× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,934.4 | 6,465.5 | 3.39× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,587.2 | 9,604.8 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,660.7 | 5,794.6 | 3.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 902,395.8 | 265,846.4 | 3.39× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,120.7 | 10,933.4 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,234.2 | 4,479.1 | 3.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,755.0 | 6,394.9 | 3.40× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,075.0 | 11,770.9 | 3.40× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,712.5 | 502.9 | 3.41× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,802.9 | 822.6 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,811.6 | 1,118.5 | 3.41× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,620.4 | 1,062.0 | 3.41× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,693.6 | 2,256.8 | 3.41× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,240.7 | 10,919.9 | 3.41× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,239.4 | 10,917.7 | 3.41× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,126.4 | 2,673.5 | 3.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,750.4 | 6,366.3 | 3.42× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,463.0 | 1,013.3 | 3.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 642.0 | 187.8 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,270.0 | 4,464.4 | 3.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,193.8 | 2,684.0 | 3.43× faster |
| cumsum | 1,024 elements | 4,009.5 | 1,170.4 | 3.43× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,638.2 | 478.2 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,564.2 | 456.3 | 3.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.7 | 389.6 | 3.43× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 375,157.8 | 109,173.0 | 3.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 388.2 | 3.44× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 45,868.3 | 13,340.3 | 3.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,200.8 | 2,675.8 | 3.44× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,833.3 | 823.9 | 3.44× faster |
| squared distance | 1,024 elements | 1,694.5 | 492.6 | 3.44× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,155.0 | 626.0 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,685.8 | 2,231.9 | 3.44× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,231.0 | 1,519.0 | 3.44× faster |
| eye | 2 × 2 | 1,114.9 | 323.7 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,720.0 | 2,241.0 | 3.44× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 761.4 | 221.0 | 3.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,339.9 | 388.8 | 3.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.4 | 409.3 | 3.45× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,550.0 | 449.8 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 606.2 | 175.8 | 3.45× faster |
| ones | 1,024 elements | 1,109.6 | 321.6 | 3.45× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,165.8 | 1,497.1 | 3.45× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,500.0 | 724.0 | 3.45× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,774.5 | 1,093.1 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,140.8 | 330.3 | 3.45× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 45,851.3 | 13,272.0 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,335.7 | 386.2 | 3.46× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,513.3 | 437.2 | 3.46× faster |
| in-place multiply | 1,024 elements | 1,296.5 | 374.5 | 3.46× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,176.3 | 1,494.8 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,938,087.2 | 559,474.2 | 3.46× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,042.8 | 589.6 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 387.8 | 3.47× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,686.6 | 486.5 | 3.47× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,761.0 | 1,084.8 | 3.47× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,640.8 | 473.2 | 3.47× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,900.3 | 13,237.0 | 3.47× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 813.0 | 234.5 | 3.47× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,986.3 | 13,254.7 | 3.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,555.4 | 1,600.9 | 3.47× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,446.9 | 2,720.6 | 3.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,148.9 | 330.8 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,865.2 | 1,112.3 | 3.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 437,153.8 | 125,676.0 | 3.48× faster |
| interp.unordered | 1,024 elements | 61,313.7 | 17,623.2 | 3.48× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,737.2 | 786.7 | 3.48× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,259.3 | 1,511.2 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,559.4 | 1,596.3 | 3.48× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 437,706.2 | 125,668.3 | 3.48× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 46,055.0 | 13,216.7 | 3.48× faster |
| Arguments: searchsorted right | 512 elements | 1,001.6 | 287.4 | 3.49× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 384,470.2 | 110,273.6 | 3.49× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,673.4 | 479.9 | 3.49× faster |
| copy | 1,024 elements | 767.6 | 220.1 | 3.49× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,976.3 | 13,184.3 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,204.2 | 2,638.6 | 3.49× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 26,054.9 | 7,469.2 | 3.49× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 763.9 | 219.0 | 3.49× faster |
| broadcast arrays | 3 elements | 1,225.2 | 351.0 | 3.49× faster |
| Output reuse: add | 32,768 elements, packed float64 | 19,915.7 | 5,704.8 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,356.0 | 388.3 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,062.4 | 304.1 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,142.7 | 327.0 | 3.49× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,221.7 | 2,638.5 | 3.50× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,612.7 | 58,498.3 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,021.3 | 292.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,204.3 | 344.1 | 3.50× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,214.0 | 2,631.9 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,572.8 | 1,591.8 | 3.50× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,162.8 | 1,188.7 | 3.50× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,158.7 | 616.4 | 3.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,184.7 | 338.0 | 3.51× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 441,697.2 | 125,955.7 | 3.51× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,661.8 | 58,358.9 | 3.51× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,205.8 | 1,484.3 | 3.51× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,484.9 | 4,699.5 | 3.51× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 768.5 | 219.0 | 3.51× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 657.4 | 187.3 | 3.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 441,616.6 | 125,728.2 | 3.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,189.3 | 338.4 | 3.51× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,100.3 | 1,450.5 | 3.52× faster |
| mod | 1,024 elements | 8,084.7 | 2,298.1 | 3.52× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,984.1 | 563.1 | 3.52× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,720,842.7 | 488,347.7 | 3.52× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,113.7 | 10,532.0 | 3.52× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 772.4 | 219.1 | 3.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.5 | 326.0 | 3.53× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,062.4 | 58,691.8 | 3.53× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,768.1 | 784.3 | 3.53× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 387,074.6 | 109,671.6 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,790.8 | 1,073.8 | 3.53× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 45,323.3 | 12,837.2 | 3.53× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,882.1 | 1,948.5 | 3.53× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 302,720.4 | 85,691.2 | 3.53× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 38,398.7 | 10,869.0 | 3.53× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 295,369.4 | 83,557.6 | 3.53× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 36,820.6 | 10,411.5 | 3.54× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,565.2 | 724.9 | 3.54× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 36,785.0 | 10,394.4 | 3.54× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,215.9 | 626.1 | 3.54× faster |
| matmul | 1,024 elements | 901.8 | 254.7 | 3.54× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,990,704.8 | 562,215.0 | 3.54× faster |
| full | 1,024 elements | 1,052.9 | 297.3 | 3.54× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,783.9 | 785.9 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,925.1 | 1,954.8 | 3.54× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 38,384.3 | 10,831.4 | 3.54× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,498.4 | 422.6 | 3.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,878.1 | 1,092.1 | 3.55× faster |
| positive | 1,024 elements | 840.0 | 236.5 | 3.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,207.6 | 339.7 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 874.6 | 246.0 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,014.6 | 285.4 | 3.56× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,611.1 | 1,015.3 | 3.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 328.6 | 3.56× faster |
| Output reuse: equal | 8 × 3, float64 | 596.7 | 167.7 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 905.9 | 254.3 | 3.56× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,800.9 | 786.2 | 3.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 597.9 | 167.8 | 3.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,172.4 | 329.0 | 3.56× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,101.4 | 589.5 | 3.56× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,506.9 | 57,358.9 | 3.57× faster |
| Output reuse: not equal | 8 × 3, float64 | 598.5 | 167.8 | 3.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,198.6 | 335.9 | 3.57× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,688,422.6 | 472,739.6 | 3.57× faster |
| Array method: max | 3 elements | 580.4 | 162.2 | 3.58× faster |
| rollaxis | 16 × 64 | 667.7 | 186.6 | 3.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,643.7 | 57,164.6 | 3.58× faster |
| rollaxis | 1 × 3 | 657.2 | 183.6 | 3.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,761.2 | 5,238.5 | 3.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,217.7 | 339.9 | 3.58× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,206.0 | 336.5 | 3.58× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,970.3 | 549.6 | 3.59× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,989.5 | 554.9 | 3.59× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 708.8 | 197.7 | 3.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,381.1 | 1,500.6 | 3.59× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 300,320.0 | 83,736.6 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,202.8 | 335.3 | 3.59× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,736.7 | 762.9 | 3.59× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,031.9 | 1,123.7 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,672.6 | 1,580.4 | 3.59× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 47,967.0 | 13,357.6 | 3.59× faster |
| broadcast arrays | 1,024 elements | 1,270.6 | 353.8 | 3.59× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 48,156.0 | 13,403.7 | 3.59× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,591.4 | 999.1 | 3.59× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,989.9 | 553.4 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,036.7 | 288.1 | 3.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,883.6 | 6,357.1 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 601.1 | 166.8 | 3.60× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,649.4 | 457.6 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 935.8 | 259.5 | 3.61× faster |
| Array method: min | 3 elements | 585.9 | 162.4 | 3.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,203.1 | 1,165.0 | 3.61× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,691.3 | 468.7 | 3.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.5 | 336.0 | 3.61× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 299,251.6 | 82,862.2 | 3.61× faster |
| Output reuse: greater | 8 × 3, float64 | 603.7 | 167.1 | 3.61× faster |
| int64 | scalar 3 | 297.9 | 82.4 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 942.7 | 260.8 | 3.61× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,842.6 | 786.3 | 3.62× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 806.5 | 223.1 | 3.62× faster |
| remainder | 1,024 elements | 8,292.4 | 2,293.2 | 3.62× faster |
| Output reuse: greater equal | 8 × 3, float64 | 606.9 | 167.7 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,629.8 | 1,002.7 | 3.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 23,013.2 | 6,356.8 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,902.5 | 1,906.6 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,047.3 | 289.2 | 3.62× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,604.8 | 3,203.3 | 3.62× faster |
| Array method: sum | 3 elements | 574.6 | 158.5 | 3.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,281.5 | 7,801.9 | 3.62× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,654.3 | 456.0 | 3.63× faster |
| Array method: all | 1,024 elements | 1,361.8 | 375.3 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,735.7 | 1,029.5 | 3.63× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,767.2 | 762.5 | 3.63× faster |
| integer true divide | 1,024 elements, int64 | 2,435.4 | 670.8 | 3.63× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 387,431.6 | 106,690.4 | 3.63× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,154.3 | 593.2 | 3.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,780.5 | 1,040.5 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,513.0 | 1,517.0 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,045.4 | 287.5 | 3.64× faster |
| Arguments: ones dtype | 8 × 3, int64 | 874.7 | 240.6 | 3.64× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 630,429.2 | 173,369.8 | 3.64× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,330.8 | 10,262.7 | 3.64× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,150.8 | 10,211.3 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,288.5 | 903.5 | 3.64× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,762.7 | 759.0 | 3.64× faster |
| eye | 32 × 32 | 1,551.8 | 426.0 | 3.64× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,756.8 | 756.5 | 3.64× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,845.1 | 780.3 | 3.65× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,969.4 | 540.0 | 3.65× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,349.9 | 1,466.1 | 3.65× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,002.3 | 1,918.3 | 3.65× faster |
| vstack | 1,024 elements | 2,580.9 | 706.8 | 3.65× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,495.0 | 409.4 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,052.7 | 288.2 | 3.65× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 209,635.1 | 57,393.1 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 898.0 | 245.8 | 3.65× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,258.5 | 10,194.9 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 905.1 | 247.6 | 3.66× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,773.3 | 758.4 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 902.3 | 246.5 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,715.0 | 1,834.2 | 3.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.8 | 328.4 | 3.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.6 | 329.4 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,053.1 | 287.5 | 3.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,994.3 | 24,832.7 | 3.66× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 810.6 | 221.2 | 3.66× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,231.2 | 10,158.6 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 926.7 | 252.8 | 3.66× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 36,912.8 | 10,069.6 | 3.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.1 | 355.7 | 3.67× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,842.9 | 775.4 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,723.9 | 1,833.8 | 3.67× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 878.8 | 239.7 | 3.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,104.0 | 3,300.0 | 3.67× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,569.7 | 973.2 | 3.67× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,345.2 | 1,457.1 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,441.8 | 4,208.2 | 3.67× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 36,988.3 | 10,077.1 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,058.0 | 1,377.9 | 3.67× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,562.2 | 54,622.6 | 3.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,256.3 | 342.1 | 3.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,835.2 | 54,422.1 | 3.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,802.3 | 1,034.3 | 3.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.5 | 329.3 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 901.8 | 245.3 | 3.68× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,551.0 | 693.7 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,297.9 | 352.8 | 3.68× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,781.3 | 756.1 | 3.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,487.4 | 24,597.3 | 3.68× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.2 | 326.2 | 3.68× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,521.0 | 3,131.1 | 3.68× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 625,266.6 | 169,899.6 | 3.68× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,967.5 | 534.6 | 3.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.9 | 330.1 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,130.2 | 306.9 | 3.68× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,642.7 | 24,605.0 | 3.68× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,399.4 | 6,349.9 | 3.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,903.6 | 516.6 | 3.69× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,412.0 | 383.0 | 3.69× faster |
| full like | 1,024 elements | 1,276.6 | 346.3 | 3.69× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,302.3 | 24,478.6 | 3.69× faster |
| integer divide | 1,024 elements, int64 | 2,477.7 | 671.6 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,160.3 | 314.2 | 3.69× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,402.1 | 105,942.1 | 3.69× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,929.5 | 11,340.7 | 3.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.1 | 326.7 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,057.2 | 285.9 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 902.9 | 244.1 | 3.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,379.6 | 1,453.8 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.8 | 352.2 | 3.70× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,401.3 | 378.5 | 3.70× faster |
| Contour: column slice add | 40 × 2, float64 | 966.5 | 261.0 | 3.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,168.0 | 1,395.6 | 3.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 730.3 | 197.1 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 920.4 | 248.3 | 3.71× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,011,066.0 | 272,413.0 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.3 | 353.2 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,041.6 | 280.5 | 3.71× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,580.3 | 10,381.3 | 3.72× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,104.9 | 16,153.4 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,040.0 | 279.3 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,120.8 | 301.0 | 3.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,461.9 | 1,197.6 | 3.73× faster |
| ptp | 1,024 elements | 2,667.0 | 715.8 | 3.73× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,111.5 | 566.7 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,582.5 | 1,766.5 | 3.73× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,619.4 | 39,317.3 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 5,054.5 | 1,355.3 | 3.73× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,337.6 | 1,429.7 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 932.1 | 249.6 | 3.73× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,076.4 | 2,430.5 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 937.0 | 250.6 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 924.7 | 247.3 | 3.74× faster |
| Arguments: searchsorted right | 8 elements | 927.2 | 248.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,114.8 | 298.2 | 3.74× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,347.7 | 10,254.9 | 3.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,456.8 | 1,191.8 | 3.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,603.4 | 1,765.0 | 3.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,279.8 | 1,143.2 | 3.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,825.3 | 38,941.4 | 3.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,818.7 | 38,927.3 | 3.75× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,724,548.3 | 460,255.3 | 3.75× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 576,142.4 | 153,631.8 | 3.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,177.5 | 1,380.5 | 3.75× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 400,160.0 | 106,689.9 | 3.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,474.9 | 659.5 | 3.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 602,033.2 | 160,412.8 | 3.75× faster |
| copysign | 1,024 elements | 1,326.0 | 353.2 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 740.3 | 197.1 | 3.76× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,908.4 | 774.1 | 3.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 580,889.4 | 154,600.2 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.8 | 353.0 | 3.76× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,530.1 | 939.1 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,147.2 | 1,369.0 | 3.76× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 34,001.9 | 9,041.7 | 3.76× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,049.4 | 544.9 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,564.1 | 947.7 | 3.76× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,944.1 | 781.9 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,290.8 | 1,138.8 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,449.2 | 1,444.5 | 3.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,174.0 | 13,299.4 | 3.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 747.0 | 197.9 | 3.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,994.7 | 38,931.3 | 3.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,877.1 | 7,643.9 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,749.0 | 1,256.9 | 3.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 5,067.9 | 1,341.3 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,897.8 | 4,470.5 | 3.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,057.0 | 24,075.3 | 3.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,778.3 | 6,550.3 | 3.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,296.5 | 342.7 | 3.78× faster |
| diff | 3 elements | 1,862.2 | 492.1 | 3.78× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,462.3 | 386.3 | 3.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,393.2 | 1,424.4 | 3.79× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,323.7 | 13,289.0 | 3.79× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,829.6 | 13,422.4 | 3.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 677.3 | 178.8 | 3.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 904.3 | 238.8 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 940.1 | 248.2 | 3.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 582,729.4 | 153,800.0 | 3.79× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,700.3 | 1,768.0 | 3.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,162.6 | 1,361.8 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,723.1 | 1,245.4 | 3.79× faster |
| intp | scalar 1,024 | 313.6 | 82.7 | 3.79× faster |
| flatnonzero | 3 elements | 1,040.9 | 274.5 | 3.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 5,056.0 | 1,333.0 | 3.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,710.7 | 1,768.9 | 3.79× faster |
| int64 | scalar 1,024 | 314.3 | 82.8 | 3.79× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,661.9 | 3,335.9 | 3.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,358.0 | 16,165.1 | 3.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,451.3 | 23,829.7 | 3.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 401,893.8 | 105,847.9 | 3.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.4 | 350.2 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,680.1 | 1,231.9 | 3.80× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,934.7 | 771.5 | 3.80× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,511.1 | 12,746.0 | 3.81× faster |
| Arguments: full dtype | 8 × 3, int64 | 943.3 | 247.8 | 3.81× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 630,108.4 | 165,491.2 | 3.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,522.1 | 924.9 | 3.81× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,778,846.0 | 467,026.4 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 754.3 | 198.0 | 3.81× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,952.5 | 2,087.4 | 3.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,640.0 | 23,790.6 | 3.81× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,956.6 | 775.9 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,508.4 | 1,970.0 | 3.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,530.3 | 23,743.1 | 3.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 677.9 | 177.8 | 3.81× faster |
| round | 1,024 elements | 1,312.8 | 344.0 | 3.82× faster |
| Output reuse: right shift | 8 × 3, int64 | 678.3 | 177.7 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 951.0 | 249.0 | 3.82× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,950.4 | 772.4 | 3.82× faster |
| Output reuse: all | 512 × 3, float64 | 8,758.6 | 2,289.6 | 3.83× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,411.7 | 368.6 | 3.83× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 185,465.9 | 48,407.8 | 3.83× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,556.2 | 1,972.1 | 3.83× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 592,845.0 | 154,584.0 | 3.84× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,975.5 | 775.8 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,212.5 | 1,359.1 | 3.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,647.0 | 1,733.0 | 3.84× faster |
| Output reuse: left shift | 8 × 3, int64 | 682.0 | 177.7 | 3.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 756.1 | 197.0 | 3.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,150.3 | 1,341.9 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,168.6 | 1,345.6 | 3.84× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 687.8 | 179.1 | 3.84× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 613,677.8 | 159,704.4 | 3.84× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 750,202.4 | 195,150.8 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,272.0 | 1,371.0 | 3.85× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,979.0 | 3,893.2 | 3.85× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,629.3 | 10,035.9 | 3.85× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,260.8 | 1,626.3 | 3.85× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,463.3 | 379.6 | 3.85× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,104.1 | 805.3 | 3.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,785.7 | 3,576.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 968.0 | 251.0 | 3.86× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,029.4 | 7,783.4 | 3.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,944.0 | 763.0 | 3.86× faster |
| intp | scalar 3 | 313.6 | 81.2 | 3.86× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,487.1 | 384.9 | 3.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,683.2 | 1,988.5 | 3.86× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,278.0 | 847.5 | 3.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,171.6 | 1,336.2 | 3.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,625.2 | 4,291.2 | 3.87× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,734.3 | 9,987.0 | 3.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,038.0 | 6,452.6 | 3.88× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,100.2 | 798.6 | 3.88× faster |
| array equal | 3 elements | 1,339.7 | 345.0 | 3.88× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,172.6 | 2,101.8 | 3.89× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,871,924.2 | 481,320.0 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,603.6 | 926.5 | 3.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,664.7 | 1,713.4 | 3.89× faster |
| Contour: multiply row | 32 × 3, float64 | 1,196.9 | 307.5 | 3.89× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,714.0 | 1,721.5 | 3.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,567.2 | 1,938.9 | 3.90× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,719.7 | 1,977.2 | 3.90× faster |
| floor divide | 1,024 elements | 9,060.5 | 2,319.0 | 3.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,009.6 | 1,026.2 | 3.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,544.0 | 6,535.6 | 3.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,702.4 | 1,714.6 | 3.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,406.3 | 5,219.3 | 3.91× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,632.3 | 9,870.3 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,263.5 | 1,344.5 | 3.91× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,000.2 | 1,021.1 | 3.92× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,788.0 | 966.9 | 3.92× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 518,796.2 | 132,420.9 | 3.92× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,628.7 | 9,859.0 | 3.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,248.8 | 829.1 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,530.0 | 1,921.0 | 3.92× faster |
| Contour: multiply row | 31 × 3, float64 | 1,202.4 | 306.7 | 3.92× faster |
| Output reuse: round | 8 × 3, float64 | 932.1 | 237.8 | 3.92× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,884,812.0 | 480,541.0 | 3.92× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,801.3 | 15,485.0 | 3.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,944.3 | 5,079.0 | 3.93× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 186,130.6 | 47,399.1 | 3.93× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,427.8 | 78,792.6 | 3.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,055.0 | 5,106.4 | 3.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,862.0 | 2,000.5 | 3.93× faster |
| 2D vector cross product | pre-existing rows | 444.3 | 113.0 | 3.93× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,321.0 | 844.6 | 3.93× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,451.1 | 95,450.0 | 3.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,486.0 | 1,902.7 | 3.93× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,046.7 | 774.3 | 3.93× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,640.0 | 2,955.8 | 3.94× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,643.3 | 95,385.8 | 3.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,359.0 | 2,120.6 | 3.94× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,825.7 | 16,191.1 | 3.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,077.2 | 131,930.7 | 3.94× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,494.6 | 16,106.8 | 3.94× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,161.3 | 1,562.5 | 3.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,117.0 | 15,498.2 | 3.94× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,094.0 | 277.4 | 3.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,547.0 | 6,473.9 | 3.95× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 32,108.1 | 8,134.3 | 3.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,324.3 | 1,094.9 | 3.95× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,083.5 | 527.5 | 3.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,594.7 | 131,756.1 | 3.95× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,887.7 | 132,763.5 | 3.95× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,140.6 | 288.3 | 3.96× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,013.2 | 1,014.5 | 3.96× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,307.6 | 835.4 | 3.96× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,434.4 | 362.2 | 3.96× faster |
| Contour: assign row | 40 × 2, float64 | 280.4 | 70.8 | 3.96× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,435.5 | 362.3 | 3.96× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,780.1 | 8,007.4 | 3.97× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,759.1 | 1,199.1 | 3.97× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,557.7 | 7,948.3 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,532.8 | 131,793.7 | 3.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,875.9 | 1,227.0 | 3.97× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,685.0 | 7,962.6 | 3.98× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,311.6 | 832.0 | 3.98× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,193.5 | 299.6 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,957.6 | 22,820.0 | 3.99× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 313,460.0 | 78,626.0 | 3.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 710.6 | 178.1 | 3.99× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,848.5 | 1,214.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,063.5 | 766.5 | 4.00× faster |
| diff | 1,024 elements | 2,497.9 | 624.9 | 4.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,301.7 | 22,591.0 | 4.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,512.0 | 22,637.7 | 4.00× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,789.2 | 77,467.4 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 723.3 | 180.8 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,160.9 | 789.4 | 4.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,657.1 | 1,911.9 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 743.9 | 185.7 | 4.01× faster |
| stack | 1,024 elements | 2,718.1 | 677.8 | 4.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,192.7 | 1,045.2 | 4.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,664.9 | 3,157.1 | 4.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,654.5 | 5,397.0 | 4.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,422.6 | 6,583.4 | 4.01× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,079.8 | 767.3 | 4.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,109.9 | 5,002.9 | 4.02× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 527,249.9 | 131,166.7 | 4.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,652.7 | 22,551.4 | 4.02× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,579.5 | 3,377.4 | 4.02× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,063.0 | 1,010.5 | 4.02× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,283.4 | 77,161.4 | 4.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 32,007.3 | 7,958.0 | 4.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,807.9 | 3,184.1 | 4.02× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,752,798.2 | 1,181,338.2 | 4.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,684.2 | 3,151.3 | 4.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,261.7 | 1,554.8 | 4.03× faster |
| argmax | 1,024 elements | 1,211.9 | 300.9 | 4.03× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,793,827.6 | 1,189,874.2 | 4.03× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,587.2 | 641.6 | 4.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,610.4 | 7,834.4 | 4.03× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,110.1 | 8,204.2 | 4.04× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,374.7 | 340.6 | 4.04× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,533.1 | 7,810.6 | 4.04× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,309.9 | 8,248.7 | 4.04× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,053.4 | 94,606.2 | 4.04× faster |
| Arguments: interp period | 512 elements | 17,821.0 | 4,412.2 | 4.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 13,108.7 | 3,245.2 | 4.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,668.9 | 94,715.7 | 4.04× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,287.9 | 5,514.3 | 4.04× faster |
| Contour: multiply row | 40 × 2, float64 | 1,221.4 | 302.1 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,663.4 | 904.8 | 4.05× faster |
| Contour: multiply row | 36 × 2, float64 | 1,214.6 | 299.9 | 4.05× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,210.0 | 4,742.4 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 723.0 | 178.5 | 4.05× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,095.3 | 4,958.3 | 4.05× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,033.5 | 1,982.0 | 4.05× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,427,457.7 | 351,994.7 | 4.06× faster |
| Arguments: index range | 512 × 3, float64 | 29,440.4 | 7,258.8 | 4.06× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,950.3 | 22,411.3 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,429.5 | 2,077.0 | 4.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,533.4 | 5,058.0 | 4.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,442.4 | 22,275.0 | 4.06× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,770.8 | 7,813.2 | 4.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,775.0 | 928.2 | 4.07× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,402.0 | 22,218.6 | 4.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,086.2 | 1,003.4 | 4.07× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,280.1 | 559.2 | 4.08× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,079.4 | 1,981.3 | 4.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,785.7 | 3,131.6 | 4.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,299.4 | 1,052.2 | 4.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,780.1 | 925.0 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,171.0 | 1,020.0 | 4.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,817.6 | 1,177.1 | 4.09× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,589.0 | 22,127.0 | 4.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,136.3 | 765.6 | 4.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,101.4 | 3,198.2 | 4.10× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,328,030.8 | 568,240.8 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 733.5 | 178.9 | 4.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,735.0 | 3,104.9 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 735.7 | 179.4 | 4.10× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,392.5 | 827.0 | 4.10× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,256.1 | 7,375.3 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,302.5 | 5,436.0 | 4.10× faster |
| operator.divmod | 1,024 elements | 10,206.0 | 2,486.3 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,788.5 | 922.8 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,492.5 | 1,337.5 | 4.11× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,090.3 | 1,238.9 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,230.4 | 1,516.1 | 4.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,315.2 | 1,049.7 | 4.11× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,453.3 | 7,889.3 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 764.8 | 185.9 | 4.11× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,920.8 | 3,139.1 | 4.12× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,840.0 | 2,389.4 | 4.12× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,988,933.0 | 968,506.4 | 4.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,696.8 | 897.4 | 4.12× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 519,913.3 | 126,201.6 | 4.12× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,588.0 | 6,210.5 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 753.8 | 182.9 | 4.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,201.3 | 776.4 | 4.12× faster |
| Contour: multiply row | 48 × 2, float64 | 1,275.2 | 309.3 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 757.2 | 183.5 | 4.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,246.2 | 1,028.8 | 4.13× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,336.3 | 323.7 | 4.13× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,903.2 | 1,914.0 | 4.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,219.9 | 1,021.9 | 4.13× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,977,338.2 | 962,838.8 | 4.13× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,841,676.8 | 445,744.0 | 4.13× faster |
| logical and | 1,024 elements | 1,643.0 | 397.6 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,148.5 | 277.8 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,242.9 | 5,380.0 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,886.9 | 3,115.7 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 728.8 | 176.2 | 4.14× faster |
| Contour: multiply row | 47 × 2, float64 | 1,272.8 | 307.6 | 4.14× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,119.6 | 1,237.1 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 759.0 | 183.4 | 4.14× faster |
| repeat | 3 elements | 903.3 | 218.1 | 4.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,496.9 | 1,085.0 | 4.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,409.0 | 581.2 | 4.14× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,077.7 | 3,154.8 | 4.15× faster |
| in-place left shift | 1,024 elements | 1,163.6 | 280.6 | 4.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 523,776.1 | 126,157.3 | 4.15× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,439.3 | 587.5 | 4.15× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,140.1 | 1,237.6 | 4.15× faster |
| ptp | 3 elements | 2,220.7 | 534.7 | 4.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,181.5 | 525.2 | 4.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,901.1 | 1,179.6 | 4.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,999.8 | 4,569.4 | 4.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.6 | 880.4 | 4.16× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 158,926.6 | 38,201.7 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,186.5 | 1,005.5 | 4.16× faster |
| logical xor | 1,024 elements | 1,625.2 | 389.9 | 4.17× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,448,173.6 | 347,393.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,644.9 | 1,354.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,735.5 | 4,253.4 | 4.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 561,333.8 | 134,604.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,921.0 | 460.6 | 4.17× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,793.4 | 669.6 | 4.17× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 41,149.6 | 9,859.3 | 4.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,319.6 | 1,034.7 | 4.17× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,708.6 | 1,846.5 | 4.17× faster |
| vecdot | 3 elements | 772.5 | 185.0 | 4.18× faster |
| integer divmod | 1,024 elements, int64 | 10,133.3 | 2,425.3 | 4.18× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,672.4 | 639.3 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,178.1 | 281.8 | 4.18× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,370,731.2 | 567,086.6 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,803.4 | 4,257.0 | 4.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,062.0 | 11,966.0 | 4.18× faster |
| identity | 2 × 2 | 1,483.6 | 354.3 | 4.19× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,880,764.6 | 448,731.4 | 4.19× faster |
| 2D vector addition | existing row, tuple as left operand | 730.0 | 174.1 | 4.19× faster |
| 3D vector addition | existing row, tuple as left operand | 763.6 | 182.1 | 4.19× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,305.2 | 788.1 | 4.19× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 580,419.3 | 138,391.0 | 4.19× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 41,086.3 | 9,787.7 | 4.20× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,757.5 | 1,847.3 | 4.20× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,262.6 | 9,823.0 | 4.20× faster |
| round | 3 elements | 930.4 | 221.4 | 4.20× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,429.0 | 9,857.3 | 4.20× faster |
| Array protocol: iter | 3 int64 elements | 571.9 | 136.0 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,363.4 | 799.3 | 4.21× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,676.5 | 1,111.3 | 4.21× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,235.3 | 7,893.9 | 4.21× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,651.1 | 3,004.8 | 4.21× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,437.5 | 816.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 775.3 | 183.9 | 4.21× faster |
| logical or | 1,024 elements | 1,657.2 | 393.2 | 4.21× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,584.0 | 2,985.4 | 4.22× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 579,785.0 | 137,398.0 | 4.22× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,998.3 | 3,079.7 | 4.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,416.2 | 809.2 | 4.22× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,002.3 | 947.7 | 4.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,686.5 | 1,109.6 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 776.2 | 183.7 | 4.23× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,302.2 | 1,491.0 | 4.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,458.1 | 1,053.9 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 986.3 | 232.8 | 4.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,764.4 | 1,122.0 | 4.25× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,071.2 | 1,899.1 | 4.25× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 556,924.4 | 130,911.2 | 4.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 13,024.6 | 3,061.5 | 4.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,726.1 | 2,990.3 | 4.26× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,667.2 | 861.7 | 4.26× faster |
| in-place right shift | 1,024 elements | 1,344.9 | 316.0 | 4.26× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,583.5 | 2,955.6 | 4.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,473.2 | 345.9 | 4.26× faster |
| array equiv | 3 elements | 1,662.2 | 390.2 | 4.26× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,625.0 | 9,531.6 | 4.26× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,790,376.2 | 1,123,090.6 | 4.27× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,594.6 | 9,516.7 | 4.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,747.6 | 1,112.4 | 4.27× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,011.9 | 1,173.7 | 4.27× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,063.2 | 1,887.4 | 4.27× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,132.6 | 1,435.1 | 4.27× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,077.9 | 954.0 | 4.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,311.4 | 773.9 | 4.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,346.0 | 1,949.1 | 4.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,527.1 | 4,558.6 | 4.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,479.3 | 811.1 | 4.29× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,409.8 | 328.5 | 4.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,197.9 | 4,939.5 | 4.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,237.1 | 5,413.0 | 4.29× faster |
| identity | 32 × 32 | 1,993.1 | 463.8 | 4.30× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,895.1 | 7,419.2 | 4.30× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 573,193.4 | 133,326.2 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 740.1 | 172.1 | 4.30× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,055.3 | 1,175.3 | 4.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,449.8 | 7,308.4 | 4.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,374.1 | 7,286.9 | 4.31× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,642.1 | 613.4 | 4.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,527.0 | 7,314.5 | 4.31× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,810.9 | 2,971.0 | 4.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,746.6 | 2,954.6 | 4.31× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,068.2 | 1,174.5 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,961.5 | 917.6 | 4.32× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,585.8 | 830.6 | 4.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 592,440.8 | 137,190.4 | 4.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,856.8 | 62,713.2 | 4.32× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,776.5 | 62,919.3 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,289.3 | 529.9 | 4.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,980.4 | 62,690.0 | 4.32× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,082.1 | 62,686.7 | 4.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,225.1 | 2,132.4 | 4.33× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,790.4 | 62,582.4 | 4.33× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,068.1 | 62,641.6 | 4.33× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,556.8 | 821.7 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,362.0 | 4,930.4 | 4.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,997.5 | 5,761.5 | 4.34× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,490.9 | 574.0 | 4.34× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,830.2 | 1,113.1 | 4.34× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,312.3 | 1,454.6 | 4.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,370.4 | 2,389.2 | 4.34× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,846,900.8 | 1,114,340.4 | 4.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,787.7 | 2,019.8 | 4.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,651.3 | 1,758.1 | 4.35× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,171.7 | 4,405.0 | 4.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,601.9 | 827.5 | 4.35× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,081.1 | 1,626.2 | 4.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,602.4 | 827.1 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,723.6 | 4,984.6 | 4.36× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,800.4 | 871.7 | 4.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,847.9 | 1,111.9 | 4.36× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,237.7 | 4,411.7 | 4.36× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,202.1 | 1,879.7 | 4.36× faster |
| full like | 3 elements | 950.7 | 217.7 | 4.37× faster |
| moveaxis | 1 × 3 | 2,213.5 | 506.8 | 4.37× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,958.4 | 80,108.9 | 4.37× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,115.7 | 1,628.4 | 4.37× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,787.6 | 866.6 | 4.37× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,978.9 | 1,822.8 | 4.38× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,514.9 | 79,833.6 | 4.38× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,933.7 | 1,811.8 | 4.38× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,317.1 | 529.1 | 4.38× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,921.8 | 1,806.4 | 4.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,985.5 | 908.0 | 4.39× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,545.0 | 9,688.0 | 4.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,795.4 | 7,239.8 | 4.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,636.0 | 827.7 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,096.0 | 932.4 | 4.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,502.5 | 7,170.3 | 4.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,424.5 | 779.1 | 4.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,236.3 | 3,919.4 | 4.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,233.6 | 961.5 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,412.5 | 4,860.0 | 4.41× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 71,340.7 | 16,176.0 | 4.41× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,729.4 | 9,688.0 | 4.41× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,544.0 | 803.3 | 4.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,372.1 | 7,110.2 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,063.0 | 919.6 | 4.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,011.4 | 907.6 | 4.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,464.3 | 783.2 | 4.42× faster |
| unique: return counts | 512 elements | 12,731.2 | 2,875.4 | 4.43× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,736.8 | 1,295.6 | 4.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,521.0 | 7,117.6 | 4.43× faster |
| column stack | 3 elements | 1,683.8 | 380.1 | 4.43× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 55,622.6 | 12,554.2 | 4.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,449.6 | 778.5 | 4.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,022.3 | 907.5 | 4.43× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,916.4 | 12,606.8 | 4.44× faster |
| integer mod | 1,024 elements, int64 | 8,487.8 | 1,910.9 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,987.2 | 2,022.7 | 4.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,476.6 | 782.4 | 4.44× faster |
| ones like | 1,024 elements | 1,414.0 | 318.1 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,343.9 | 78,592.3 | 4.45× faster |
| integer remainder | 1,024 elements, int64 | 8,502.1 | 1,911.8 | 4.45× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,782.7 | 1,749.8 | 4.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,119.9 | 476.3 | 4.45× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,025.4 | 455.1 | 4.45× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,245.7 | 728.9 | 4.45× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,480.2 | 78,459.9 | 4.45× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,661.8 | 71,405.8 | 4.46× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,075.6 | 1,808.5 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,614.5 | 1,929.0 | 4.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,200.3 | 1,163.8 | 4.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,433.5 | 320.6 | 4.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,501.0 | 1,900.9 | 4.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,841.4 | 1,751.6 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,589.0 | 2,140.1 | 4.48× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,774.3 | 1,733.7 | 4.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,528.3 | 16,171.3 | 4.49× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 14,262.4 | 3,176.3 | 4.49× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 320,213.2 | 71,272.0 | 4.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,061.5 | 903.6 | 4.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,266.8 | 1,394.0 | 4.50× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,028.9 | 2,006.7 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,906.5 | 6,421.6 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,281.4 | 951.0 | 4.50× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,369.1 | 303.9 | 4.51× faster |
| in-place bitwise xor | 1,024 elements | 1,160.4 | 257.5 | 4.51× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,672.6 | 2,812.1 | 4.51× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,535.8 | 783.4 | 4.51× faster |
| in-place bitwise or | 1,024 elements | 1,143.5 | 253.1 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,893.1 | 3,734.2 | 4.52× faster |
| around | 1,024 elements | 1,450.3 | 319.9 | 4.53× faster |
| Output reuse: stack | 512 × 3, float64 | 7,199.2 | 1,586.9 | 4.54× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,150.9 | 1,355.1 | 4.54× faster |
| in-place subtract | 1,024 elements | 1,148.6 | 253.0 | 4.54× faster |
| Output reuse: any | 512 × 3, float64 | 8,043.2 | 1,770.9 | 4.54× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,046.6 | 9,475.4 | 4.54× faster |
| in-place add | 1,024 elements | 1,168.9 | 257.0 | 4.55× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,714.6 | 6,087.4 | 4.55× faster |
| in-place bitwise and | 1,024 elements | 1,150.1 | 252.5 | 4.55× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,491,656.4 | 546,695.6 | 4.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,024.9 | 882.9 | 4.56× faster |
| argsort | 3 elements, non-monotonic | 1,235.2 | 270.7 | 4.56× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,863.6 | 1,283.6 | 4.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,106.0 | 897.9 | 4.57× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,395.5 | 305.0 | 4.58× faster |
| around | 3 elements | 1,008.5 | 220.3 | 4.58× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,410.0 | 307.6 | 4.58× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,765.3 | 1,257.0 | 4.59× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,182.5 | 3,739.5 | 4.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,113.4 | 4,373.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,334.1 | 940.9 | 4.61× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,375.2 | 297.4 | 4.62× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,283.5 | 6,971.1 | 4.63× faster |
| moveaxis | 16 × 64 | 2,231.4 | 481.7 | 4.63× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,402.1 | 733.9 | 4.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,787.1 | 3,836.4 | 4.64× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 7,002.0 | 1,509.6 | 4.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,443.7 | 526.9 | 4.64× faster |
| coplanar: integer points | 10,000 elements | 125,889.2 | 27,140.7 | 4.64× faster |
| full | 3 elements | 724.5 | 156.0 | 4.64× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,313.7 | 6,956.2 | 4.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,651.8 | 786.0 | 4.65× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 203,708.6 | 43,820.0 | 4.65× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 204,197.4 | 43,883.4 | 4.65× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,148.1 | 1,965.7 | 4.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,503.6 | 752.5 | 4.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,379.2 | 1,155.2 | 4.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,297.7 | 1,352.4 | 4.66× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 732,529.4 | 157,262.8 | 4.66× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,105,774.0 | 237,368.2 | 4.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,819.4 | 2,965.9 | 4.66× faster |
| unravel index | 1,024 elements | 15,606.4 | 3,348.6 | 4.66× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,620.5 | 776.6 | 4.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,014.3 | 1,933.2 | 4.66× faster |
| distance | 1,024 elements | 2,511.0 | 538.5 | 4.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,109.1 | 1,309.9 | 4.66× faster |
| zeros like: dtype=bool | 8 elements | 1,015.0 | 217.5 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,857.6 | 3,170.0 | 4.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,626.7 | 773.7 | 4.69× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,714.0 | 23,816.6 | 4.69× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,516,410.8 | 962,455.8 | 4.69× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,410.6 | 300.6 | 4.69× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 111,586.0 | 23,762.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 1,019.9 | 216.8 | 4.70× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 589,312.7 | 125,229.7 | 4.71× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,122.7 | 1,512.8 | 4.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,919.0 | 831.9 | 4.71× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,079.6 | 1,714.0 | 4.71× faster |
| integer floor divide | 1,024 elements, int64 | 8,354.3 | 1,771.8 | 4.72× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,573.9 | 38,908.3 | 4.72× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,777.0 | 588.4 | 4.72× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,432.5 | 303.5 | 4.72× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,131.7 | 1,298.8 | 4.72× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,117.9 | 1,294.9 | 4.72× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,469.7 | 16,183.8 | 4.73× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,837.4 | 8,217.8 | 4.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,630.1 | 556.5 | 4.73× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,509,473.6 | 953,920.4 | 4.73× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,600.8 | 2,876.9 | 4.73× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,878.0 | 5,261.5 | 4.73× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,981.5 | 1,476.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,929.9 | 3,152.3 | 4.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,575.8 | 754.9 | 4.74× faster |
| linalg.norm | 1,024 elements | 1,250.9 | 263.9 | 4.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 5,058.1 | 1,066.2 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,960.3 | 1,255.6 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 1,085.0 | 228.5 | 4.75× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 39,043.1 | 8,216.8 | 4.75× faster |
| take | 3 elements | 947.3 | 199.0 | 4.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,556.0 | 536.9 | 4.76× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,312.9 | 7,414.7 | 4.76× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,950.0 | 1,247.4 | 4.77× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 184,091.3 | 38,592.1 | 4.77× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 14,225.5 | 2,979.7 | 4.77× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 30,747.6 | 6,439.2 | 4.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,147.3 | 1,077.1 | 4.78× faster |
| operator.floordiv | 1,024 elements | 8,376.1 | 1,752.1 | 4.78× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,448.9 | 302.9 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,669.1 | 557.4 | 4.79× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,355,007.0 | 491,567.0 | 4.79× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,635.3 | 6,389.4 | 4.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,879.2 | 391.7 | 4.80× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,499.7 | 16,150.8 | 4.80× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,086.5 | 226.4 | 4.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,725.6 | 2,441.4 | 4.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,898.7 | 1,226.1 | 4.81× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,329.7 | 1,315.4 | 4.81× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,620.5 | 97,342.9 | 4.81× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,982.5 | 1,242.6 | 4.81× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 599,807.4 | 124,580.7 | 4.81× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 14,319.3 | 2,974.1 | 4.81× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 20,778.0 | 4,310.5 | 4.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,903.0 | 1,224.2 | 4.82× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 14,166.5 | 2,936.4 | 4.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 14,217.2 | 2,943.2 | 4.83× faster |
| array | 1,024 elements | 30,455.0 | 6,302.7 | 4.83× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,787.2 | 1,818.1 | 4.83× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 113,735.4 | 23,515.7 | 4.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,571.3 | 737.8 | 4.84× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,026.2 | 211.9 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,919.0 | 1,428.4 | 4.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,534.4 | 729.1 | 4.85× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 112,659.6 | 23,230.0 | 4.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,176.1 | 1,066.7 | 4.85× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,320.4 | 23,546.0 | 4.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 76,659.9 | 15,784.5 | 4.86× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,370.0 | 23,544.7 | 4.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 76,568.5 | 15,754.5 | 4.86× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,327.4 | 478.4 | 4.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,289.7 | 881.3 | 4.87× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,028.6 | 211.3 | 4.87× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,092.8 | 6,577.5 | 4.88× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 112,665.4 | 23,090.3 | 4.88× faster |
| argmin | 1,024 elements | 1,211.7 | 248.3 | 4.88× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,369,702.4 | 485,420.6 | 4.88× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 20,819.7 | 4,263.0 | 4.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,476.0 | 506.9 | 4.88× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,594.5 | 530.8 | 4.89× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,254.0 | 461.0 | 4.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,811.4 | 574.5 | 4.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,343.6 | 478.9 | 4.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,698.5 | 1,366.4 | 4.90× faster |
| repeat | 1,024 elements | 3,026.6 | 617.3 | 4.90× faster |
| in-place mod | 3 elements | 858.7 | 175.1 | 4.90× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,287.4 | 8,409.1 | 4.91× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 164,888.2 | 33,564.0 | 4.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,536.8 | 719.4 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,810.7 | 3,826.1 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,596.4 | 528.1 | 4.92× faster |
| zeros like: dtype=int | 512 elements | 1,253.4 | 254.8 | 4.92× faster |
| zeros like: dtype=float | 8 elements | 1,055.0 | 214.3 | 4.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,022.2 | 2,441.4 | 4.92× faster |
| Arguments: index range | 8 × 3, float64 | 2,088.0 | 423.9 | 4.93× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 14,448.4 | 2,932.9 | 4.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,021.1 | 2,439.5 | 4.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,836.1 | 372.6 | 4.93× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,659.7 | 12,095.9 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,757.4 | 559.0 | 4.93× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,526.5 | 2,944.5 | 4.93× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,119,440.0 | 429,417.0 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,893.9 | 585.9 | 4.94× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,988.6 | 3,234.8 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 707,103.0 | 142,992.2 | 4.95× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,139.2 | 8,722.2 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,715.5 | 549.0 | 4.95× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,646.1 | 1,141.5 | 4.95× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,176.9 | 8,720.0 | 4.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,712.5 | 547.2 | 4.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,543.4 | 512.9 | 4.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,306.5 | 868.1 | 4.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,924.2 | 387.4 | 4.97× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,455.1 | 8,737.9 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,601.4 | 522.9 | 4.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,775.9 | 558.0 | 4.97× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 165,140.1 | 33,191.6 | 4.98× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,469.7 | 8,735.4 | 4.98× faster |
| searchsorted | 3 elements | 957.9 | 192.3 | 4.98× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,185.9 | 2,445.0 | 4.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,709.9 | 1,346.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,684.4 | 538.4 | 4.99× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,603.0 | 2,927.9 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,151.5 | 832.1 | 4.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,325.4 | 465.4 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,047.4 | 809.6 | 5.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,986.4 | 1,197.3 | 5.00× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,405.1 | 1,679.6 | 5.00× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 482,284.9 | 96,342.3 | 5.01× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,558.9 | 511.1 | 5.01× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,501.6 | 36,007.4 | 5.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,379.5 | 474.5 | 5.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,374.7 | 473.2 | 5.02× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,576.5 | 513.0 | 5.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,797.0 | 4,937.5 | 5.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.4 | 731.9 | 5.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,416.5 | 481.0 | 5.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 8,001.6 | 1,590.3 | 5.03× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,692.0 | 1,131.0 | 5.03× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,900.4 | 1,172.4 | 5.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,435.1 | 483.8 | 5.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,315.5 | 4,632.4 | 5.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,130.8 | 96,187.6 | 5.03× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,380.1 | 8,021.7 | 5.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,645.9 | 525.1 | 5.04× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,252.9 | 447.1 | 5.04× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,462.2 | 1,679.2 | 5.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,963.0 | 785.6 | 5.04× faster |
| integer operator.matmul | 3 elements, int64 | 761.6 | 151.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,577.0 | 510.5 | 5.05× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,381.6 | 669.5 | 5.05× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 214,261.9 | 42,408.7 | 5.05× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,041.6 | 206.1 | 5.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,539.0 | 502.4 | 5.05× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 904,693.8 | 178,838.8 | 5.06× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 116,376.7 | 22,997.7 | 5.06× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,072.6 | 212.0 | 5.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,888.1 | 1,163.2 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,701.4 | 533.4 | 5.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,817.8 | 753.6 | 5.07× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 213,959.5 | 42,225.1 | 5.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,933.0 | 3,736.0 | 5.07× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,071.6 | 211.4 | 5.07× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,930.9 | 35,893.3 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,010.6 | 791.0 | 5.07× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,600.3 | 3,074.8 | 5.07× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,503.0 | 96,042.0 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,395.4 | 1,259.8 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,663.6 | 524.6 | 5.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,369.5 | 4,796.5 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,698.4 | 531.1 | 5.08× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,231.4 | 1,619.7 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,272.4 | 447.1 | 5.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,347.4 | 461.5 | 5.09× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,011.1 | 1,181.4 | 5.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 927,591.0 | 182,215.2 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,797.3 | 549.0 | 5.10× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,234.0 | 1,615.5 | 5.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,832.3 | 359.4 | 5.10× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,916.2 | 1,551.7 | 5.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,740.2 | 96,191.2 | 5.10× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,571.0 | 96,012.4 | 5.11× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,064.4 | 208.2 | 5.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,632.5 | 3,838.1 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,687.7 | 525.2 | 5.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 500,818.8 | 97,833.0 | 5.12× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 600,124.7 | 117,174.3 | 5.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,593.5 | 505.9 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,085.6 | 601.9 | 5.13× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,522.4 | 492.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,587.6 | 504.5 | 5.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,413.5 | 470.4 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,773.9 | 540.4 | 5.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,444.4 | 476.0 | 5.13× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 405,399.6 | 78,942.7 | 5.14× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,098.7 | 1,187.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,638.9 | 513.4 | 5.14× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,183.2 | 1,592.0 | 5.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,364.0 | 4,545.0 | 5.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 941,171.8 | 183,067.4 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,629.9 | 511.4 | 5.14× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,106.9 | 8,381.0 | 5.14× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 573,287.0 | 111,444.3 | 5.14× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,147.0 | 1,582.9 | 5.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,725.5 | 3,637.5 | 5.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,135.5 | 1,580.3 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,698.6 | 523.9 | 5.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,080.1 | 5,642.2 | 5.15× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,046,147.4 | 978,930.4 | 5.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,390.2 | 1,045.3 | 5.16× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,082.6 | 1,179.5 | 5.16× faster |
| indices | 32 × 32 | 3,507.9 | 680.1 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,581.5 | 500.5 | 5.16× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,957.3 | 1,154.7 | 5.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 41,351.5 | 8,010.0 | 5.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 500,077.7 | 96,830.8 | 5.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,755.4 | 533.5 | 5.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,923.6 | 372.4 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,023.4 | 585.1 | 5.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,174.5 | 1,581.2 | 5.17× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,171.4 | 2,353.3 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,631.6 | 508.5 | 5.18× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,198.8 | 424.9 | 5.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,044.3 | 587.7 | 5.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,146.5 | 4,661.5 | 5.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,244.0 | 1,590.6 | 5.18× faster |
| Array method: any | 3 elements | 1,203.4 | 232.1 | 5.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,551.6 | 492.0 | 5.19× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 576,288.3 | 110,927.7 | 5.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,074,054.2 | 976,517.8 | 5.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,189.0 | 5,617.1 | 5.20× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,384.4 | 71,459.8 | 5.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,164.2 | 71,605.2 | 5.20× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,845.8 | 1,509.2 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,005.0 | 578.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,225.0 | 2,927.5 | 5.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,747.7 | 68,174.4 | 5.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,159.5 | 799.1 | 5.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,183.5 | 8,679.8 | 5.21× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,300.3 | 2,939.1 | 5.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,626.0 | 504.3 | 5.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,537.0 | 487.1 | 5.21× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,876.3 | 1,510.9 | 5.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,667.2 | 1,086.9 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,798.0 | 536.6 | 5.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,520.9 | 1,632.7 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,565.8 | 491.5 | 5.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,982.2 | 954.3 | 5.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,441.6 | 467.5 | 5.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.9 | 901.4 | 5.22× faster |
| hstack | 3 elements | 1,268.2 | 242.7 | 5.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,127.5 | 598.5 | 5.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,992.5 | 955.3 | 5.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,425.4 | 8,691.0 | 5.23× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,476.2 | 71,413.0 | 5.23× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,224.0 | 425.1 | 5.23× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,248.0 | 1,575.6 | 5.23× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,947.8 | 6,676.0 | 5.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,758.3 | 1,672.4 | 5.24× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,476.4 | 68,058.1 | 5.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,024.6 | 577.1 | 5.24× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,462.4 | 71,237.4 | 5.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,471.5 | 471.0 | 5.25× faster |
| zeros like: dtype=float | 512 elements | 1,324.2 | 252.4 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,451.5 | 467.1 | 5.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,607.0 | 496.5 | 5.25× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,412.7 | 459.4 | 5.25× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 976,588.0 | 185,939.4 | 5.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 14,453.7 | 2,751.6 | 5.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,781.5 | 529.5 | 5.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 939,424.6 | 178,780.6 | 5.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 84,071.3 | 15,996.0 | 5.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,916.8 | 554.6 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,196.7 | 1,557.7 | 5.26× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 14,134.1 | 2,685.5 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 5,072.3 | 963.2 | 5.27× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,906,336.0 | 741,631.4 | 5.27× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,581.9 | 679.1 | 5.27× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,696.3 | 1,079.7 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,531.0 | 479.6 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,710.0 | 512.9 | 5.28× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,674.0 | 1,073.0 | 5.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,675.9 | 694.9 | 5.29× faster |
| mean: empty rows | 576 elements | 7,479.2 | 1,412.6 | 5.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,624.0 | 3,705.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.5 | 488.0 | 5.30× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,744.9 | 329.5 | 5.30× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,429.4 | 458.5 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 509.1 | 5.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,864.4 | 5,629.0 | 5.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,829.0 | 532.9 | 5.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,460.0 | 4,606.0 | 5.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,557.5 | 480.9 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,755.6 | 518.0 | 5.32× faster |
| inner | 3 elements | 819.7 | 153.8 | 5.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 5,033.5 | 944.5 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 31,169.4 | 5,841.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,611.1 | 488.9 | 5.34× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,313.8 | 994.8 | 5.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,150.8 | 963.8 | 5.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,525.0 | 471.9 | 5.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,659.4 | 496.5 | 5.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,941.0 | 549.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,523.0 | 470.6 | 5.36× faster |
| in-place right shift | 3 elements | 850.1 | 158.4 | 5.37× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,152.2 | 1,146.2 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,686.5 | 500.0 | 5.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,623.0 | 488.0 | 5.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,588.5 | 481.5 | 5.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,687.0 | 1,057.4 | 5.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,579.9 | 479.0 | 5.39× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,941.4 | 1,288.8 | 5.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,785.6 | 2,744.8 | 5.39× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,466.5 | 2,685.1 | 5.39× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,927.4 | 728.9 | 5.39× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,934.9 | 358.2 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,599.0 | 480.6 | 5.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 30,516.5 | 5,637.6 | 5.41× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 578,799.1 | 106,842.7 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,128.0 | 577.3 | 5.42× faster |
| Output reuse: std | 512 × 3, float64 | 30,413.4 | 5,612.6 | 5.42× faster |
| in-place floor divide | 3 elements | 906.1 | 167.2 | 5.42× faster |
| Output reuse: sum | 512 × 3, float64 | 9,134.6 | 1,684.9 | 5.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,165.5 | 952.8 | 5.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,637.5 | 486.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,592.9 | 477.5 | 5.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,888,761.0 | 347,639.2 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,519.5 | 463.4 | 5.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,454.0 | 1,554.9 | 5.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,028.3 | 65,091.2 | 5.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,750.0 | 505.6 | 5.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,717.5 | 499.5 | 5.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,628.4 | 482.9 | 5.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,548.0 | 468.1 | 5.44× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,841.5 | 705.5 | 5.45× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,412.6 | 1,544.9 | 5.45× faster |
| in-place left shift | 3 elements | 821.4 | 150.5 | 5.46× faster |
| vstack | 3 elements | 1,933.0 | 353.6 | 5.47× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,510.0 | 459.0 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,732.5 | 499.5 | 5.47× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,057.9 | 4,945.6 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,678.5 | 488.9 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,589.5 | 472.5 | 5.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,243.9 | 5,517.5 | 5.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,609.0 | 475.4 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,774.1 | 505.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,889.1 | 526.4 | 5.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,632.0 | 479.5 | 5.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 88,124.0 | 16,053.4 | 5.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,042.0 | 16,029.0 | 5.49× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,882.4 | 64,957.5 | 5.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,038.5 | 5,466.4 | 5.50× faster |
| integer divide | 3 elements, int64 | 845.4 | 153.8 | 5.50× faster |
| meshgrid | two 32-element vectors | 12,854.9 | 2,338.8 | 5.50× faster |
| integer true divide | 3 elements, int64 | 846.6 | 154.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,574.4 | 468.0 | 5.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 88,349.7 | 16,033.0 | 5.51× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,621.0 | 475.1 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,558.9 | 463.8 | 5.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,596.1 | 470.4 | 5.52× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,826.7 | 1,780.0 | 5.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,835.1 | 513.5 | 5.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,562.9 | 463.9 | 5.52× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,792.2 | 3,220.4 | 5.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,721.0 | 492.1 | 5.53× faster |
| tile | 1,024 elements | 3,089.4 | 558.6 | 5.53× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,512.6 | 454.0 | 5.53× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 24,498.6 | 4,422.0 | 5.54× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,940.0 | 710.6 | 5.54× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,674.8 | 482.0 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,715.0 | 489.1 | 5.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,609.4 | 469.5 | 5.56× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,532.6 | 455.4 | 5.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,454.0 | 441.0 | 5.56× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 24,569.7 | 4,412.8 | 5.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,551.6 | 458.2 | 5.57× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 5,003.4 | 898.1 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,680.5 | 480.9 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,648.0 | 475.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,624.9 | 470.6 | 5.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,930.9 | 1,779.9 | 5.58× faster |
| Arguments: std correction | 512 × 3, float64 | 30,438.7 | 5,454.2 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,604.4 | 466.6 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,584.1 | 462.5 | 5.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,553.0 | 456.5 | 5.59× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,019.7 | 718.6 | 5.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,888.8 | 2,302.5 | 5.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,842.5 | 507.0 | 5.61× faster |
| Output reuse: var | 512 × 3, float64 | 29,355.5 | 5,235.4 | 5.61× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,541.8 | 30,058.2 | 5.61× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,980.5 | 709.9 | 5.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,643.0 | 470.9 | 5.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,702.9 | 481.5 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,906.0 | 517.6 | 5.61× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,535.5 | 451.6 | 5.61× faster |
| Contour: bound column add | 40 × 2, float64 | 538.6 | 95.9 | 5.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,711.0 | 482.4 | 5.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,658.9 | 473.1 | 5.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,790.5 | 496.5 | 5.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,715.6 | 483.1 | 5.62× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,671.4 | 474.6 | 5.63× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,728.9 | 484.3 | 5.63× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,118.0 | 729.2 | 5.65× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 169,614.6 | 30,029.3 | 5.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,667.5 | 2,241.8 | 5.65× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,055.5 | 58,394.9 | 5.65× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,006.1 | 58,378.6 | 5.65× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 16,285.0 | 2,879.3 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,524.1 | 446.1 | 5.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,722.4 | 481.0 | 5.66× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 127,362.0 | 22,494.0 | 5.66× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,378.1 | 2,362.0 | 5.66× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,514.2 | 443.9 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,888.4 | 509.9 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,680.9 | 473.0 | 5.67× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 127,297.4 | 22,456.7 | 5.67× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,695.2 | 475.3 | 5.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,651.4 | 467.4 | 5.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,571.1 | 2,215.7 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,762.9 | 486.5 | 5.68× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,131.0 | 727.4 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,508.4 | 441.1 | 5.69× faster |
| cross | 1,024 × 3 | 22,898.2 | 4,022.5 | 5.69× faster |
| operator.matmul | 3 elements | 801.3 | 140.7 | 5.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,813.5 | 1,021.0 | 5.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,592.0 | 455.0 | 5.70× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,711.5 | 1,177.3 | 5.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,763.0 | 483.9 | 5.71× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,652.6 | 57,888.8 | 5.71× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,598.0 | 5,181.6 | 5.71× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,499.1 | 437.1 | 5.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,282.4 | 5,116.3 | 5.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,766.0 | 483.1 | 5.73× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,876.0 | 57,761.3 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,727.0 | 476.0 | 5.73× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 199,252.7 | 34,771.8 | 5.73× faster |
| Output reuse: stack | 8 × 3, float64 | 2,244.1 | 391.5 | 5.73× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,656.1 | 1,161.2 | 5.73× faster |
| Arguments: var correction | 512 × 3, float64 | 29,427.2 | 5,129.9 | 5.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,224.8 | 57,519.6 | 5.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,700.6 | 2,212.1 | 5.74× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,328.3 | 57,459.7 | 5.75× faster |
| in-place subtract | 3 elements | 868.1 | 151.0 | 5.75× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,180.1 | 57,242.9 | 5.75× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,744.8 | 477.1 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,728.0 | 474.0 | 5.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,724.5 | 821.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,617.0 | 454.5 | 5.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,684.0 | 466.0 | 5.76× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,608.6 | 57,229.1 | 5.76× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,456.3 | 15,703.3 | 5.76× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,141.8 | 1,066.2 | 5.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,117.8 | 1,061.6 | 5.76× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,635.0 | 4,968.5 | 5.76× faster |
| in-place bitwise and | 3 elements | 865.5 | 150.2 | 5.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,991.6 | 519.0 | 5.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,959.0 | 15,759.4 | 5.77× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,142.8 | 717.7 | 5.77× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,728.7 | 472.5 | 5.77× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,092.5 | 1,054.6 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,780.1 | 481.0 | 5.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,103.1 | 536.9 | 5.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,754.5 | 476.5 | 5.78× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,798.5 | 34,034.6 | 5.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,874.5 | 497.1 | 5.78× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,276.9 | 566.7 | 5.78× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 896,928.4 | 155,063.2 | 5.78× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 24,842.0 | 4,290.5 | 5.79× faster |
| Output reuse: prod | 512 × 3, float64 | 8,817.4 | 1,521.7 | 5.79× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 24,868.3 | 4,291.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,681.5 | 462.6 | 5.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,819.9 | 485.9 | 5.80× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,846.3 | 661.9 | 5.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,428.7 | 15,539.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,589.5 | 444.9 | 5.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,049.5 | 523.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,523.0 | 433.1 | 5.83× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,607.0 | 962.2 | 5.83× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,144.4 | 1,054.4 | 5.83× faster |
| fabs | 1,024 elements | 1,838.4 | 315.3 | 5.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,847.1 | 488.0 | 5.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,637.3 | 15,523.7 | 5.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,853,639.0 | 488,671.8 | 5.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,966.4 | 4,446.0 | 5.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,174.6 | 542.4 | 5.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,604.6 | 444.9 | 5.85× faster |
| ones | 3 elements | 789.9 | 134.9 | 5.86× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,939.9 | 1,184.8 | 5.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,982.0 | 4,434.0 | 5.86× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,843.8 | 997.2 | 5.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,809.5 | 479.0 | 5.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,796.1 | 476.5 | 5.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,894.9 | 4,072.0 | 5.87× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,602.2 | 954.1 | 5.87× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,535.5 | 1,283.1 | 5.87× faster |
| linspace: dtype=int64 | 512 samples | 7,457.3 | 1,269.5 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,790.6 | 475.0 | 5.88× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,697,008.6 | 969,269.2 | 5.88× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,472.2 | 590.6 | 5.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,876.5 | 489.1 | 5.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,556.0 | 603.5 | 5.89× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 330,044.2 | 55,890.5 | 5.91× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 330,103.5 | 55,822.8 | 5.91× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,401.3 | 33,315.9 | 5.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,756.5 | 465.0 | 5.93× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,396.6 | 572.3 | 5.93× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,911.0 | 32,946.3 | 5.95× faster |
| Output reuse: mean | 512 × 3, float64 | 11,529.7 | 1,936.8 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,943.9 | 830.0 | 5.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,517.5 | 4,448.6 | 5.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,323.5 | 4,075.9 | 5.97× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,163.3 | 1,032.7 | 5.97× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,712.5 | 454.4 | 5.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,050.1 | 510.6 | 5.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,777.0 | 1,132.9 | 5.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,726.9 | 1,124.3 | 5.98× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,689,240.6 | 950,634.2 | 5.98× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 199,147.9 | 33,275.0 | 5.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,120.3 | 56,115.8 | 5.99× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,963.8 | 1,162.0 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,876.6 | 479.0 | 6.00× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,776.2 | 56,076.0 | 6.01× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,624.7 | 52,327.1 | 6.01× faster |
| random.randint | 1,024 elements | 11,845.5 | 1,969.7 | 6.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,665.6 | 443.0 | 6.02× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,582.0 | 52,391.3 | 6.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,847.0 | 4,456.5 | 6.02× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,661.5 | 440.5 | 6.04× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,832.6 | 468.5 | 6.05× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,897.4 | 5,270.8 | 6.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,985.5 | 492.4 | 6.06× faster |
| in-place add | 3 elements | 868.5 | 143.2 | 6.07× faster |
| ones like | 3 elements | 1,082.3 | 178.3 | 6.07× faster |
| in-place bitwise xor | 3 elements | 861.6 | 141.8 | 6.08× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 126,951.3 | 20,858.7 | 6.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,488.1 | 5,167.6 | 6.09× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 127,090.3 | 20,855.3 | 6.09× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,037.6 | 990.7 | 6.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,433.6 | 5,153.8 | 6.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,996.0 | 4,096.1 | 6.10× faster |
| zeros like | 1,024 elements | 1,241.0 | 203.4 | 6.10× faster |
| integer operator.true divide | 3 elements, int64 | 865.8 | 141.8 | 6.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,243.0 | 1,020.1 | 6.12× faster |
| Arguments: split axis | 512 × 3, float64 | 6,085.4 | 993.9 | 6.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,687.6 | 763.5 | 6.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,593.8 | 1,073.2 | 6.14× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,591.6 | 5,141.5 | 6.14× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 126,223.4 | 20,456.7 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,799.1 | 453.6 | 6.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,690.5 | 597.9 | 6.17× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 126,187.0 | 20,432.1 | 6.18× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,578.9 | 902.4 | 6.18× faster |
| in-place bitwise or | 3 elements | 878.6 | 142.0 | 6.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,634.1 | 425.7 | 6.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,549.7 | 1,058.1 | 6.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,600.1 | 1,066.2 | 6.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,155.5 | 993.5 | 6.20× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,167.4 | 992.1 | 6.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,171.5 | 831.7 | 6.22× faster |
| in-place multiply | 3 elements | 889.4 | 143.0 | 6.22× faster |
| broadcast shapes | 1,024 elements | 1,266.7 | 203.4 | 6.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,828,547.6 | 453,327.0 | 6.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,685.0 | 1,071.0 | 6.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,791.7 | 9,737.1 | 6.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,996.9 | 479.4 | 6.25× faster |
| all | 1,024 elements | 2,233.7 | 357.3 | 6.25× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,727.9 | 3,952.0 | 6.26× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,181.6 | 508.1 | 6.26× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,488.1 | 50,454.8 | 6.27× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,670.0 | 425.6 | 6.27× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,235.9 | 50,397.7 | 6.27× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,583.8 | 888.5 | 6.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,295.5 | 1,000.2 | 6.29× faster |
| expand dims | 1,024 elements | 1,348.7 | 214.2 | 6.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,714.3 | 9,639.4 | 6.30× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,221.0 | 510.4 | 6.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,798.1 | 918.4 | 6.31× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,865.0 | 1,084.0 | 6.33× faster |
| in-place true divide | 3 elements | 938.1 | 148.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,194.1 | 503.5 | 6.34× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,925.5 | 2,193.4 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,242.8 | 352.8 | 6.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,306.5 | 519.9 | 6.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 13,024.6 | 2,047.6 | 6.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,802.8 | 911.7 | 6.36× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 14,009.3 | 2,200.2 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,626.0 | 1,352.5 | 6.38× faster |
| broadcast to | 1,024 elements | 2,281.6 | 357.1 | 6.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,770.5 | 745.5 | 6.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,073.5 | 9,699.5 | 6.40× faster |
| clip | 3 elements | 1,967.9 | 307.3 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,510.0 | 1,328.5 | 6.41× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,930.5 | 457.2 | 6.41× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 14,058.7 | 2,192.3 | 6.41× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,085.6 | 2,195.4 | 6.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,862.8 | 9,634.9 | 6.42× faster |
| Array method: any | 1,024 elements | 1,483.6 | 230.6 | 6.43× faster |
| matmul | 3 elements | 780.9 | 121.2 | 6.44× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,013.6 | 2,174.8 | 6.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,248.0 | 814.1 | 6.45× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,731.0 | 423.4 | 6.45× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,010.3 | 2,170.5 | 6.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,640.7 | 1,957.9 | 6.46× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,550.9 | 1,013.9 | 6.46× faster |
| logical and: int64 / int scalar first | 10,000 elements | 14,025.7 | 2,170.2 | 6.46× faster |
| logical and: int64 / float scalar first | 10,000 elements | 14,048.3 | 2,172.4 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,757.5 | 889.5 | 6.47× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,434.6 | 530.2 | 6.48× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,111.0 | 480.0 | 6.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,797.5 | 1,974.6 | 6.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,723.2 | 1,962.3 | 6.48× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,855.7 | 1,520.0 | 6.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,955.0 | 609.6 | 6.49× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,677.9 | 1,027.6 | 6.50× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,915.6 | 1,984.5 | 6.51× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,882.2 | 289.2 | 6.51× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,488.0 | 535.5 | 6.51× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,730.2 | 4,103.3 | 6.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,674.0 | 716.0 | 6.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,828.9 | 1,964.9 | 6.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,530.7 | 1,000.1 | 6.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,460.4 | 2,826.6 | 6.53× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,816.6 | 889.9 | 6.54× faster |
| unique: return index | 8 elements | 5,042.4 | 769.9 | 6.55× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,572.1 | 1,002.6 | 6.56× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,873.5 | 285.8 | 6.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,867.7 | 9,735.8 | 6.56× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,829.5 | 1,191.6 | 6.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,213.1 | 488.9 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,435.2 | 9,635.3 | 6.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,777.3 | 725.6 | 6.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,583.5 | 2,813.4 | 6.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,003.5 | 757.4 | 6.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,462.5 | 524.0 | 6.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,261.7 | 342.3 | 6.61× faster |
| isneginf | 1,024 elements | 1,863.1 | 281.8 | 6.61× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,274.4 | 948.5 | 6.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,143.5 | 1,078.2 | 6.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,528.0 | 9,732.9 | 6.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 13,141.0 | 1,975.4 | 6.65× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,411.2 | 362.1 | 6.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,215.0 | 9,635.8 | 6.66× faster |
| broadcast to | 3 elements | 2,312.2 | 346.9 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,092.6 | 463.9 | 6.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,209.6 | 1,977.6 | 6.68× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,458.8 | 218.3 | 6.68× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,577.3 | 535.1 | 6.69× faster |
| broadcast shapes | 3 elements | 1,251.9 | 187.0 | 6.69× faster |
| Arguments: unique options | 512 elements | 31,599.4 | 4,715.5 | 6.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,184.0 | 773.5 | 6.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,262.9 | 337.5 | 6.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 91,003.0 | 13,540.7 | 6.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,194.4 | 1,069.9 | 6.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,084.4 | 2,835.5 | 6.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,640.1 | 540.4 | 6.74× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,255.4 | 334.3 | 6.75× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 129,121.7 | 19,120.0 | 6.75× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,630.2 | 537.5 | 6.75× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 121,024.2 | 17,918.6 | 6.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,854.7 | 4,715.8 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,237.7 | 331.2 | 6.76× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 365,333.6 | 54,063.0 | 6.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,151.5 | 613.5 | 6.77× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 129,345.6 | 19,084.7 | 6.78× faster |
| Arguments: split axis | 8 × 3, float64 | 5,963.1 | 877.9 | 6.79× faster |
| logical and: int64 / float scalar first | 576 elements | 1,765.6 | 259.7 | 6.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,500.0 | 13,310.0 | 6.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,213.7 | 1,060.8 | 6.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,666.3 | 13,325.7 | 6.80× faster |
| Output reuse: radians | 512 × 3, float64 | 2,413.2 | 354.6 | 6.81× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,952.3 | 286.8 | 6.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,461.0 | 13,288.3 | 6.81× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 744.9 | 109.4 | 6.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,702.6 | 983.8 | 6.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,162.4 | 463.6 | 6.82× faster |
| rad2deg | 1,024 elements | 1,761.5 | 257.8 | 6.83× faster |
| logical and: int64 / float scalar | 576 elements | 1,790.8 | 262.0 | 6.83× faster |
| degrees | 1,024 elements | 1,758.7 | 257.2 | 6.84× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 746.7 | 109.1 | 6.84× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,588.7 | 814.0 | 6.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,445.4 | 2,829.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,949.0 | 574.0 | 6.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,402.6 | 494.0 | 6.89× faster |
| deg2rad | 1,024 elements | 1,776.1 | 257.6 | 6.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,013.4 | 582.1 | 6.90× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,982.6 | 287.4 | 6.90× faster |
| radians | 1,024 elements | 1,776.1 | 257.3 | 6.90× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,716.1 | 248.5 | 6.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,146.9 | 599.5 | 6.92× faster |
| amax | 1,024 elements | 1,557.2 | 225.1 | 6.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 170,475.3 | 24,583.7 | 6.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,709.7 | 534.8 | 6.94× faster |
| isposinf | 3 elements | 1,657.4 | 238.9 | 6.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,853.2 | 266.9 | 6.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,229.3 | 319.8 | 6.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,072.5 | 49,361.7 | 6.97× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 170,093.9 | 24,386.7 | 6.97× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,022.0 | 49,229.9 | 6.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,154.8 | 49,247.7 | 6.99× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,487.2 | 49,195.3 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,495.1 | 641.9 | 7.00× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,140.2 | 305.1 | 7.01× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,886.8 | 411.6 | 7.01× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,577.8 | 1,221.2 | 7.02× faster |
| linspace: dtype=bool | 512 samples | 6,585.4 | 936.7 | 7.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,860.3 | 548.5 | 7.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,214.5 | 456.5 | 7.04× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,752.1 | 532.6 | 7.04× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,199.7 | 36,914.9 | 7.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,271.5 | 464.0 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,430.3 | 344.5 | 7.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,339.2 | 331.5 | 7.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,793.5 | 4,504.9 | 7.06× faster |
| isneginf | 3 elements | 1,297.0 | 183.5 | 7.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,444.0 | 487.0 | 7.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,053.5 | 854.8 | 7.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,838.5 | 824.3 | 7.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 64,119.0 | 9,052.3 | 7.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,157.6 | 445.8 | 7.08× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,187.9 | 1,013.8 | 7.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,755.0 | 529.0 | 7.10× faster |
| amin | 1,024 elements | 1,626.2 | 228.7 | 7.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,005.9 | 844.2 | 7.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,759.1 | 668.5 | 7.12× faster |
| logical and: int64 / int scalar | 576 elements | 1,876.2 | 263.1 | 7.13× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,438.2 | 4,405.8 | 7.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,241.2 | 44,360.7 | 7.15× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,614.7 | 1,064.3 | 7.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,313.1 | 48,021.4 | 7.17× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,593.4 | 48,186.5 | 7.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,429.6 | 338.6 | 7.17× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,376.2 | 44,366.0 | 7.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,302.7 | 4,361.5 | 7.18× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,550.4 | 4,392.0 | 7.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,756.6 | 661.8 | 7.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,062.0 | 564.1 | 7.20× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,716.6 | 793.3 | 7.21× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 34,580.1 | 4,794.5 | 7.21× faster |
| outer | 3 elements | 2,093.8 | 290.3 | 7.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,226.9 | 1,000.7 | 7.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,281.3 | 177.1 | 7.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 385,159.0 | 53,243.3 | 7.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 384,929.9 | 53,204.3 | 7.23× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,815.5 | 665.6 | 7.24× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,542.2 | 9,324.0 | 7.24× faster |
| expand dims | 3 elements | 1,337.9 | 184.5 | 7.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,211.9 | 580.9 | 7.25× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,902.4 | 812.6 | 7.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,185.6 | 712.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,581.0 | 903.5 | 7.28× faster |
| determinant | 3 × 3 | 2,584.1 | 354.5 | 7.29× faster |
| linalg.det | 3 × 3 | 2,588.7 | 354.9 | 7.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 378,732.6 | 51,878.8 | 7.30× faster |
| Array method: all | 3 elements | 1,060.2 | 145.2 | 7.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 91,852.7 | 12,576.1 | 7.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,793.1 | 12,560.6 | 7.31× faster |
| logical and: int64 / int scalar first | 576 elements | 1,926.8 | 263.6 | 7.31× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,705.0 | 5,155.0 | 7.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,021.2 | 47,023.7 | 7.32× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,642.2 | 47,088.9 | 7.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,880.3 | 1,074.8 | 7.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,758.4 | 52,025.4 | 7.34× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,511.3 | 614.4 | 7.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,929.0 | 1,079.8 | 7.34× faster |
| meshgrid | two 3-element vectors | 11,730.1 | 1,595.8 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,213.4 | 571.5 | 7.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,735.8 | 371.1 | 7.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,017.1 | 51,697.5 | 7.39× faster |
| argmax | 3 elements | 989.3 | 133.9 | 7.39× faster |
| sum | 1,024 elements | 1,683.1 | 227.6 | 7.39× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,469.1 | 333.9 | 7.40× faster |
| Array method: mean | 1,024 elements | 2,435.1 | 329.2 | 7.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,264.0 | 5,034.7 | 7.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,393.7 | 42,866.8 | 7.40× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,573.6 | 2,913.5 | 7.40× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,357.0 | 42,989.0 | 7.41× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,472.7 | 198.6 | 7.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,198.2 | 51,665.0 | 7.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,626.1 | 757.9 | 7.42× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,580.7 | 617.0 | 7.42× faster |
| argmin | 3 elements | 993.3 | 133.8 | 7.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,091.1 | 685.0 | 7.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,636.5 | 1,027.0 | 7.44× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,677.8 | 1,031.4 | 7.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,046.5 | 543.4 | 7.45× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,774.9 | 50,327.8 | 7.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,443.0 | 1,130.0 | 7.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,799.5 | 908.5 | 7.48× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,942.0 | 1,060.3 | 7.49× faster |
| split | 1,024 elements | 6,810.5 | 908.9 | 7.49× faster |
| stack | 3 elements | 1,987.4 | 265.1 | 7.50× faster |
| indices | 2 × 2 | 2,452.9 | 326.8 | 7.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,077.7 | 409.5 | 7.52× faster |
| zeros like | 3 elements | 917.0 | 121.9 | 7.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,487.7 | 463.4 | 7.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,621.1 | 479.5 | 7.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,489.7 | 9,193.9 | 7.56× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,448.6 | 2,437.9 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,270.5 | 1,092.4 | 7.57× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,885.1 | 3,150.7 | 7.58× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 48,844.2 | 6,443.1 | 7.58× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,593.5 | 1,264.7 | 7.59× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,803.3 | 6,428.2 | 7.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,977.8 | 786.6 | 7.60× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,207.7 | 2,524.0 | 7.61× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 44,640.0 | 5,862.4 | 7.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,666.1 | 612.1 | 7.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,645.3 | 1,002.4 | 7.63× faster |
| array split | 1,024 elements | 6,223.1 | 814.9 | 7.64× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,378.8 | 964.8 | 7.65× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,910.6 | 1,033.2 | 7.66× faster |
| outer | 1,024 elements | 12,168.2 | 1,587.9 | 7.66× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,658.6 | 477.0 | 7.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,226.5 | 550.4 | 7.68× faster |
| linspace: dtype=int64 | 8 samples | 5,984.7 | 779.1 | 7.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,215.5 | 548.4 | 7.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,499.5 | 325.1 | 7.69× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,463.2 | 2,521.8 | 7.72× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,318.5 | 2,758.9 | 7.73× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 385,260.0 | 49,601.8 | 7.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,944.2 | 1,022.6 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,272.4 | 678.6 | 7.77× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,655.3 | 470.2 | 7.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,960.7 | 1,019.4 | 7.81× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 273,698.4 | 35,049.3 | 7.81× faster |
| argwhere | 3 elements | 1,979.1 | 252.7 | 7.83× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 273,695.7 | 34,939.7 | 7.83× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,552.8 | 325.9 | 7.83× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,544.7 | 2,744.2 | 7.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,811.9 | 611.4 | 7.87× faster |
| cumprod | 3 elements | 1,267.8 | 161.0 | 7.88× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,137.2 | 1,408.8 | 7.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,133.6 | 522.5 | 7.91× faster |
| Arguments: interp period | 8 elements | 10,324.8 | 1,304.6 | 7.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,177.9 | 401.4 | 7.92× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,299.0 | 34,629.4 | 7.92× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,028.3 | 34,591.6 | 7.92× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,223.0 | 34,743.0 | 7.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,260.2 | 283.9 | 7.96× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 275,881.7 | 34,600.3 | 7.97× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,301.2 | 1,163.9 | 7.99× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,406.3 | 7,683.1 | 7.99× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 276,049.7 | 34,523.4 | 8.00× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,517.7 | 34,571.4 | 8.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,605.5 | 823.9 | 8.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,516.8 | 38,286.7 | 8.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,280.0 | 532.8 | 8.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,189.6 | 397.0 | 8.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,869.6 | 357.1 | 8.04× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,505.9 | 38,201.8 | 8.05× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,028.7 | 38,140.1 | 8.05× faster |
| random.uniform | 3 elements | 1,837.8 | 228.2 | 8.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 309,156.8 | 38,387.9 | 8.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,683.5 | 579.5 | 8.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,550.0 | 2,666.0 | 8.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,534.2 | 684.5 | 8.09× faster |
| interp.periodic | 3 elements | 9,885.6 | 1,220.6 | 8.10× faster |
| isposinf | 1,024 elements | 2,357.4 | 290.4 | 8.12× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,399.8 | 7,684.5 | 8.12× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,778.9 | 1,438.3 | 8.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,815.4 | 832.0 | 8.19× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,329.1 | 283.9 | 8.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,818.5 | 1,437.6 | 8.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,256.7 | 396.1 | 8.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,184.6 | 2,690.5 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,296.4 | 641.4 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,149.5 | 502.0 | 8.27× faster |
| cumsum | 3 elements | 1,490.6 | 179.5 | 8.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,593.0 | 794.0 | 8.30× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,634.2 | 4,283.3 | 8.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,044.1 | 2,649.5 | 8.32× faster |
| Output reuse: all | 8 × 3, float64 | 2,042.3 | 244.5 | 8.35× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,325.0 | 277.8 | 8.37× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,404.3 | 401.3 | 8.48× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,032.7 | 474.7 | 8.50× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 182,199.6 | 21,417.2 | 8.51× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,210.0 | 21,417.4 | 8.51× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,054.4 | 476.4 | 8.51× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,787.8 | 43,749.9 | 8.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,861.0 | 43,860.9 | 8.52× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,577.1 | 43,705.6 | 8.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,029.5 | 43,873.9 | 8.53× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,826.5 | 43,688.9 | 8.53× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,161.5 | 43,803.9 | 8.54× faster |
| diagflat | 32 elements | 4,594.2 | 536.5 | 8.56× faster |
| Output reuse: sum | 8 × 3, float64 | 2,075.6 | 242.2 | 8.57× faster |
| split | 3 elements | 5,931.1 | 692.0 | 8.57× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 184,527.2 | 21,444.1 | 8.61× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 184,825.3 | 21,431.7 | 8.62× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,713.0 | 314.5 | 8.63× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,462.2 | 400.4 | 8.65× faster |
| Output reuse: any | 8 × 3, float64 | 2,050.5 | 237.1 | 8.65× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,440.6 | 397.8 | 8.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,785.5 | 321.9 | 8.65× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,461.8 | 399.3 | 8.67× faster |
| linspace: endpoint=False | 512 samples | 4,903.6 | 565.5 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,148.6 | 477.4 | 8.69× faster |
| Array method: mean | 3 elements | 2,041.5 | 234.6 | 8.70× faster |
| Output reuse: prod | 8 × 3, float64 | 2,034.6 | 233.7 | 8.71× faster |
| 3D vector dot product | pre-existing rows | 570.4 | 65.5 | 8.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,025.0 | 689.1 | 8.74× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,669.6 | 190.9 | 8.74× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,819.7 | 18,276.7 | 8.74× faster |
| tile | 3 elements | 2,484.3 | 283.2 | 8.77× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,285.8 | 600.4 | 8.80× faster |
| dot | 3 elements | 576.7 | 65.5 | 8.81× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,186.2 | 701.8 | 8.81× faster |
| 2D vector dot product | pre-existing rows | 577.4 | 65.5 | 8.82× faster |
| linspace: dtype=bool | 8 samples | 5,601.5 | 635.3 | 8.82× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,159.4 | 18,156.9 | 8.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 40,451.5 | 4,552.5 | 8.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,835.9 | 655.7 | 8.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,652.6 | 185.6 | 8.90× faster |
| array split | 3 elements | 5,344.1 | 599.1 | 8.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,602.5 | 6,880.7 | 8.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,785.5 | 534.5 | 8.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,153.1 | 6,872.1 | 9.04× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,664.3 | 294.4 | 9.05× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,291.8 | 4,443.0 | 9.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,531.1 | 6,744.6 | 9.12× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,804.8 | 1,292.0 | 9.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,966.0 | 541.9 | 9.16× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,460.1 | 377.2 | 9.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,999.2 | 36,069.2 | 9.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,250.9 | 6,756.5 | 9.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,039.2 | 36,007.3 | 9.22× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,878.5 | 1,283.3 | 9.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,192.2 | 35,638.7 | 9.29× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,843.8 | 35,759.6 | 9.31× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,044.9 | 6,227.0 | 9.32× faster |
| diagflat | 3 elements | 4,019.1 | 430.5 | 9.33× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,656.6 | 284.4 | 9.34× faster |
| amax | 3 elements | 1,364.0 | 145.9 | 9.35× faster |
| squared length | 3 elements | 642.5 | 68.7 | 9.35× faster |
| linspace: retstep=True | 512 samples | 5,467.9 | 582.5 | 9.39× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,676.0 | 178.3 | 9.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,923.8 | 43,930.3 | 9.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,652.1 | 43,842.5 | 9.43× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,814.3 | 43,799.6 | 9.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,316.0 | 2,255.9 | 9.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,001.0 | 528.9 | 9.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,097.5 | 43,790.1 | 9.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,079.9 | 43,784.0 | 9.46× faster |
| 3D vector squared length | pre-existing rows | 644.9 | 68.1 | 9.47× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,484.5 | 43,777.5 | 9.47× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,092.2 | 35,059.1 | 9.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,216.2 | 35,062.5 | 9.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,241.8 | 236.4 | 9.48× faster |
| amin | 3 elements | 1,384.2 | 145.8 | 9.50× faster |
| 2D vector squared length | pre-existing rows | 647.7 | 68.0 | 9.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,392.5 | 460.2 | 9.54× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,595.4 | 2,156.4 | 9.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,673.7 | 6,035.3 | 9.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,628.9 | 170.0 | 9.58× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,806.4 | 1,231.1 | 9.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,236.1 | 232.6 | 9.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,209.1 | 541.4 | 9.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,303.9 | 6,149.8 | 9.64× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,665.7 | 2,142.6 | 9.65× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,185.2 | 2,915.1 | 9.67× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,434.1 | 34,197.8 | 9.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,649.2 | 891.6 | 9.70× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,188.4 | 34,288.8 | 9.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,875.2 | 1,118.5 | 9.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,206.6 | 2,178.5 | 9.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,874.3 | 6,038.0 | 9.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,273.6 | 6,588.8 | 9.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,917.0 | 6,446.6 | 9.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,343.9 | 2,284.0 | 9.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,907.0 | 600.9 | 9.83× faster |
| linspace: endpoint=False | 8 samples | 4,202.7 | 426.6 | 9.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,578.5 | 2,185.0 | 9.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,330.4 | 539.5 | 9.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 61,577.6 | 6,221.4 | 9.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,079.4 | 513.0 | 9.90× faster |
| sum | 3 elements | 1,412.7 | 142.2 | 9.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,716.9 | 574.5 | 9.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,319.5 | 533.5 | 9.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,968.6 | 196.6 | 10.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,966.4 | 196.1 | 10.03× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,887.5 | 1,185.4 | 10.03× faster |
| linspace | 1,024 elements | 5,692.0 | 566.7 | 10.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,451.0 | 540.1 | 10.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,742.2 | 1,063.4 | 10.10× faster |
| prod | 3 elements | 1,515.3 | 149.6 | 10.13× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,106.6 | 602.6 | 10.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,950.1 | 1,077.9 | 10.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,632.4 | 2,619.5 | 10.17× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,829.1 | 278.2 | 10.17× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,978.4 | 781.3 | 10.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,567.2 | 2,104.5 | 10.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,804.0 | 565.0 | 10.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,530.1 | 538.1 | 10.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,191.0 | 503.0 | 10.32× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,800.1 | 6,661.7 | 10.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,288.6 | 512.0 | 10.33× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,086.4 | 201.9 | 10.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,001.9 | 483.1 | 10.35× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,726.8 | 1,035.9 | 10.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,498.4 | 530.5 | 10.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,002.1 | 481.5 | 10.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,871.8 | 1,140.5 | 10.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,160.0 | 1,744.5 | 10.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,649.9 | 541.0 | 10.44× faster |
| isclose | 1,024 elements | 18,450.2 | 1,766.1 | 10.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,830.0 | 557.4 | 10.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,315.1 | 507.6 | 10.47× faster |
| Arguments: size axis | 512 × 3, float64 | 1,830.9 | 174.6 | 10.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,701.0 | 542.5 | 10.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,658.5 | 538.1 | 10.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,227.1 | 592.0 | 10.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,956.4 | 565.5 | 10.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,458.5 | 1,750.5 | 10.54× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,586.5 | 434.8 | 10.55× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,244.6 | 307.2 | 10.56× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,851.7 | 1,024.6 | 10.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,717.7 | 43,989.5 | 10.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,819.5 | 44,040.4 | 10.62× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,289.8 | 44,072.4 | 10.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,885.0 | 1,024.3 | 10.63× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,589.3 | 43,999.1 | 10.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,805.1 | 43,878.5 | 10.64× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,275.3 | 43,910.9 | 10.64× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,011.4 | 282.9 | 10.64× faster |
| allclose | 1,024 elements | 20,335.3 | 1,908.0 | 10.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,268.7 | 1,897.9 | 10.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,818.7 | 1,944.2 | 10.71× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,549.7 | 237.5 | 10.74× faster |
| linspace: dtype=float64 | 512 samples | 6,126.6 | 570.2 | 10.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,547.5 | 6,467.8 | 10.75× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,041.2 | 1,119.8 | 10.75× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,675.0 | 4,894.3 | 10.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,349.0 | 1,704.4 | 10.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,072.4 | 470.9 | 10.77× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,647.0 | 4,874.9 | 10.80× faster |
| linspace: retstep=True | 8 samples | 4,750.5 | 438.4 | 10.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,072.0 | 465.9 | 10.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,204.1 | 476.8 | 10.91× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,703.6 | 795.6 | 10.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,815.4 | 531.6 | 10.94× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,692.3 | 793.7 | 10.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,075.1 | 1,738.1 | 10.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,492.9 | 588.6 | 11.03× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,309.9 | 751.6 | 11.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,609.9 | 505.9 | 11.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,659.1 | 509.1 | 11.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,869.6 | 13,918.4 | 11.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,438.9 | 485.0 | 11.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,506.0 | 489.1 | 11.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 155,089.0 | 13,741.4 | 11.29× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 24,310.0 | 2,143.6 | 11.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,686.1 | 588.9 | 11.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,489.4 | 483.5 | 11.35× faster |
| Arguments: size axis | 8 × 3, float64 | 1,792.8 | 157.6 | 11.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,768.6 | 499.4 | 11.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,729.0 | 493.8 | 11.60× faster |
| mean | 1,024 elements | 2,877.5 | 247.8 | 11.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,761.5 | 493.4 | 11.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,057.3 | 62,204.0 | 11.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,816.5 | 62,437.2 | 11.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,504.2 | 383.7 | 11.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,613.5 | 62,115.8 | 11.75× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,219.5 | 444.0 | 11.76× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,870.2 | 62,137.2 | 11.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,676.0 | 1,491.6 | 11.85× faster |
| 2D vector distance | pre-existing rows | 1,619.2 | 135.7 | 11.93× faster |
| in-place mod | 1,024 elements | 9,018.0 | 751.0 | 12.01× faster |
| 3D vector distance | pre-existing rows | 1,644.7 | 136.6 | 12.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,495.0 | 1,529.5 | 12.09× faster |
| roll | 1,024 elements | 6,853.5 | 565.8 | 12.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,926.4 | 488.8 | 12.12× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,542.5 | 6,791.5 | 12.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,242.3 | 1,649.6 | 12.27× faster |
| distance | 3 elements | 1,627.7 | 132.4 | 12.30× faster |
| linspace: dtype=float64 | 8 samples | 5,258.7 | 426.5 | 12.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,599.9 | 12,903.6 | 12.37× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,242.7 | 1,620.2 | 12.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,964.5 | 1,436.0 | 12.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,813.5 | 1,415.0 | 12.59× faster |
| any | 3 elements | 1,926.3 | 152.2 | 12.66× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,114.0 | 166.2 | 12.72× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,103,873.8 | 399,771.2 | 12.77× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,079.5 | 162.0 | 12.84× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,463.1 | 424.5 | 12.87× faster |
| Arguments: unique equal nan | 8 elements | 8,671.9 | 673.1 | 12.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,156.9 | 553.6 | 12.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,063.6 | 387.8 | 13.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,133.6 | 543.5 | 13.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,194.0 | 1,003.5 | 13.15× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,632.1 | 1,565.1 | 13.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,513.5 | 872.0 | 13.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,398.3 | 6,810.2 | 13.27× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,981.5 | 1,580.4 | 13.28× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,712,900.4 | 806,466.4 | 13.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,524.1 | 940.6 | 13.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,004.1 | 2,770.6 | 13.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,123.6 | 54,550.4 | 13.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,349.1 | 994.9 | 13.42× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,412.2 | 20,152.6 | 13.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,122.7 | 54,361.8 | 13.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,715.1 | 944.0 | 13.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,538,543.0 | 410,109.4 | 13.51× faster |
| nanmax | 1,024 elements, finite/NaN | 3,106.5 | 229.7 | 13.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 175,058.1 | 12,919.6 | 13.55× faster |
| nanmin | 1,024 elements, finite/NaN | 3,054.8 | 224.9 | 13.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,150.0 | 887.1 | 13.70× faster |
| all | 3 elements | 1,778.7 | 128.8 | 13.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,959.9 | 937.1 | 13.83× faster |
| 3D vector squared distance | pre-existing rows | 1,088.8 | 78.7 | 13.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,590.1 | 1,194.5 | 13.89× faster |
| linalg.norm | 3 elements | 1,130.7 | 81.2 | 13.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 29,073.4 | 2,087.0 | 13.93× faster |
| roll | 3 elements | 6,124.4 | 435.9 | 14.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,395,773.8 | 810,354.0 | 14.06× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,838.0 | 485.1 | 14.10× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,026.6 | 214.4 | 14.12× faster |
| squared distance | 3 elements | 1,119.6 | 79.3 | 14.12× faster |
| linspace | 3 elements | 4,474.7 | 316.9 | 14.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,154.3 | 81.6 | 14.15× faster |
| unique: axis=0, return counts | 512 × 2 | 196,044.4 | 13,850.2 | 14.15× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 33,432.9 | 2,361.0 | 14.16× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,043.0 | 2,680.6 | 14.19× faster |
| 2D vector squared distance | pre-existing rows | 1,117.3 | 78.5 | 14.23× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,020.6 | 914.0 | 14.25× faster |
| 2D vector length (norm) | pre-existing rows | 1,147.0 | 80.3 | 14.28× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 13,196.0 | 919.6 | 14.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,411.5 | 864.5 | 14.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 30,130.8 | 2,096.8 | 14.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,532.1 | 799.5 | 14.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,504.5 | 795.9 | 14.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,360.0 | 846.5 | 14.60× faster |
| normalize | 3 elements | 1,841.9 | 126.0 | 14.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,877.1 | 44,553.7 | 14.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,929.4 | 44,491.7 | 14.70× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,458.4 | 913.1 | 14.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,815.8 | 44,145.8 | 14.77× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,876.0 | 44,166.7 | 14.80× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,606.8 | 44,144.1 | 14.81× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 181,541.9 | 12,258.2 | 14.81× faster |
| any | 1,024 elements | 2,252.5 | 151.8 | 14.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,581.0 | 913.5 | 14.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,139.7 | 815.0 | 14.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 664,326.4 | 44,469.8 | 14.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,371.0 | 1,028.9 | 14.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,184.0 | 815.5 | 14.94× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,267.5 | 1,017.9 | 15.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,252.5 | 750.1 | 15.00× faster |
| unique: axis=0, return index | 512 × 2 | 207,133.3 | 13,789.9 | 15.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,159.0 | 872.0 | 15.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,027.5 | 862.5 | 15.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,022.6 | 860.5 | 15.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 83,954.3 | 5,498.0 | 15.27× faster |
| 3D vector normalization | pre-existing rows | 1,922.2 | 125.7 | 15.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,010.6 | 906.1 | 15.46× faster |
| 2D vector normalization | pre-existing rows | 1,920.7 | 123.1 | 15.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,208.6 | 782.3 | 15.61× faster |
| nanmin | 3 elements, finite/NaN | 2,625.6 | 167.8 | 15.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 867,552.4 | 55,288.6 | 15.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 896,824.2 | 57,030.0 | 15.73× faster |
| Output reuse: var | 8 × 3, float64 | 10,426.7 | 660.2 | 15.79× faster |
| random.randint | 3 elements | 4,362.3 | 275.1 | 15.86× faster |
| mean | 3 elements | 2,539.1 | 160.0 | 15.87× faster |
| nanmax | 3 elements, finite/NaN | 2,719.5 | 170.9 | 15.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,110.4 | 886.4 | 15.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,473.4 | 775.6 | 16.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,155.0 | 753.0 | 16.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,443.5 | 832.0 | 16.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,991.0 | 741.9 | 16.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,361.0 | 14,239.4 | 16.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,111.7 | 254.0 | 16.19× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 87,969.3 | 5,431.3 | 16.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 958,576.8 | 58,779.6 | 16.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,423.5 | 686.5 | 16.64× faster |
| Output reuse: std | 8 × 3, float64 | 11,025.4 | 661.5 | 16.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,583.2 | 634.5 | 16.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,371.5 | 801.5 | 16.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,511.5 | 688.0 | 16.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,987.4 | 835.0 | 16.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,028.4 | 777.1 | 16.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,575.1 | 749.6 | 16.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 981,207.2 | 58,486.4 | 16.78× faster |
| Arguments: var correction | 8 × 3, float64 | 10,467.0 | 618.5 | 16.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,954.6 | 765.1 | 16.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,305.4 | 724.9 | 16.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,990.2 | 646.8 | 16.99× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,310.7 | 606.7 | 16.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,149.9 | 773.5 | 17.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,989.6 | 173.3 | 17.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,057.5 | 698.0 | 17.27× faster |
| unique: return counts | 8 elements | 9,304.7 | 538.3 | 17.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,941.0 | 804.4 | 17.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,364.9 | 649.9 | 17.49× faster |
| Arguments: std correction | 8 × 3, float64 | 10,885.4 | 619.6 | 17.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,451.0 | 648.0 | 17.67× faster |
| Arguments: unique options | 8 elements | 17,693.0 | 999.9 | 17.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,228.5 | 744.8 | 17.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,027.1 | 675.0 | 17.82× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,923.6 | 612.1 | 17.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,967.0 | 722.5 | 17.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,899.0 | 662.5 | 17.96× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,147.4 | 286.5 | 17.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,776.1 | 1,022.7 | 18.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,346.0 | 719.4 | 18.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,275.4 | 715.5 | 18.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,022.6 | 641.9 | 18.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,367.0 | 705.6 | 18.94× faster |
| Output reuse: amin | 512 × 3, float64 | 19,058.7 | 1,000.4 | 19.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,485.1 | 703.6 | 19.17× faster |
| Output reuse: amax | 512 × 3, float64 | 19,107.1 | 993.9 | 19.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,090.4 | 721.4 | 19.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,883.5 | 710.0 | 19.55× faster |
| random.seed | seed value | 1,489.9 | 75.9 | 19.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,253.5 | 722.0 | 19.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,256.7 | 262.4 | 20.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,933.2 | 739.8 | 20.19× faster |
| sum | 128 values, packed bool | 2,292.1 | 110.6 | 20.72× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,750.2 | 1,044.9 | 20.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,361.6 | 1,119.4 | 20.87× faster |
| Array protocol: contains | 3 int64 elements | 1,535.2 | 71.4 | 21.50× faster |
| coplanar: integer points | 576 elements | 35,120.6 | 1,620.6 | 21.67× faster |
| sum | 16,384 values, packed bool | 10,047.8 | 463.1 | 21.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 26,394.6 | 1,177.9 | 22.41× faster |
| allclose | 16 × 16, strided float64, broadcast column | 23,392.1 | 995.6 | 23.50× faster |
| var | 1,024 elements | 10,932.2 | 457.8 | 23.88× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,713.1 | 237.7 | 24.04× faster |
| std | 1,024 elements | 11,434.2 | 461.8 | 24.76× faster |
| isclose | 16 × 16, strided float64, broadcast column | 21,073.2 | 849.7 | 24.80× faster |
| nansum | 1,024 elements, finite/NaN | 7,612.8 | 305.3 | 24.94× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 35,404.6 | 1,409.6 | 25.12× faster |
| nansum | 3 elements, finite/NaN | 4,027.5 | 158.8 | 25.37× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,957.2 | 523.3 | 30.49× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,964.5 | 511.3 | 31.22× faster |
| unique | 3 elements | 7,826.1 | 241.3 | 32.43× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,763.6 | 535.2 | 33.19× faster |
| allclose | 3 elements | 15,812.7 | 443.2 | 35.68× faster |
| var | 3 elements | 9,238.8 | 235.7 | 39.20× faster |
| unique: axis=0, return index | 8 × 2 | 33,348.6 | 819.7 | 40.68× faster |
| std | 3 elements | 9,929.6 | 237.5 | 41.81× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,244.7 | 335.3 | 42.48× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,266.2 | 333.7 | 42.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,931.2 | 976.8 | 43.95× faster |
| unique: axis=0, return counts | 8 × 2 | 40,072.0 | 903.8 | 44.34× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,002.2 | 344.9 | 46.40× faster |
| isclose | 3 elements | 14,135.1 | 303.6 | 46.56× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 122,059.6 | 2,462.5 | 49.57× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,198.4 | 1,038.9 | 50.24× faster |
| 3D vector cross product | pre-existing rows | 15,068.3 | 122.6 | 122.95× faster |
| cross | 3 elements | 15,114.3 | 122.3 | 123.61× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,368.3 | 249.4 | 125.79× faster |
| Array protocol: repr | 3 int64 elements | 20,482.3 | 108.2 | 189.21× faster |
| coplanar | 4 points | 21,550.1 | 96.6 | 223.20× faster |
| coplanar | 1,024 points | 1,198,407.0 | 1,731.2 | 692.23× faster |
| get vector math | Python setting | — | 61.9 | — |
| set vector math | Python setting | — | 52.5 | — |
| vector math | Python setting | — | 1,141.6 | — |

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

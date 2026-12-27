# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-26 16:35 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4689/5042**
Output reuse at or above 2.0× NumPy: **789/1372**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.12× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,688.4 | 57,893.6 | 1.95× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,801.6 | 57,612.8 | 1.93× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 85,302.0 | 162,556.8 | 1.91× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 39,752.0 | 74,942.4 | 1.89× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 375.2 | 701.9 | 1.87× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 386.1 | 697.8 | 1.81× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,252.4 | 267,361.0 | 1.79× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,482.3 | 265,614.7 | 1.79× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,387.8 | 50,265.6 | 1.77× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,052.3 | 266,461.6 | 1.76× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,408.2 | 50,013.6 | 1.76× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,575.4 | 266,440.4 | 1.76× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,529.5 | 19,892.0 | 1.73× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,618.9 | 19,991.6 | 1.72× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,029.3 | 266,446.0 | 1.72× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,861.0 | 265,921.7 | 1.72× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 98,245.0 | 168,661.8 | 1.72× slower |
| interp **NumPy wins** | 1,024 elements | 7,393.1 | 12,675.5 | 1.71× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.5 | 88.1 | 1.65× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.8 | 88.3 | 1.64× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,986.5 | 3,264.1 | 1.64× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,928.3 | 61,721.3 | 1.63× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,885.0 | 61,488.9 | 1.62× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,351.6 | 34,067.4 | 1.60× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,240.0 | 33,883.8 | 1.60× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,773.4 | 32,977.8 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,565.8 | 36,114.4 | 1.53× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,213.8 | 32,506.2 | 1.53× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,686.0 | 36,112.2 | 1.52× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,642.2 | 35,859.0 | 1.52× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,671.4 | 34,196.0 | 1.51× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,702.4 | 34,236.0 | 1.51× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,000.2 | 36,073.0 | 1.50× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,427.0 | 38,065.2 | 1.50× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,473.2 | 33,603.4 | 1.50× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,472.4 | 33,557.4 | 1.49× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,861.8 | 34,115.2 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,398.6 | 37,555.4 | 1.48× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,209.2 | 34,263.0 | 1.48× slower |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 149,168.0 | 219,183.0 | 1.47× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,535.0 | 34,535.4 | 1.47× slower |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 149,969.9 | 218,341.4 | 1.46× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,377.4 | 36,923.2 | 1.45× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,570.2 | 32,681.6 | 1.45× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,651.6 | 32,653.8 | 1.44× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,384.2 | 32,183.2 | 1.44× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,928.2 | 34,353.2 | 1.44× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,348.6 | 32,063.8 | 1.43× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,048.8 | 37,365.8 | 1.43× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,710.4 | 36,508.6 | 1.42× slower |
| right shift **NumPy wins** | 1,024 elements | 814.2 | 1,149.2 | 1.41× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,345.6 | 37,179.0 | 1.41× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 37,405.4 | 52,263.6 | 1.40× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,197.3 | 11,449.3 | 1.40× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,121.2 | 36,361.0 | 1.39× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,614.1 | 9,146.7 | 1.38× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,308.5 | 10,088.2 | 1.38× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,245.3 | 11,360.0 | 1.38× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,505.4 | 13,049.5 | 1.37× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,421.8 | 12,915.1 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,833.2 | 39,173.6 | 1.36× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,816.6 | 15,974.1 | 1.35× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 846.4 | 1,139.1 | 1.35× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,438.6 | 35,469.2 | 1.34× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,042.4 | 40,298.6 | 1.34× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,531.3 | 11,262.6 | 1.32× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,833.4 | 39,344.4 | 1.32× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 90,638.1 | 119,452.2 | 1.32× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 8,541.1 | 11,234.7 | 1.32× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 344,210.7 | 451,644.9 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,763.4 | 36,017.4 | 1.30× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 6,931.3 | 8,983.0 | 1.30× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,781.5 | 11,376.5 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,798.0 | 35,964.2 | 1.29× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,847.0 | 38,586.0 | 1.29× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,224.4 | 37,708.8 | 1.29× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,733.2 | 11,238.4 | 1.29× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 482.0 | 617.8 | 1.28× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,666.2 | 11,061.0 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,283.0 | 38,559.0 | 1.27× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 354,670.7 | 451,063.4 | 1.27× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,489.0 | 24,710.8 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 481.3 | 609.4 | 1.27× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,407.1 | 9,374.7 | 1.27× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 481.7 | 609.1 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,636.0 | 34,918.4 | 1.26× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,621.8 | 34,844.4 | 1.26× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 480.9 | 605.6 | 1.26× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,414.4 | 24,439.0 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,090.2 | 23,961.8 | 1.26× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 347,216.6 | 434,537.4 | 1.25× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,380.6 | 9,230.1 | 1.25× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,450.4 | 9,301.8 | 1.25× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,065.8 | 23,793.2 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,861.2 | 37,248.4 | 1.25× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,088.6 | 37,364.2 | 1.24× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,800.2 | 23,334.4 | 1.24× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 355,416.7 | 441,096.4 | 1.24× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,326.5 | 4,085.0 | 1.23× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,532.4 | 10,469.8 | 1.23× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,232.4 | 10,089.8 | 1.23× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,976.8 | 14,625.3 | 1.22× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,213.2 | 9,997.9 | 1.22× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,241.1 | 1,508.2 | 1.22× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,695.2 | 23,752.0 | 1.21× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,148.4 | 23,029.8 | 1.20× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,656.6 | 10,385.5 | 1.20× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,156.4 | 24,103.0 | 1.20× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 501.5 | 599.6 | 1.20× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,743.2 | 23,582.0 | 1.19× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 41,871.6 | 49,956.8 | 1.19× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,815.4 | 4,551.4 | 1.19× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 565.9 | 669.0 | 1.18× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,373.6 | 26,406.8 | 1.18× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,881.0 | 9,301.1 | 1.18× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,480.0 | 26,400.4 | 1.17× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,965.4 | 26,942.6 | 1.17× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,774.8 | 26,714.0 | 1.17× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 469.7 | 550.7 | 1.17× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,557.6 | 24,084.8 | 1.17× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 661,661.2 | 772,717.4 | 1.17× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 628.0 | 726.7 | 1.16× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 543.3 | 628.2 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,032.4 | 23,069.8 | 1.15× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,776.6 | 10,076.3 | 1.15× slower |
| Column-major output: bitwise xor **NumPy wins** | 16 × 8, int64, transposed | 587.5 | 673.7 | 1.15× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,745.2 | 10,016.8 | 1.15× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,784.3 | 6,602.8 | 1.14× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 562.5 | 641.8 | 1.14× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,189.5 | 11,605.4 | 1.14× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,815.0 | 27,098.8 | 1.14× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,821.0 | 27,103.0 | 1.14× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,846.6 | 27,098.2 | 1.14× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,692.0 | 25,782.4 | 1.14× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,889.2 | 27,080.6 | 1.13× slower |
| Arguments: interp boundaries **NumPy wins** | 512 elements | 3,093.6 | 3,506.7 | 1.13× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,564.6 | 25,549.8 | 1.13× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,788.2 | 25,780.4 | 1.13× slower |
| Column-major output: add **NumPy wins** | 16 × 8, int64, transposed | 590.4 | 667.5 | 1.13× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 564.8 | 637.5 | 1.13× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 580.2 | 654.9 | 1.13× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,439.0 | 23,067.6 | 1.13× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 721,145.4 | 813,158.8 | 1.13× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,286.4 | 26,217.6 | 1.13× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,815.8 | 6,546.4 | 1.13× slower |
| unique **NumPy wins** | 1,024 elements | 10,383.0 | 11,686.0 | 1.13× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 542.9 | 609.8 | 1.12× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,379.8 | 22,871.0 | 1.12× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,455.4 | 2,746.0 | 1.12× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 672.2 | 750.5 | 1.12× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 573.9 | 640.6 | 1.12× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 665,169.8 | 742,061.2 | 1.12× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,076.4 | 25,718.4 | 1.11× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,629.0 | 22,983.0 | 1.11× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,706.2 | 10,813.5 | 1.11× slower |
| Column-major output: bitwise and **NumPy wins** | 16 × 8, int64, transposed | 516.5 | 574.4 | 1.11× slower |
| Column-major output: bitwise or **NumPy wins** | 16 × 8, int64, transposed | 603.4 | 670.8 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,115.6 | 25,694.4 | 1.11× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,098.8 | 25,597.4 | 1.11× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 549.5 | 607.2 | 1.11× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 829,668.4 | 915,215.0 | 1.10× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 555.8 | 612.7 | 1.10× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,881.0 | 10,874.6 | 1.10× slower |
| Column-major output: add **NumPy wins** | 16 × 8, float64, transposed | 526.3 | 578.9 | 1.10× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 617.0 | 676.9 | 1.10× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,939.4 | 25,108.4 | 1.09× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 653.3 | 713.9 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,683.3 | 4,024.5 | 1.09× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,214.0 | 26,451.8 | 1.09× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 562.7 | 612.8 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,246.4 | 22,014.8 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,633.8 | 27,869.0 | 1.09× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,760.2 | 27,981.6 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,732.4 | 25,771.6 | 1.09× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 835,643.8 | 907,073.9 | 1.09× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 837,937.0 | 908,960.0 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,767.4 | 27,893.8 | 1.08× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,015.4 | 14,085.1 | 1.08× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 849,003.1 | 915,926.6 | 1.08× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 634.5 | 683.4 | 1.08× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 10,050.0 | 10,819.8 | 1.08× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,896.9 | 10,654.8 | 1.08× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,563.0 | 27,507.2 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,463.8 | 69,325.2 | 1.08× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 677.3 | 728.3 | 1.08× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 687.9 | 739.2 | 1.07× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 566.3 | 608.5 | 1.07× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed, column-major output | 524.1 | 562.8 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,369.8 | 33,675.4 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 641.8 | 688.7 | 1.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,821.0 | 22,339.2 | 1.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,723.4 | 24,369.8 | 1.07× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 1,227.2 | 1,315.3 | 1.07× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,983.8 | 25,697.2 | 1.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,974.6 | 25,664.2 | 1.07× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 643.4 | 688.7 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,327.8 | 34,596.8 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,193.2 | 14,107.7 | 1.07× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 640.5 | 684.7 | 1.07× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,852.8 | 24,401.2 | 1.07× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,208.4 | 14,100.4 | 1.07× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,095.4 | 9,705.5 | 1.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,869.0 | 24,398.2 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,764.2 | 24,285.4 | 1.07× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,001.6 | 13,864.3 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,038.6 | 61,791.6 | 1.06× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,742.2 | 31,653.6 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,589.8 | 27,232.2 | 1.06× slower |
| Strided predicates: isnan **NumPy wins** | 16 × 8, float64, transposed, column-major output | 401.9 | 427.7 | 1.06× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,358.4 | 68,470.4 | 1.06× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 615.2 | 653.7 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 677.7 | 720.0 | 1.06× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,298.0 | 6,686.0 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,047.6 | 47,806.2 | 1.06× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,153.1 | 6,525.0 | 1.06× slower |
| stack: rank 3, int64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 108,124.4 | 114,610.7 | 1.06× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,049.8 | 13,828.0 | 1.06× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 747.7 | 792.3 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 687.4 | 728.1 | 1.06× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 653.4 | 692.1 | 1.06× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,693.2 | 30,384.6 | 1.06× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,412.3 | 6,788.4 | 1.06× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 63,377.8 | 67,047.8 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 658.5 | 696.6 | 1.06× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 63,817.0 | 67,448.4 | 1.06× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 605.8 | 639.3 | 1.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,753.8 | 30,336.6 | 1.06× slower |
| stack: rank 3, float64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 105,027.7 | 110,782.3 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 30,216.6 | 31,864.2 | 1.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,593.2 | 26,980.6 | 1.05× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 3,749.9 | 3,943.4 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.1 | 86.4 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.1 | 86.3 | 1.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,511.6 | 26,814.2 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,929.8 | 48,229.4 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,438.2 | 26,706.4 | 1.05× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,598.4 | 47,808.4 | 1.05× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 464.8 | 486.9 | 1.05× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 672.5 | 704.2 | 1.05× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 616.6 | 645.6 | 1.05× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,092.6 | 34,631.6 | 1.05× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 714.0 | 746.9 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,473.2 | 55,930.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,112.2 | 48,168.0 | 1.04× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 623.4 | 651.2 | 1.04× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,350.7 | 6,630.3 | 1.04× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,681.4 | 46,643.4 | 1.04× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 56,984.2 | 59,474.4 | 1.04× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 54,091.8 | 56,442.4 | 1.04× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,109.6 | 60,585.6 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 60,152.0 | 62,700.6 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 676.0 | 703.7 | 1.04× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 640.1 | 665.8 | 1.04× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,044.1 | 13,561.6 | 1.04× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,721.0 | 10,105.1 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,832.0 | 31,009.6 | 1.04× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,968.3 | 13,475.5 | 1.04× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,711.0 | 86,976.6 | 1.04× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 602.0 | 625.3 | 1.04× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 556.8 | 577.8 | 1.04× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,775.3 | 10,131.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 86.0 | 1.04× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 756,263.2 | 782,725.4 | 1.03× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,284.4 | 6,502.1 | 1.03× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,385.0 | 30,372.2 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,784.6 | 32,844.2 | 1.03× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 636.0 | 656.7 | 1.03× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 84,145.0 | 86,869.7 | 1.03× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 646.0 | 666.4 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,276.4 | 46,703.6 | 1.03× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,892.1 | 25,674.8 | 1.03× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,418.4 | 55,090.4 | 1.03× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 705.3 | 727.3 | 1.03× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,165.0 | 9,446.3 | 1.03× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,737.0 | 87,328.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 86.1 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 60,395.4 | 62,185.4 | 1.03× slower |
| stack: rank 3, int64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 84,905.0 | 87,409.7 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,683.4 | 33,639.6 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,349.6 | 47,696.4 | 1.03× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,908.7 | 11,213.7 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 565.3 | 581.0 | 1.03× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,386.2 | 14,785.9 | 1.03× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,792.6 | 29,591.6 | 1.03× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 80,998.7 | 83,239.7 | 1.03× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,136.0 | 11,443.2 | 1.03× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 16,004.7 | 16,444.3 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,732.2 | 33,621.4 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 531,152.8 | 545,134.7 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 65,026.2 | 66,721.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,709.6 | 29,445.8 | 1.03× slower |
| stack: rank 3, float64, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 92,458.1 | 94,810.0 | 1.03× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 54,306.8 | 55,686.0 | 1.03× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 65,664.4 | 67,327.2 | 1.03× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 781,942.9 | 801,436.4 | 1.02× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,044.6 | 11,319.3 | 1.02× slower |
| ravel multi index **NumPy wins** | 3 elements | 966.4 | 990.1 | 1.02× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,808.6 | 40,740.6 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 532,411.1 | 544,852.5 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 532.3 | 544.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,336.7 | 76,055.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,009.2 | 67,522.4 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 680.8 | 696.2 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 238,631.6 | 243,979.4 | 1.02× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,069.3 | 17,444.1 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,617.2 | 47,576.4 | 1.02× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 39,848.0 | 40,653.9 | 1.02× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 64,807.8 | 66,099.6 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,795.4 | 76,240.0 | 1.02× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,181.7 | 11,397.5 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,457.4 | 10,655.8 | 1.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 61,023.8 | 62,170.2 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,504.6 | 75,890.3 | 1.02× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 4,636.7 | 4,722.7 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 722.6 | 735.9 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 531,778.2 | 541,507.8 | 1.02× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,186.3 | 11,386.1 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,803.1 | 76,131.0 | 1.02× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,224.7 | 13,458.1 | 1.02× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,988.0 | 40,678.3 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 677.5 | 689.2 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,583.3 | 74,818.3 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 54,381.6 | 55,283.0 | 1.02× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 240,253.2 | 243,955.2 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 541,628.4 | 549,840.4 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 704.0 | 714.2 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,606.3 | 6,696.7 | 1.01× slower |
| stack: rank 3, int64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 81,363.7 | 82,437.6 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,097.4 | 11,243.6 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,855.7 | 74,792.3 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 649.7 | 657.7 | 1.01× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,322.3 | 11,458.3 | 1.01× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,885.7 | 40,334.6 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,563.4 | 32,924.6 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,525.8 | 10,638.4 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 50,767.6 | 51,290.0 | 1.01× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 711.0 | 718.2 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,835.0 | 74,516.7 | 1.01× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,910.7 | 40,211.3 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 55,479.2 | 55,889.4 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,182.6 | 74,705.0 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 691.6 | 696.3 | 1.01× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,829.3 | 40,067.4 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,757.0 | 32,926.8 | 1.01× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,290.3 | 10,343.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.2 | 47.4 | 1.00× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,572.2 | 10,613.2 | 1.00× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,578.3 | 10,618.5 | 1.00× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,930.6 | 40,075.4 | 1.00× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,414.5 | 19,471.0 | 1.00× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,642.5 | 4,654.9 | 1.00× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 716.3 | 718.2 | 1.00× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 52,875.0 | 52,943.8 | 1.00× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 696.1 | 695.5 | 1.00× faster |
| squared length | 16,384 values, stepped bool | 5,868.1 | 5,858.8 | 1.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,279.8 | 4,270.0 | 1.00× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 696.7 | 694.0 | 1.00× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,231.2 | 114,776.0 | 1.00× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 109,211.0 | 108,757.0 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,372.6 | 114,848.4 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,613.9 | 21,514.6 | 1.00× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,292.4 | 11,239.8 | 1.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,265.8 | 4,245.7 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,425.5 | 26,291.3 | 1.01× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 11,358.2 | 11,297.6 | 1.01× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,869.9 | 14,789.0 | 1.01× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,483.7 | 11,417.5 | 1.01× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 698.6 | 693.8 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 160,037.8 | 158,841.2 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,266.0 | 11,171.3 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,248.5 | 10,157.1 | 1.01× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,896.0 | 40,515.6 | 1.01× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,429.7 | 3,396.2 | 1.01× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,770.5 | 9,664.7 | 1.01× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 579.8 | 573.5 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,043.5 | 20,815.0 | 1.01× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 771,017.0 | 762,582.0 | 1.01× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,369.9 | 11,241.5 | 1.01× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,486.1 | 4,435.3 | 1.01× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 704.7 | 696.6 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,819.6 | 40,348.0 | 1.01× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,818.9 | 40,339.0 | 1.01× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,372.4 | 48,786.9 | 1.01× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,333.1 | 14,145.9 | 1.01× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 500.3 | 493.2 | 1.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 24,284.0 | 23,940.3 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,175.0 | 16,910.5 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 123,127.6 | 121,223.8 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,599.7 | 14,369.4 | 1.02× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,062.8 | 10,876.3 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,889.9 | 24,463.8 | 1.02× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 79,518.0 | 78,144.7 | 1.02× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,357,001.8 | 1,333,399.2 | 1.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 79,759.6 | 78,340.0 | 1.02× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 603.0 | 592.2 | 1.02× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 14,639.9 | 14,372.7 | 1.02× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,513.3 | 14,248.3 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 98,471.7 | 96,657.4 | 1.02× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,358,870.2 | 1,332,365.8 | 1.02× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,929.7 | 50,905.7 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 14,746.0 | 14,453.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 116,066.2 | 113,745.6 | 1.02× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,007.7 | 16,648.9 | 1.02× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,686.7 | 14,363.4 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,236.5 | 49,130.5 | 1.02× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 62,636.4 | 61,155.4 | 1.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 109,992.6 | 107,339.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,395.0 | 40,390.5 | 1.02× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 67,185.0 | 65,551.3 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,763.5 | 12,451.2 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 293,112.8 | 285,880.1 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 14,055.7 | 13,707.6 | 1.03× faster |
| tan | 1,024 elements | 8,131.1 | 7,928.6 | 1.03× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,741.2 | 14,373.0 | 1.03× faster |
| arcsinh | 1,024 elements | 17,042.3 | 16,614.3 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,512.8 | 11,222.5 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,435.1 | 49,158.0 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,784.0 | 8,558.4 | 1.03× faster |
| power | 1,024 elements | 16,143.6 | 15,727.6 | 1.03× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,726.9 | 14,343.6 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,499.6 | 59,897.8 | 1.03× faster |
| sinh | 1,024 elements | 13,932.3 | 13,567.9 | 1.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,362,182.4 | 1,326,417.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,057.6 | 21,472.0 | 1.03× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,383.0 | 49,030.3 | 1.03× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,758.2 | 14,360.9 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,516.5 | 11,203.0 | 1.03× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 67,484.6 | 65,641.7 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,848.6 | 8,605.0 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,024.6 | 24,329.6 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,233.4 | 121,736.6 | 1.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,881.3 | 64,029.3 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 48.3 | 46.9 | 1.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,770.6 | 31,820.0 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,245.4 | 121,522.2 | 1.03× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 564.3 | 547.4 | 1.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,148.7 | 63,168.4 | 1.03× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 14,579.0 | 14,134.2 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,060.0 | 19,445.9 | 1.03× faster |
| Contour: minimum identical | 16,384 elements | 5,245.8 | 5,083.6 | 1.03× faster |
| arctan2 | 1,024 elements | 16,706.6 | 16,187.7 | 1.03× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,769.2 | 14,308.7 | 1.03× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,518.1 | 1,470.2 | 1.03× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,781.8 | 9,473.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 67,254.1 | 65,128.6 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 14,586.3 | 14,119.4 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,427.3 | 13,963.7 | 1.03× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 124,315.2 | 120,261.2 | 1.03× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 227,377.4 | 219,924.7 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 124,478.8 | 120,298.8 | 1.03× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 67,229.0 | 64,965.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,466.2 | 20,733.1 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,620.0 | 14,118.4 | 1.04× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 14,565.0 | 14,042.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,949.0 | 24,046.9 | 1.04× faster |
| sin | 1,024 elements | 6,807.1 | 6,558.3 | 1.04× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 33,421.4 | 32,187.7 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,872.9 | 11,433.0 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,670.3 | 11,231.2 | 1.04× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 646.5 | 622.2 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,654.0 | 21,788.1 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 67,223.3 | 64,646.3 | 1.04× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,669.1 | 14,106.6 | 1.04× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 67,343.6 | 64,759.7 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,017.4 | 10,591.8 | 1.04× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,208.3 | 4,045.3 | 1.04× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,361.4 | 49,354.7 | 1.04× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 441.2 | 424.0 | 1.04× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,285.0 | 62,717.4 | 1.04× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 14,803.5 | 14,211.5 | 1.04× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 66,678.7 | 63,994.4 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,751.6 | 14,143.4 | 1.04× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,388,041.8 | 1,329,549.0 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,129.2 | 112,154.6 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,853.6 | 2,732.4 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,570.4 | 120,230.2 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 10,993.8 | 10,525.2 | 1.04× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 444.3 | 425.3 | 1.04× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 698.7 | 668.6 | 1.04× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 702.1 | 671.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 203.3 | 1.05× faster |
| expm1 | 1,024 elements | 7,515.4 | 7,177.1 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,692.0 | 64,603.1 | 1.05× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 604,776.8 | 576,775.4 | 1.05× faster |
| Contour: minimum identical | 10,000 elements | 2,953.7 | 2,816.4 | 1.05× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 14,824.1 | 14,125.9 | 1.05× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 700.9 | 667.8 | 1.05× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,641.2 | 13,945.6 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,805.1 | 20,765.9 | 1.05× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 14,838.0 | 14,126.6 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,914.0 | 119,860.4 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 161,070.8 | 153,321.4 | 1.05× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 11,016.4 | 10,482.4 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,773.7 | 11,201.8 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,456.7 | 91,760.0 | 1.05× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,879.1 | 11,297.8 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,043.7 | 31,426.4 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,932.6 | 118,754.0 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,704.2 | 8,265.0 | 1.05× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 34,740.3 | 32,979.6 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,497.5 | 24,204.0 | 1.05× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 614.0 | 582.7 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,654.8 | 13,902.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,842.0 | 63,405.7 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,806.0 | 16,887.0 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,059.2 | 10,486.1 | 1.05× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,929.5 | 24,584.7 | 1.05× faster |
| log | 1,024 elements | 6,131.1 | 5,811.5 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,527.0 | 90,501.0 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 67,194.7 | 63,631.0 | 1.06× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 605,467.4 | 573,261.4 | 1.06× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,851.6 | 14,054.2 | 1.06× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,313.3 | 9,758.6 | 1.06× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 572.9 | 542.0 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,922.2 | 111,419.0 | 1.06× faster |
| log1p | 1,024 elements | 8,392.5 | 7,924.9 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,465.7 | 8,933.5 | 1.06× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,538.9 | 15,606.6 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,626.1 | 26,058.4 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,099.9 | 19,900.5 | 1.06× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,756.9 | 8,243.6 | 1.06× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 117,843.0 | 110,930.6 | 1.06× faster |
| pow | 1,024 elements | 16,749.7 | 15,747.4 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,086.8 | 10,421.6 | 1.06× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,264.5 | 21,863.1 | 1.06× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,092,267.4 | 1,025,739.0 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,267.1 | 10,578.8 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 702.1 | 658.4 | 1.07× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 704.2 | 660.4 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,892.7 | 11,152.6 | 1.07× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,187.0 | 10,484.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,811.6 | 12,934.0 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,103.0 | 23,502.0 | 1.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,719.9 | 24,068.0 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,764.2 | 10,072.4 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,804.9 | 37,241.8 | 1.07× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 530.3 | 495.8 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,529.6 | 23,844.3 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,030.5 | 16,839.5 | 1.07× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,309.8 | 3,090.9 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,037.5 | 16,839.5 | 1.07× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,255.4 | 21,709.8 | 1.07× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 701.0 | 654.4 | 1.07× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,203,416.8 | 1,123,059.4 | 1.07× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,340.4 | 21,780.2 | 1.07× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,068.1 | 14,054.1 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,616.9 | 17,361.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,312.0 | 17,971.5 | 1.07× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,331.1 | 18,913.2 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,647.7 | 12,688.7 | 1.08× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 24,207.0 | 22,504.3 | 1.08× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,695.1 | 4,364.7 | 1.08× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 767.8 | 713.5 | 1.08× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,629.3 | 2,442.5 | 1.08× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,940.0 | 63,075.4 | 1.08× faster |
| arctan | 1,024 elements | 6,299.3 | 5,842.6 | 1.08× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 602.4 | 558.7 | 1.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,599.0 | 21,873.3 | 1.08× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 25,648.3 | 23,742.7 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,082.1 | 13,956.6 | 1.08× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,107,510.0 | 1,024,448.6 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,678.7 | 23,736.7 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 12,206.2 | 11,280.6 | 1.08× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 635.6 | 587.2 | 1.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,048.6 | 23,104.6 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,372.1 | 24,317.8 | 1.08× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 652.3 | 601.3 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,127.0 | 17,631.1 | 1.08× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,506.0 | 18,901.8 | 1.08× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 593.8 | 547.3 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 26,000.4 | 23,958.3 | 1.09× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 266.7 | 245.7 | 1.09× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 733.0 | 674.6 | 1.09× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 765.3 | 703.8 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,310.1 | 26,033.4 | 1.09× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,177.6 | 8,438.1 | 1.09× faster |
| arccos | 1,024 elements | 6,361.4 | 5,843.6 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,005.5 | 8,272.2 | 1.09× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,486.7 | 1,365.5 | 1.09× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 232,164.4 | 213,057.7 | 1.09× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,824.6 | 9,933.7 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,174.0 | 57,952.1 | 1.09× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 647.0 | 593.4 | 1.09× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,168.0 | 23,057.3 | 1.09× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 35,771.0 | 32,751.7 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,918.0 | 17,315.5 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 4,023.4 | 3,679.8 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,783.1 | 19,917.5 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,050.6 | 19,229.0 | 1.09× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,691.8 | 14,326.8 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,599.1 | 63,518.3 | 1.10× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,029.1 | 938.9 | 1.10× faster |
| Arguments: tobytes order | 512 × 3, float64 | 955.5 | 871.4 | 1.10× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,443.2 | 3,139.5 | 1.10× faster |
| Arguments: tobytes order | 8 × 3, float64 | 359.3 | 327.5 | 1.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,255.0 | 23,007.0 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,605.9 | 9,661.4 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,890.5 | 1,722.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,626.9 | 1,480.1 | 1.10× faster |
| log10 | 1,024 elements | 9,432.5 | 8,572.0 | 1.10× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 67,086.7 | 60,962.7 | 1.10× faster |
| Contour: bound column add | 1,000 × 2, float64 | 815.5 | 740.5 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.0 | 123.5 | 1.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,449.0 | 23,085.3 | 1.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 98,437.3 | 89,216.2 | 1.10× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,466.0 | 3,141.2 | 1.10× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,128,790.8 | 1,022,900.2 | 1.10× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,623.4 | 31,337.0 | 1.10× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,910.4 | 15,303.9 | 1.10× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 720.3 | 651.8 | 1.11× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 670.2 | 606.4 | 1.11× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 765.4 | 692.5 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 888.9 | 804.0 | 1.11× faster |
| bincount | 1,024 elements | 1,345.4 | 1,216.5 | 1.11× faster |
| searchsorted | 1,024 elements | 13,696.0 | 12,380.5 | 1.11× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 767.6 | 693.7 | 1.11× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,835.1 | 9,776.6 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 26,049.3 | 23,492.8 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,182.4 | 24,514.3 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,488.2 | 3,143.6 | 1.11× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,467.2 | 1,321.7 | 1.11× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,486.6 | 1,337.0 | 1.11× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 546,937.0 | 491,512.4 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.1 | 111.3 | 1.11× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,720.1 | 10,514.2 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,408.6 | 20,986.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 285.7 | 256.1 | 1.12× faster |
| log2 | 1,024 elements | 7,573.9 | 6,785.1 | 1.12× faster |
| arcsin | 1,024 elements | 6,284.3 | 5,628.5 | 1.12× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,271.7 | 2,930.1 | 1.12× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,145,696.4 | 1,025,773.2 | 1.12× faster |
| cos | 1,024 elements | 7,600.6 | 6,804.6 | 1.12× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 725.7 | 649.0 | 1.12× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,543.0 | 14,794.1 | 1.12× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,463.0 | 6,672.3 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,442.0 | 22,732.3 | 1.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,190.1 | 20,701.1 | 1.12× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,800.8 | 27,490.9 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 25,425.3 | 22,672.7 | 1.12× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,519.7 | 12,045.4 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,837.1 | 23,884.4 | 1.12× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,458.4 | 2,185.6 | 1.12× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,310.1 | 25,154.9 | 1.13× faster |
| Array method: tolist | 3 elements | 125.1 | 111.1 | 1.13× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,410.4 | 20,792.6 | 1.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,252.0 | 1,112.0 | 1.13× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,192.3 | 1,058.7 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,693.5 | 19,247.5 | 1.13× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,119.2 | 12,510.1 | 1.13× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,107.8 | 12,493.9 | 1.13× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,556.0 | 6,680.4 | 1.13× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,449.9 | 18,962.5 | 1.13× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,149.5 | 13,390.9 | 1.13× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,248.8 | 1,103.8 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,809.0 | 22,803.0 | 1.13× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 15,988.1 | 14,118.5 | 1.13× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,817.9 | 14,836.6 | 1.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,206.5 | 13,395.6 | 1.14× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,342.9 | 13,508.0 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,347.6 | 23,195.9 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 987.6 | 869.4 | 1.14× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,607.4 | 11,976.4 | 1.14× faster |
| Array method: transpose | 3 elements | 235.9 | 207.4 | 1.14× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,180,878.8 | 1,037,950.6 | 1.14× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 744.3 | 654.2 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 969.0 | 851.0 | 1.14× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,521.9 | 11,865.4 | 1.14× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,407.4 | 13,519.1 | 1.14× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,038.9 | 12,316.0 | 1.14× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,203,892.4 | 1,054,682.8 | 1.14× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,604.1 | 3,154.7 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,073.1 | 939.0 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 26,025.3 | 22,748.3 | 1.14× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 562,077.8 | 491,092.6 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,118.1 | 976.5 | 1.14× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,042.0 | 12,253.0 | 1.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,854.8 | 19,938.8 | 1.15× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,157.4 | 1,881.9 | 1.15× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,533.9 | 19,648.7 | 1.15× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,650.4 | 6,668.6 | 1.15× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,152.6 | 1,876.0 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,955.5 | 14,763.4 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 120.7 | 1.15× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 19,378.0 | 16,804.0 | 1.15× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,033.4 | 8,693.4 | 1.15× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,514.4 | 21,239.7 | 1.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,880.1 | 19,812.0 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,581.1 | 7,428.6 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,682.0 | 11,844.5 | 1.16× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,180.3 | 1,884.2 | 1.16× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,132.6 | 12,206.2 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,205,223.8 | 1,040,693.0 | 1.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,914.8 | 7,694.6 | 1.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,205.1 | 2,765.6 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.9 | 178.3 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,594.4 | 21,139.9 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 128.8 | 110.5 | 1.16× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 558,329.2 | 479,225.2 | 1.17× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 512.9 | 440.1 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.2 | 119.4 | 1.17× faster |
| Array method: transpose | 1,024 elements | 234.0 | 199.8 | 1.17× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,267.4 | 12,166.8 | 1.17× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,223.4 | 19,803.1 | 1.17× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,088.3 | 8,598.0 | 1.17× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,274.7 | 17,277.3 | 1.17× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 56,531.7 | 48,145.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 953.6 | 810.0 | 1.18× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,291.9 | 12,139.9 | 1.18× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 506.8 | 430.4 | 1.18× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,279.4 | 12,127.9 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 11,898.3 | 10,084.2 | 1.18× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 728.1 | 617.0 | 1.18× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,273.5 | 12,094.6 | 1.18× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 743.8 | 629.3 | 1.18× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,110.1 | 8,550.5 | 1.18× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 19,359.0 | 16,363.3 | 1.18× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 563,698.0 | 476,383.8 | 1.18× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,368.5 | 12,140.9 | 1.18× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,934.9 | 8,381.4 | 1.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,951.6 | 8,388.1 | 1.19× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,014.1 | 854.5 | 1.19× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 743.9 | 626.7 | 1.19× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,122.3 | 8,521.4 | 1.19× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,340.2 | 12,070.0 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 967.1 | 813.5 | 1.19× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 11,947.2 | 10,044.0 | 1.19× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,236.6 | 8,601.6 | 1.19× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 35,106.8 | 29,491.6 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,576.5 | 14,765.1 | 1.19× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,729.0 | 59,387.6 | 1.19× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 97,161.8 | 81,508.2 | 1.19× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 56,428.6 | 47,251.0 | 1.19× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,380.7 | 17,898.3 | 1.19× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,612.3 | 9,708.4 | 1.20× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 729.6 | 608.6 | 1.20× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,350.7 | 1,958.7 | 1.20× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,090.4 | 59,177.4 | 1.20× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,398.3 | 5,325.4 | 1.20× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 687.7 | 571.2 | 1.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,108.7 | 60,712.4 | 1.20× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,413.2 | 2,834.1 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,036.0 | 860.0 | 1.20× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 739.4 | 613.2 | 1.21× faster |
| Contour: minimum identical | 4,096 elements | 1,499.0 | 1,242.9 | 1.21× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 470.1 | 389.6 | 1.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,241.5 | 11,801.7 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.8 | 89.3 | 1.21× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 473.2 | 392.1 | 1.21× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,890.3 | 9,849.3 | 1.21× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 474.8 | 393.2 | 1.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,977.7 | 9,914.9 | 1.21× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,376.6 | 11,900.0 | 1.21× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,085.8 | 1,726.1 | 1.21× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 473.4 | 391.6 | 1.21× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 470.6 | 389.0 | 1.21× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,600.7 | 6,280.8 | 1.21× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 472.0 | 390.0 | 1.21× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,236.9 | 8,457.3 | 1.21× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 470.2 | 388.1 | 1.21× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,242.6 | 8,447.8 | 1.21× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 472.0 | 389.0 | 1.21× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 20,031.1 | 16,505.1 | 1.21× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,862.4 | 28,711.8 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 144.1 | 1.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,270.9 | 11,742.6 | 1.22× faster |
| exp | 1,024 elements | 6,111.0 | 5,025.7 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,143.8 | 2,584.7 | 1.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,364.6 | 2,764.4 | 1.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,252.7 | 8,419.8 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,452.8 | 6,110.6 | 1.22× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,499.3 | 6,124.0 | 1.22× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 333,658.8 | 272,446.6 | 1.22× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,711.5 | 12,010.9 | 1.22× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,557.4 | 1,271.5 | 1.22× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,350,468.8 | 1,102,464.0 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,480.9 | 11,820.8 | 1.23× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 480.9 | 392.5 | 1.23× faster |
| Arguments: identity dtype | 512 × 512, int64 | 46,800.1 | 38,189.0 | 1.23× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,222.0 | 1,812.4 | 1.23× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 709.0 | 577.9 | 1.23× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.6 | 589.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,060.2 | 9,811.5 | 1.23× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,603.2 | 6,183.2 | 1.23× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,817.7 | 8,796.3 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,747.2 | 3,043.6 | 1.23× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,231.4 | 1,812.3 | 1.23× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 338,552.2 | 274,937.6 | 1.23× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,750.2 | 29,021.8 | 1.23× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,566.4 | 8,575.1 | 1.23× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,551.4 | 20,724.0 | 1.23× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 556.7 | 451.5 | 1.23× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,812.6 | 8,758.6 | 1.23× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 483.1 | 391.3 | 1.23× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,219.3 | 8,276.4 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,186.7 | 8,249.3 | 1.23× faster |
| take | 1,024 elements | 2,363.3 | 1,913.5 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 975.1 | 789.1 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,210.4 | 2,597.5 | 1.24× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,082.7 | 8,157.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,070.0 | 9,764.5 | 1.24× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,835.9 | 8,758.3 | 1.24× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 482.0 | 389.2 | 1.24× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 482.6 | 389.3 | 1.24× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,254.8 | 1,818.7 | 1.24× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,764.8 | 10,293.7 | 1.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 715.8 | 577.2 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,253.3 | 8,267.3 | 1.24× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,850.5 | 8,742.3 | 1.24× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,688.5 | 8,603.5 | 1.24× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,113.6 | 252,915.4 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 717.9 | 575.9 | 1.25× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,383.1 | 46,018.4 | 1.25× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,289.5 | 5,043.6 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 721.0 | 1.25× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,471.3 | 46,023.3 | 1.25× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 483.2 | 386.7 | 1.25× faster |
| Arguments: bincount minlength | 512 elements | 938.5 | 750.9 | 1.25× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 318,725.0 | 254,704.4 | 1.25× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,959.8 | 10,349.4 | 1.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,730.6 | 9,362.2 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 726.2 | 578.9 | 1.25× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,343.0 | 55,128.7 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 69,888.7 | 55,546.0 | 1.26× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,600.7 | 55,274.7 | 1.26× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,555.4 | 55,238.3 | 1.26× faster |
| Arguments: ravel multi index modes | 8 elements | 1,059.5 | 840.7 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,197.4 | 2,536.1 | 1.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 726.8 | 576.1 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,481.8 | 9,891.6 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,461.1 | 9,870.5 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,974.9 | 6,297.0 | 1.27× faster |
| in-place power | 1,024 elements | 872.0 | 687.1 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.5 | 1,104.5 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,395,437.8 | 1,096,894.0 | 1.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,458.0 | 19,991.3 | 1.27× faster |
| Contour: add row in-place | 31 × 3, float64 | 953.1 | 747.5 | 1.28× faster |
| integer power | 1,024 elements, int64 | 2,350.6 | 1,842.4 | 1.28× faster |
| Contour: add row in-place | 32 × 3, float64 | 955.6 | 748.2 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,135.1 | 7,147.3 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,732.5 | 9,951.0 | 1.28× faster |
| integer pow | 1,024 elements, int64 | 2,351.2 | 1,836.9 | 1.28× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 531,650.8 | 415,110.2 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,157.4 | 7,149.9 | 1.28× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,846.5 | 6,124.1 | 1.28× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,660.3 | 6,757.6 | 1.28× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,713.7 | 6,796.1 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,757.1 | 9,945.2 | 1.28× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 644.2 | 502.2 | 1.28× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 555.0 | 432.6 | 1.28× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,401.0 | 29,144.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,177.0 | 2,467.5 | 1.29× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,174.9 | 911.8 | 1.29× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 543,203.2 | 421,447.4 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 498.6 | 386.3 | 1.29× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,630.1 | 8,226.4 | 1.29× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,707.5 | 6,738.5 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,279.6 | 50,495.3 | 1.29× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,391.2 | 1,074.6 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,837.4 | 2,961.5 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,307.3 | 2,552.0 | 1.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,933.4 | 6,890.2 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,046.8 | 806.7 | 1.30× faster |
| Contour: minimum identical | 2,048 elements | 872.3 | 671.7 | 1.30× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,702.8 | 6,695.9 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 491.9 | 378.4 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,955.9 | 6,889.1 | 1.30× faster |
| integer pow | 3 elements, int64 | 366.2 | 281.7 | 1.30× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,825.5 | 7,556.1 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,636.6 | 8,151.6 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,251.8 | 44,641.0 | 1.30× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,929.4 | 9,138.5 | 1.31× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,333.5 | 4,845.2 | 1.31× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.0 | 1,111.9 | 1.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,052.8 | 6,900.2 | 1.31× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,213.5 | 13,866.7 | 1.31× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,647.6 | 8,098.7 | 1.31× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,267.3 | 10,849.9 | 1.31× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,115.1 | 6,167.9 | 1.32× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,101.1 | 6,153.7 | 1.32× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,787.8 | 8,194.1 | 1.32× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,928.8 | 9,059.8 | 1.32× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.2 | 226.2 | 1.32× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 535,543.8 | 406,286.4 | 1.32× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,746.3 | 10,416.8 | 1.32× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,467.6 | 57,075.0 | 1.32× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,810.7 | 8,169.8 | 1.32× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,368.3 | 57,708.0 | 1.32× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 233,321.7 | 176,163.0 | 1.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,562.8 | 7,961.1 | 1.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,664.4 | 8,035.5 | 1.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,510.0 | 56,890.7 | 1.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,871.8 | 8,189.2 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,453.4 | 2,597.2 | 1.33× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,266.6 | 10,728.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 304.3 | 228.8 | 1.33× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 68,569.0 | 51,527.8 | 1.33× faster |
| sqrt | 1,024 elements | 1,171.3 | 879.4 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,058.8 | 794.7 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 117.3 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 306.9 | 230.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 305.5 | 229.0 | 1.33× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,785.4 | 10,328.6 | 1.33× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,140.1 | 13,586.5 | 1.34× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 51,572.0 | 38,572.8 | 1.34× faster |
| integer operator.power | 1,024 elements, int64 | 2,466.6 | 1,843.3 | 1.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 302.4 | 225.9 | 1.34× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,006.0 | 751.5 | 1.34× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,523.4 | 4,865.2 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,647.1 | 7,939.7 | 1.34× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 565,412.0 | 421,561.8 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,593.6 | 7,890.9 | 1.34× faster |
| Contour: add row in-place | 36 × 2, float64 | 974.6 | 725.4 | 1.34× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,029.2 | 765.6 | 1.34× faster |
| hypot | 1,024 elements | 9,095.0 | 6,756.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,459.0 | 1,083.7 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 263.8 | 195.9 | 1.35× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 236,026.3 | 174,994.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,341.1 | 1,733.7 | 1.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,243.7 | 56,382.7 | 1.35× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,899.3 | 13,973.4 | 1.35× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,012.6 | 748.7 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,462.3 | 2,555.8 | 1.35× faster |
| integer power | 3 elements, int64 | 381.7 | 281.6 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 310.3 | 228.9 | 1.36× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,106.9 | 5,976.6 | 1.36× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 491.9 | 362.4 | 1.36× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,457.3 | 4,756.0 | 1.36× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,940.9 | 7,321.1 | 1.36× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,852.8 | 1,364.4 | 1.36× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,502.1 | 9,201.8 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 8,767.9 | 6,444.5 | 1.36× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,379.4 | 6,145.4 | 1.36× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,081.3 | 1,526.4 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.4 | 106.6 | 1.36× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,327.1 | 7,565.5 | 1.37× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,762.8 | 51,742.8 | 1.37× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 268.6 | 196.4 | 1.37× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.7 | 1,724.8 | 1.37× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,197.1 | 2,331.8 | 1.37× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,713.9 | 15,070.5 | 1.37× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,180.3 | 5,950.5 | 1.37× faster |
| Array method: astype | 1,024 elements | 790.5 | 574.6 | 1.38× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 933.5 | 677.7 | 1.38× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,479.2 | 13,415.6 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,359.0 | 3,890.3 | 1.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,174.6 | 3,027.9 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 477.1 | 345.4 | 1.38× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 536.0 | 388.0 | 1.38× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,364.9 | 987.6 | 1.38× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,386.4 | 7,514.2 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,365.8 | 3,880.6 | 1.38× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,211.0 | 13,149.3 | 1.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,171.4 | 3,008.6 | 1.39× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 21,861.9 | 15,763.6 | 1.39× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 488.9 | 352.4 | 1.39× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 934.0 | 672.5 | 1.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 477.4 | 343.4 | 1.39× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 74,320.9 | 53,457.0 | 1.39× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,138.5 | 2,251.3 | 1.39× faster |
| Array method: ravel | 3 elements | 138.0 | 98.9 | 1.40× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 927.1 | 664.0 | 1.40× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,770.6 | 9,861.9 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.1 | 98.9 | 1.40× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,803.3 | 6,302.9 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,066.6 | 1,479.5 | 1.40× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,234.4 | 13,049.5 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 8,747.2 | 6,253.4 | 1.40× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,213.6 | 1,582.1 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,299.1 | 2,357.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,848.6 | 2,034.7 | 1.40× faster |
| power | 3 elements | 427.1 | 304.9 | 1.40× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,238.9 | 13,011.4 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.5 | 362.6 | 1.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,080.9 | 5,757.4 | 1.40× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,195.3 | 10,820.2 | 1.40× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,223.4 | 10,834.6 | 1.41× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,851.6 | 6,298.6 | 1.41× faster |
| random.seed | seed value | 1,382.7 | 982.9 | 1.41× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,407.8 | 4,550.4 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,220.1 | 6,526.9 | 1.41× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,616.8 | 13,146.7 | 1.42× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 427.4 | 301.8 | 1.42× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 429.6 | 302.8 | 1.42× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,938.2 | 9,114.9 | 1.42× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,331.3 | 4,457.6 | 1.42× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,649.7 | 1,160.6 | 1.42× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,800.6 | 6,182.5 | 1.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,211.7 | 6,470.4 | 1.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.5 | 265.1 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.5 | 344.4 | 1.42× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,166.7 | 5,725.6 | 1.43× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 336.6 | 236.0 | 1.43× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,849.3 | 6,190.3 | 1.43× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,041.7 | 9,118.3 | 1.43× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 446.8 | 312.2 | 1.43× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,850.2 | 6,177.9 | 1.43× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,849.4 | 8,962.0 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,749.0 | 1,219.9 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,230.9 | 6,436.4 | 1.43× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,556.7 | 4,571.7 | 1.43× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,586.9 | 3,198.0 | 1.43× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 970.9 | 675.2 | 1.44× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,581.0 | 3,184.8 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,861.9 | 1,987.5 | 1.44× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,127.3 | 8,415.1 | 1.44× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 969.4 | 672.6 | 1.44× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 495.6 | 343.7 | 1.44× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 786.3 | 545.3 | 1.44× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,816.0 | 13,737.3 | 1.44× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,600.5 | 3,188.7 | 1.44× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,453.7 | 7,244.1 | 1.44× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,358.5 | 3,711.7 | 1.44× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,325.4 | 917.2 | 1.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.2 | 372.4 | 1.45× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,528.8 | 3,133.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,992.4 | 8,296.3 | 1.45× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,268.5 | 877.2 | 1.45× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,643.7 | 50,912.3 | 1.45× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 319.5 | 220.8 | 1.45× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,294.9 | 5,730.6 | 1.45× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 439.7 | 303.8 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 857,713.6 | 592,481.4 | 1.45× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 441.3 | 304.8 | 1.45× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,989.2 | 6,208.6 | 1.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,068.4 | 6,259.9 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,233.0 | 8,435.5 | 1.45× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,000.2 | 6,205.9 | 1.45× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,757.2 | 6,038.2 | 1.45× faster |
| Arguments: unique equal nan | 512 elements | 11,006.8 | 7,588.7 | 1.45× faster |
| float64 | scalar 3 | 132.2 | 91.1 | 1.45× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.5 | 306.7 | 1.45× faster |
| pow | 3 elements | 445.7 | 306.7 | 1.45× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,303.4 | 896.3 | 1.45× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,866.6 | 4,032.9 | 1.45× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 448.1 | 307.9 | 1.46× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,555.9 | 2,441.9 | 1.46× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,568.2 | 3,129.5 | 1.46× faster |
| float64 | scalar 1,024 | 132.0 | 90.4 | 1.46× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,572.2 | 4,501.7 | 1.46× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.3 | 331.7 | 1.46× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,643.9 | 3,180.4 | 1.46× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,357.7 | 3,669.2 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,238.1 | 847.6 | 1.46× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,551.0 | 13,379.0 | 1.46× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 785.2 | 537.0 | 1.46× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 447.1 | 305.5 | 1.46× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,129.8 | 6,232.7 | 1.46× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,590.8 | 3,133.7 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,339.0 | 6,374.0 | 1.47× faster |
| arctan2 | 3 elements | 405.2 | 276.5 | 1.47× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,163.9 | 793.9 | 1.47× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,144.3 | 8,283.8 | 1.47× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,239,817.0 | 6,982,272.4 | 1.47× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 448.5 | 305.6 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,187.8 | 6,259.2 | 1.47× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 385,909.6 | 262,756.4 | 1.47× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 444.3 | 302.5 | 1.47× faster |
| fmin | 1,024 elements | 805.5 | 547.8 | 1.47× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.1 | 315.6 | 1.47× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.3 | 316.9 | 1.47× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,145.6 | 108,063.2 | 1.47× faster |
| true divide | 1,024 elements | 942.3 | 639.7 | 1.47× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.6 | 316.9 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,169.8 | 2,147.3 | 1.48× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,308.6 | 24,592.7 | 1.48× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,811.6 | 5,967.1 | 1.48× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,441.3 | 13,838.6 | 1.48× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,292.4 | 11,706.1 | 1.48× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,392.8 | 13,801.8 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,327.9 | 2,928.8 | 1.48× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.9 | 331.4 | 1.48× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 488.9 | 330.6 | 1.48× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,257.1 | 849.3 | 1.48× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.6 | 334.8 | 1.48× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,436.0 | 24,603.0 | 1.48× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,622.0 | 3,120.4 | 1.48× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.0 | 334.8 | 1.48× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 487.8 | 329.0 | 1.48× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 479.5 | 323.3 | 1.48× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.4 | 334.3 | 1.48× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 5,924.3 | 3,989.7 | 1.48× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.4 | 333.5 | 1.49× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,282.6 | 11,605.3 | 1.49× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.5 | 333.3 | 1.49× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.7 | 329.3 | 1.49× faster |
| where(condition): 1d | 8 elements | 370.9 | 248.8 | 1.49× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,902.8 | 71,001.8 | 1.49× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 492.7 | 330.2 | 1.49× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,322.3 | 885.1 | 1.49× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 69,765.7 | 46,677.0 | 1.49× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,905.6 | 9,967.2 | 1.50× faster |
| sqrt out **Below 2.0×** | 512 elements | 801.6 | 535.9 | 1.50× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,457.8 | 104,561.9 | 1.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,714.0 | 104,472.0 | 1.50× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,964.5 | 2,640.1 | 1.50× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 992.8 | 660.8 | 1.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,856.1 | 3,896.2 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,808.1 | 1,200.8 | 1.51× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,957.0 | 2,627.2 | 1.51× faster |
| signbit | 1,024 elements | 575.8 | 382.1 | 1.51× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 69,187.0 | 45,832.3 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,158.0 | 2,089.8 | 1.51× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,004.3 | 23,800.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,314.6 | 2,850.4 | 1.51× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,028.7 | 9,253.4 | 1.52× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 627.7 | 413.5 | 1.52× faster |
| Arguments: repeat counts | 8 × 3, float64 | 818.6 | 538.7 | 1.52× faster |
| divide | 1,024 elements | 969.0 | 637.5 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,830.7 | 1,204.4 | 1.52× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,071.4 | 23,719.7 | 1.52× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,434.5 | 942.7 | 1.52× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,302.4 | 13,340.8 | 1.52× faster |
| isclose | 128 × 128, strided int64, broadcast column | 72,322.9 | 47,483.3 | 1.52× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,088.0 | 5,966.4 | 1.52× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,608.7 | 8,270.0 | 1.52× faster |
| Array method: reshape | 3 elements | 237.8 | 155.8 | 1.53× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,352.9 | 4,160.9 | 1.53× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,966.7 | 13,062.0 | 1.53× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,894.2 | 4,506.0 | 1.53× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.6 | 289.1 | 1.53× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,903.3 | 3,855.1 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 83,436.8 | 54,482.1 | 1.53× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,929.3 | 70,471.4 | 1.53× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,493.8 | 3,574.7 | 1.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,164.4 | 4,006.3 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,870.2 | 9,005.2 | 1.54× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,576.4 | 2,321.7 | 1.54× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,275.0 | 3,421.0 | 1.54× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,627.0 | 13,367.8 | 1.54× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 962.9 | 623.7 | 1.54× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,917.5 | 4,478.5 | 1.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,868,340.4 | 7,033,057.4 | 1.55× faster |
| fmin.different | 1,024 elements | 766.2 | 495.7 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 527.2 | 340.8 | 1.55× faster |
| Arguments: empty dtype | 512 × 3, int64 | 321.1 | 207.5 | 1.55× faster |
| where(condition): 2d | 8 × 2 | 657.7 | 424.1 | 1.55× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 880.9 | 567.3 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 720.9 | 463.9 | 1.55× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,806.4 | 12,741.3 | 1.55× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 821.0 | 527.9 | 1.56× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,022.1 | 657.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 526.4 | 338.3 | 1.56× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,278.2 | 3,392.3 | 1.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 730.9 | 469.7 | 1.56× faster |
| Contour: same column | 10,000 × 2, float64 | 244.3 | 157.0 | 1.56× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,381.2 | 4,098.0 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 788.7 | 506.4 | 1.56× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,788.0 | 12,697.7 | 1.56× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,542.1 | 3,556.0 | 1.56× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,354.0 | 4,073.8 | 1.56× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,162.5 | 9,079.7 | 1.56× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 811.2 | 520.1 | 1.56× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,910.8 | 12,759.4 | 1.56× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 643.6 | 412.4 | 1.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,270,786.8 | 3,376,934.6 | 1.56× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,318.3 | 4,041.9 | 1.56× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,784.3 | 3,699.3 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 158,219.4 | 101,166.0 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 799.6 | 510.3 | 1.57× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 525.4 | 335.2 | 1.57× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,370.1 | 873.9 | 1.57× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 842.8 | 537.3 | 1.57× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 864.3 | 550.9 | 1.57× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,167.5 | 744.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,822.4 | 97,985.7 | 1.57× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,746.4 | 3,658.9 | 1.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,142.7 | 108,239.1 | 1.57× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,138.3 | 7,083.9 | 1.57× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 827.3 | 525.9 | 1.57× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 518.2 | 329.4 | 1.57× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,785.6 | 3,675.9 | 1.57× faster |
| squared length | 128 values, stepped bool | 280.1 | 177.7 | 1.58× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,364.6 | 865.7 | 1.58× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 619.2 | 392.6 | 1.58× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,379.8 | 3,408.3 | 1.58× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,873.1 | 3,717.9 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 158,154.9 | 100,063.4 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 13,905.6 | 8,794.1 | 1.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,068.6 | 675.6 | 1.58× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,877.0 | 3,714.8 | 1.58× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,141.3 | 7,042.3 | 1.58× faster |
| degrees | 3 elements | 326.9 | 206.6 | 1.58× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 489.2 | 309.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,751.1 | 8,683.0 | 1.58× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 801.6 | 506.1 | 1.58× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 870.8 | 549.6 | 1.58× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,353.3 | 854.0 | 1.58× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 372,296.7 | 234,876.1 | 1.59× faster |
| rad2deg | 3 elements | 328.4 | 207.1 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 161,465.0 | 101,791.4 | 1.59× faster |
| integer operator.power | 3 elements, int64 | 436.6 | 275.2 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,145.2 | 1,982.1 | 1.59× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,304.5 | 3,342.3 | 1.59× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 361,574.8 | 227,730.3 | 1.59× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,742.9 | 1,097.6 | 1.59× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,848.8 | 3,683.2 | 1.59× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,366.6 | 859.8 | 1.59× faster |
| Contour: same column | 1,000 × 2, float64 | 232.9 | 146.5 | 1.59× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,081.9 | 680.1 | 1.59× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,683.2 | 3,569.3 | 1.59× faster |
| Contour: same column | 40 × 2, float64 | 233.5 | 146.5 | 1.59× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 166,746.4 | 104,598.2 | 1.59× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,834.8 | 3,659.5 | 1.59× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,263.1 | 3,298.8 | 1.60× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 624.3 | 391.2 | 1.60× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 668.1 | 418.4 | 1.60× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 156,286.8 | 97,823.1 | 1.60× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 878.4 | 549.6 | 1.60× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 669.7 | 418.9 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,908.1 | 8,697.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,085.0 | 1,303.8 | 1.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,828.0 | 3,642.8 | 1.60× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 772.1 | 482.6 | 1.60× faster |
| equal | 1,024 elements | 547.3 | 342.0 | 1.60× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 629.5 | 393.3 | 1.60× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,706.8 | 3,564.4 | 1.60× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 768.4 | 479.8 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,931.9 | 8,697.6 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 781.2 | 487.6 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,218.0 | 8,867.9 | 1.60× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 164,877.8 | 102,825.3 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,501.5 | 935.6 | 1.60× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 777.8 | 484.5 | 1.61× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,285.7 | 3,915.2 | 1.61× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,406.2 | 875.7 | 1.61× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,884.4 | 3,660.1 | 1.61× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 762.6 | 474.3 | 1.61× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,881.5 | 3,657.5 | 1.61× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 667.3 | 414.2 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,205.7 | 94,412.0 | 1.61× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,873.0 | 3,642.6 | 1.61× faster |
| in-place power | 3 elements | 495.0 | 307.0 | 1.61× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,400.8 | 3,968.3 | 1.61× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 632.9 | 392.3 | 1.61× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,131.3 | 6,277.0 | 1.61× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 878.2 | 544.0 | 1.61× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,784.4 | 1,104.9 | 1.62× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 817.8 | 506.1 | 1.62× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 164,449.3 | 101,721.1 | 1.62× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 373,144.0 | 230,758.3 | 1.62× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,840.0 | 3,607.6 | 1.62× faster |
| determinant | 32 × 32 | 9,863.9 | 6,090.4 | 1.62× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 790.7 | 487.7 | 1.62× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,428.0 | 3,964.6 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,221.3 | 8,764.0 | 1.62× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 635.1 | 391.3 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 730.4 | 449.8 | 1.62× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,415.7 | 871.8 | 1.62× faster |
| linalg.det | 32 × 32 | 9,883.0 | 6,079.6 | 1.63× faster |
| not equal | 1,024 elements | 558.7 | 343.6 | 1.63× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 361,015.1 | 221,979.5 | 1.63× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 167,003.4 | 102,685.2 | 1.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,921.1 | 54,648.7 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,370.9 | 842.5 | 1.63× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,073.1 | 659.0 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,106.0 | 93,401.3 | 1.63× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 371,590.7 | 228,132.2 | 1.63× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,778.9 | 1,092.1 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,189.1 | 1,957.3 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,429.7 | 94,119.0 | 1.63× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 674.9 | 413.7 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 656.4 | 402.1 | 1.63× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 638.3 | 390.9 | 1.63× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,963.1 | 104,671.6 | 1.63× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,057.8 | 647.6 | 1.63× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 677.3 | 414.6 | 1.63× faster |
| arange: bool | 1 elements | 273.8 | 167.6 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,011.3 | 8,572.4 | 1.63× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 675.1 | 413.0 | 1.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,525,056.0 | 3,376,528.0 | 1.64× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 625.1 | 381.8 | 1.64× faster |
| greater equal | 1,024 elements | 559.6 | 341.6 | 1.64× faster |
| deg2rad | 3 elements | 337.0 | 205.7 | 1.64× faster |
| nvarray | 3 elements | 169.3 | 103.3 | 1.64× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,122.4 | 8,007.6 | 1.64× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 678.2 | 413.8 | 1.64× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 679.1 | 414.3 | 1.64× faster |
| less | 1,024 elements | 563.5 | 343.7 | 1.64× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 644.5 | 393.0 | 1.64× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,240.5 | 10,513.5 | 1.64× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 912.3 | 556.3 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,106.3 | 674.5 | 1.64× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,624.5 | 990.0 | 1.64× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 158,356.0 | 96,478.3 | 1.64× faster |
| concatenate | 1,024 elements | 1,115.4 | 679.3 | 1.64× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,049.7 | 6,726.9 | 1.64× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,785.2 | 1,086.2 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,662.1 | 1,619.3 | 1.64× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,396,857.2 | 3,279,051.6 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,080.5 | 656.3 | 1.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 733.1 | 445.2 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 155,407.7 | 94,368.0 | 1.65× faster |
| minimum | 1,024 elements | 677.4 | 411.2 | 1.65× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,071.0 | 6,109.3 | 1.65× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 684.1 | 414.5 | 1.65× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,080.1 | 654.4 | 1.65× faster |
| arcsinh | 3 elements | 410.0 | 248.3 | 1.65× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 627.9 | 379.9 | 1.65× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,441.4 | 3,895.7 | 1.65× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,903.3 | 44,687.9 | 1.65× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,133.6 | 7,937.9 | 1.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,334.5 | 23,165.4 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 157,157.7 | 94,882.0 | 1.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,093.8 | 660.3 | 1.66× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,254.7 | 10,414.8 | 1.66× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 166,040.1 | 100,218.1 | 1.66× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 158,728.9 | 95,785.8 | 1.66× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,062.7 | 641.0 | 1.66× faster |
| iterable | 1,024 elements | 137.2 | 82.7 | 1.66× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,427.5 | 3,270.4 | 1.66× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 658.9 | 396.8 | 1.66× faster |
| empty | 3 elements | 167.2 | 100.6 | 1.66× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,985.3 | 6,613.0 | 1.66× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 782.5 | 470.8 | 1.66× faster |
| in-place floor divide | 1,024 elements | 2,020.5 | 1,215.5 | 1.66× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,558.6 | 1,538.5 | 1.66× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,012,004.6 | 6,621,037.0 | 1.66× faster |
| fmax | 1,024 elements | 820.6 | 493.2 | 1.66× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 703.8 | 422.8 | 1.66× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 374,388.4 | 224,822.7 | 1.67× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 663.6 | 398.1 | 1.67× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,959.3 | 23,359.4 | 1.67× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 636.0 | 381.3 | 1.67× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 880.0 | 527.3 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 783.8 | 469.5 | 1.67× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 831.4 | 498.0 | 1.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,276.6 | 22,924.7 | 1.67× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 860.5 | 515.3 | 1.67× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,052.4 | 630.1 | 1.67× faster |
| exp | 3 elements | 382.1 | 228.7 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 731.4 | 437.5 | 1.67× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 848.8 | 507.5 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,437.4 | 858.9 | 1.67× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 769.5 | 458.8 | 1.68× faster |
| zeros | 3 elements | 169.1 | 100.8 | 1.68× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,887.0 | 23,173.3 | 1.68× faster |
| arange: bool | 2 elements | 282.6 | 168.0 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 830.0 | 492.7 | 1.68× faster |
| isfinite | 3 elements | 385.2 | 228.6 | 1.68× faster |
| radians | 3 elements | 346.4 | 205.6 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,673.3 | 7,520.2 | 1.69× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,234.5 | 7,852.2 | 1.69× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 156,408.4 | 92,792.1 | 1.69× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,121.2 | 665.1 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 737.2 | 437.2 | 1.69× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 776.0 | 460.2 | 1.69× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,335.7 | 2,570.5 | 1.69× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 674.7 | 400.0 | 1.69× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 989.8 | 586.8 | 1.69× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,071.1 | 52,786.1 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,542.1 | 7,432.5 | 1.69× faster |
| integer less | 1,024 elements, int64 | 678.6 | 401.7 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,293.6 | 765.4 | 1.69× faster |
| column stack | 1,024 elements | 2,688.6 | 1,590.6 | 1.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,446.9 | 856.0 | 1.69× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,803.5 | 7,569.0 | 1.69× faster |
| nvarray | 1,024 elements | 295.6 | 174.7 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 968.0 | 572.1 | 1.69× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,497.4 | 884.4 | 1.69× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,316.0 | 7,864.4 | 1.69× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 672.8 | 396.9 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 701.3 | 413.6 | 1.70× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 895.3 | 527.7 | 1.70× faster |
| Arguments: sort axis | 512 × 3, float64 | 29,132.6 | 17,171.2 | 1.70× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 6,712.0 | 3,955.5 | 1.70× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 779.7 | 459.1 | 1.70× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,321.8 | 7,838.6 | 1.70× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 166,534.7 | 97,979.3 | 1.70× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,380.8 | 2,575.3 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 801.5 | 471.1 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 703.3 | 413.4 | 1.70× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 169,353.9 | 99,541.3 | 1.70× faster |
| integer greater | 1,024 elements, int64 | 683.0 | 401.4 | 1.70× faster |
| in-place true divide | 1,024 elements | 1,651.0 | 970.1 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 704.5 | 413.9 | 1.70× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 173,414.7 | 101,842.5 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 712.8 | 418.4 | 1.70× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,079.2 | 2,981.2 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 705.5 | 414.1 | 1.70× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,597.3 | 1,523.8 | 1.70× faster |
| concatenate | 3 elements | 612.4 | 359.1 | 1.71× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 710.9 | 416.8 | 1.71× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,340.7 | 7,821.7 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,364.0 | 799.5 | 1.71× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 705.8 | 413.7 | 1.71× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 711.4 | 416.7 | 1.71× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 520.6 | 304.9 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,498.5 | 877.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,899.3 | 29,185.9 | 1.71× faster |
| integer greater equal | 1,024 elements, int64 | 684.6 | 399.9 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 775.8 | 453.1 | 1.71× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,896.7 | 5,778.0 | 1.71× faster |
| Column-major output: add | 99 × 331, int64, transposed | 13,503.6 | 7,882.8 | 1.71× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 714.5 | 417.0 | 1.71× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 176,662.9 | 103,051.8 | 1.71× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 168,686.5 | 98,391.7 | 1.71× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 781.4 | 455.3 | 1.72× faster |
| Contour: isfinite all | 16,384 elements | 4,901.9 | 2,855.2 | 1.72× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 715.9 | 416.9 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,056.6 | 29,147.4 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 715.5 | 416.5 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 716.2 | 416.8 | 1.72× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,434.4 | 7,815.8 | 1.72× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,535.1 | 7,866.5 | 1.72× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,093.6 | 635.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,231.7 | 29,183.6 | 1.72× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,417.1 | 7,790.9 | 1.72× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,156.8 | 670.9 | 1.72× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,945.0 | 5,767.7 | 1.72× faster |
| less equal | 1,024 elements | 591.4 | 343.0 | 1.72× faster |
| greater | 1,024 elements | 590.8 | 342.5 | 1.72× faster |
| log1p | 3 elements | 387.7 | 224.6 | 1.73× faster |
| maximum | 1,024 elements | 709.3 | 410.8 | 1.73× faster |
| iterable | 3 elements | 143.1 | 82.9 | 1.73× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 559,530.4 | 323,988.8 | 1.73× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 782.2 | 452.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,368.7 | 29,112.0 | 1.73× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 837.6 | 484.0 | 1.73× faster |
| square | 3 elements | 380.8 | 220.0 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,260.4 | 728.1 | 1.73× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 704.6 | 407.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,029.6 | 28,894.4 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,795.0 | 7,386.4 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,211.7 | 3,008.3 | 1.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 39,883.4 | 23,020.6 | 1.73× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,625.3 | 84,630.7 | 1.73× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,464.0 | 844.9 | 1.73× faster |
| log2 | 3 elements | 383.6 | 221.2 | 1.73× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 157,773.0 | 90,931.9 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,449.0 | 84,394.4 | 1.74× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 835.7 | 481.5 | 1.74× faster |
| Array method: astype | 3 elements | 331.0 | 190.7 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,387.0 | 29,017.6 | 1.74× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 783.5 | 451.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 146,845.4 | 84,544.0 | 1.74× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,242.6 | 150,979.4 | 1.74× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,941.5 | 4,572.0 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 147,009.7 | 84,621.4 | 1.74× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 787.3 | 452.8 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,149.7 | 28,831.3 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 517.9 | 297.7 | 1.74× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,149.9 | 150,674.5 | 1.74× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,285.4 | 3,036.6 | 1.74× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,892.0 | 57,948.6 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 359,040.7 | 206,204.1 | 1.74× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 543,982.8 | 312,357.2 | 1.74× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 529.4 | 304.0 | 1.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 816.9 | 468.9 | 1.74× faster |
| arange: integer step | 10,000 elements | 3,499.9 | 2,009.0 | 1.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 39,982.4 | 22,934.7 | 1.74× faster |
| Arguments: argsort axis | 512 × 3, float64 | 26,983.3 | 15,478.0 | 1.74× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,796.0 | 2,175.7 | 1.74× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 822.1 | 471.1 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,998.4 | 28,628.0 | 1.75× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 822.3 | 470.7 | 1.75× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 161,656.3 | 92,469.7 | 1.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,429.1 | 3,105.1 | 1.75× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,636.0 | 2,650.5 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,081.3 | 617.8 | 1.75× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 957.8 | 547.2 | 1.75× faster |
| arcsin | 3 elements | 382.2 | 218.3 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,082.6 | 28,605.0 | 1.75× faster |
| sinh | 3 elements | 425.9 | 243.2 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,835.1 | 1,619.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,403.3 | 28,774.0 | 1.75× faster |
| log10 | 3 elements | 393.0 | 224.2 | 1.75× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 836.5 | 477.1 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,279.6 | 28,673.9 | 1.75× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 708.9 | 404.2 | 1.75× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 528.1 | 301.1 | 1.75× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 708.0 | 403.5 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 796.3 | 453.7 | 1.76× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 158,505.0 | 90,309.0 | 1.76× faster |
| size | 3 elements | 218.7 | 124.6 | 1.76× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 936.0 | 533.1 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,657.0 | 83,514.3 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,267.0 | 83,288.6 | 1.76× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 563,563.8 | 320,848.0 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,355.4 | 3,047.7 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,247.3 | 28,589.4 | 1.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,090.1 | 620.1 | 1.76× faster |
| arange: integer step float dtype | 576 elements | 738.2 | 419.8 | 1.76× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,334.1 | 3,600.9 | 1.76× faster |
| nonzero | 1,024 elements | 2,984.1 | 1,695.9 | 1.76× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 326,156.4 | 185,298.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,437.3 | 83,188.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,198.0 | 83,032.4 | 1.76× faster |
| log | 3 elements | 379.7 | 215.6 | 1.76× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 797.4 | 452.7 | 1.76× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,126.9 | 639.7 | 1.76× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,694.3 | 2,662.1 | 1.76× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,323.3 | 3,585.8 | 1.76× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,943.0 | 2,800.8 | 1.76× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 844.8 | 478.6 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,989.4 | 28,316.0 | 1.77× faster |
| size | 1,024 elements | 220.5 | 124.9 | 1.77× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 736.5 | 416.9 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,930.3 | 11,268.6 | 1.77× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 741.0 | 418.5 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,441.0 | 28,481.7 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,160.7 | 28,317.0 | 1.77× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,961.3 | 3,928.3 | 1.77× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 922.2 | 520.2 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,017.0 | 11,292.0 | 1.77× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,128.8 | 636.7 | 1.77× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 701.8 | 395.7 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,116.3 | 28,245.3 | 1.77× faster |
| integer equal | 1,024 elements, int64 | 602.8 | 339.6 | 1.78× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 743.2 | 418.1 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 699.9 | 393.8 | 1.78× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,294.2 | 1,852.1 | 1.78× faster |
| arctan | 3 elements | 383.0 | 215.3 | 1.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 129,989.6 | 73,013.8 | 1.78× faster |
| empty | 1,024 elements | 218.1 | 122.4 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,126.4 | 11,293.8 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 702.0 | 393.8 | 1.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 808.7 | 453.6 | 1.78× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,358.3 | 3,564.8 | 1.78× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,391.0 | 3,021.0 | 1.78× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,643.0 | 2,041.2 | 1.78× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 757.9 | 424.6 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,190.3 | 2,907.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,060.6 | 1,154.1 | 1.79× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 337,153.9 | 188,685.9 | 1.79× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,725.3 | 2,084.4 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 700.7 | 392.0 | 1.79× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 704.4 | 393.9 | 1.79× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 703.5 | 393.4 | 1.79× faster |
| expm1 | 3 elements | 399.9 | 223.6 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,047.3 | 11,205.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 703.3 | 393.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,989.1 | 11,166.9 | 1.79× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 761.0 | 424.9 | 1.79× faster |
| Arguments: bincount minlength | 8 elements | 459.2 | 256.4 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 702.5 | 392.1 | 1.79× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 703.6 | 392.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,378.7 | 11,366.4 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,596.0 | 3,117.1 | 1.80× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,001.4 | 6,127.6 | 1.80× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 702.3 | 391.2 | 1.80× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 338,135.2 | 188,274.9 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,281.0 | 2,940.1 | 1.80× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 706.4 | 393.1 | 1.80× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,421.0 | 4,125.1 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,111.6 | 617.7 | 1.80× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,182.4 | 3,990.4 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,134.2 | 11,177.1 | 1.80× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 754.9 | 418.7 | 1.80× faster |
| zeros | 1,024 elements | 331.5 | 183.8 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,413.0 | 783.3 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,945.3 | 11,043.0 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,367.9 | 3,524.2 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,897.6 | 11,008.4 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,433.0 | 11,301.3 | 1.81× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 759.4 | 419.6 | 1.81× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,000.4 | 552.6 | 1.81× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,325.4 | 3,493.0 | 1.81× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 569,412.4 | 314,423.8 | 1.81× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 543.1 | 299.8 | 1.81× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,922.1 | 3,816.2 | 1.81× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 506.2 | 278.6 | 1.82× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 761.2 | 418.7 | 1.82× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,241.2 | 2,880.2 | 1.82× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 509.6 | 279.9 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,044.4 | 11,006.0 | 1.82× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,859.3 | 4,314.8 | 1.82× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,367.2 | 4,042.9 | 1.82× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 340.8 | 187.0 | 1.82× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,361.9 | 746.9 | 1.82× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,317.2 | 2,915.5 | 1.82× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 822.8 | 451.0 | 1.82× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,451.6 | 795.6 | 1.82× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,370.6 | 751.0 | 1.82× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,550.0 | 4,135.0 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,117.4 | 143,475.7 | 1.83× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,286.5 | 3,440.1 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,290.6 | 11,097.7 | 1.83× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,937.8 | 3,792.7 | 1.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,249.4 | 9,976.3 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,510.6 | 4,105.6 | 1.83× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,565.0 | 4,132.4 | 1.83× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 506.2 | 276.4 | 1.83× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,966.9 | 143,022.0 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,441.1 | 4,061.9 | 1.83× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,118.7 | 6,067.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,349.0 | 735.5 | 1.83× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,939.6 | 2,147.9 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,091.3 | 594.8 | 1.83× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,790.3 | 5,334.1 | 1.84× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 341.6 | 186.1 | 1.84× faster |
| count nonzero | 3 elements | 269.5 | 146.8 | 1.84× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 507.7 | 276.4 | 1.84× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,526.4 | 5,729.6 | 1.84× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,453.6 | 5,689.6 | 1.84× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,764.5 | 5,314.1 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 376.9 | 204.9 | 1.84× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 263,877.3 | 143,401.7 | 1.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,395.1 | 2,930.1 | 1.84× faster |
| random.rand | 1,024 elements | 6,235.6 | 3,385.9 | 1.84× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,420.8 | 5,655.8 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,911.1 | 10,805.0 | 1.84× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,362.5 | 2,908.7 | 1.84× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,964.7 | 2,147.6 | 1.85× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 505.0 | 273.4 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,376.5 | 3,993.0 | 1.85× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,620.2 | 1,958.9 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,992.1 | 10,813.1 | 1.85× faster |
| sin out **Below 2.0×** | 8 elements | 471.4 | 254.8 | 1.85× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,791.5 | 4,207.6 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,601.3 | 4,104.8 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,574.1 | 3,009.4 | 1.85× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,105.5 | 3,834.4 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,535.9 | 4,065.9 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,270.9 | 10,934.6 | 1.85× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 314,240.6 | 169,477.9 | 1.85× faster |
| where(condition): 2d | 512 × 2 | 5,550.0 | 2,991.0 | 1.86× faster |
| frombuffer.writable | 3 elements | 241.5 | 130.1 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,461.2 | 4,020.7 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,444.1 | 2,933.1 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,774.0 | 4,186.5 | 1.86× faster |
| integer not equal | 1,024 elements, int64 | 632.9 | 340.8 | 1.86× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,769.9 | 2,026.5 | 1.86× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 739.6 | 397.6 | 1.86× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,818.5 | 2,052.1 | 1.86× faster |
| count nonzero | 16,384 values, packed bool | 1,024.8 | 550.6 | 1.86× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,315.8 | 10,913.9 | 1.86× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 739.7 | 397.3 | 1.86× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,305.9 | 1,775.4 | 1.86× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 739.6 | 397.0 | 1.86× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 3,986.1 | 2,139.8 | 1.86× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 689,309.3 | 369,848.4 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,120.0 | 10,794.3 | 1.86× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 742.1 | 397.7 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,515.4 | 811.4 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,466.9 | 785.0 | 1.87× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 334.2 | 178.8 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 243.2 | 130.1 | 1.87× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 932.3 | 498.7 | 1.87× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,859.9 | 4,204.3 | 1.87× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 744.0 | 397.8 | 1.87× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 745.8 | 398.7 | 1.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,510.3 | 4,013.5 | 1.87× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,022.5 | 2,148.8 | 1.87× faster |
| interp.periodic | 1,024 elements | 38,565.6 | 20,596.8 | 1.87× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,802.0 | 961.9 | 1.87× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 742.9 | 396.3 | 1.87× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 523.5 | 279.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,553.4 | 4,024.4 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,337.4 | 2,843.0 | 1.88× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 761.5 | 405.6 | 1.88× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 746.2 | 397.4 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,557.7 | 2,426.1 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,716.3 | 4,105.0 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 262,663.3 | 139,539.7 | 1.88× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,060.5 | 2,156.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,784.7 | 4,133.1 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,537.1 | 2,938.8 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,737.8 | 4,102.3 | 1.89× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,094.0 | 13,301.9 | 1.89× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 341,683.2 | 181,102.8 | 1.89× faster |
| hypot | 3 elements | 393.7 | 208.6 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 514.6 | 272.6 | 1.89× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,150.9 | 5,372.8 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 342,294.1 | 181,154.8 | 1.89× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,818.5 | 2,020.9 | 1.89× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 523.9 | 277.0 | 1.89× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,473.0 | 2,364.6 | 1.89× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,501.0 | 3,963.5 | 1.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,602.1 | 846.2 | 1.89× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 337,426.6 | 178,106.4 | 1.89× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 337,371.8 | 177,980.7 | 1.90× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 754.8 | 398.0 | 1.90× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 773.5 | 407.6 | 1.90× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,825.8 | 2,015.3 | 1.90× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,830.0 | 5,700.1 | 1.90× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,584.8 | 2,937.8 | 1.90× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,737.3 | 1,964.8 | 1.90× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,864.7 | 5,181.4 | 1.90× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,980.3 | 2,615.6 | 1.90× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,732.3 | 1,959.8 | 1.90× faster |
| Contour: isfinite all | 10,000 elements | 3,381.2 | 1,775.3 | 1.90× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,875.7 | 5,185.0 | 1.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 314,481.2 | 165,080.1 | 1.91× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,295.6 | 5,403.8 | 1.91× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 760.9 | 399.2 | 1.91× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,169.8 | 613.7 | 1.91× faster |
| arccos | 3 elements | 337.2 | 176.7 | 1.91× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,305.8 | 13,257.9 | 1.91× faster |
| tan | 3 elements | 353.6 | 185.2 | 1.91× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 131,039.0 | 68,634.0 | 1.91× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,368.9 | 716.5 | 1.91× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,587.0 | 2,924.2 | 1.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,182.3 | 618.8 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,447.9 | 2,850.8 | 1.91× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 518.2 | 270.8 | 1.91× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,179.2 | 2,706.2 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,803.8 | 2,509.6 | 1.91× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,069.6 | 5,259.3 | 1.91× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 15,605.6 | 8,143.6 | 1.92× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 547.8 | 285.6 | 1.92× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,244.3 | 1,690.6 | 1.92× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,254.1 | 1,695.2 | 1.92× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,052.8 | 5,234.9 | 1.92× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,099.0 | 5,258.9 | 1.92× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,741.6 | 2,989.0 | 1.92× faster |
| fabs | 3 elements | 367.5 | 191.3 | 1.92× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 187,651.5 | 97,582.3 | 1.92× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,198.2 | 3,741.7 | 1.92× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,151.1 | 2,156.9 | 1.92× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,288.9 | 135,167.6 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,694.1 | 2,953.5 | 1.93× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,179.0 | 2,686.2 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,217.6 | 3,223.5 | 1.93× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,279.9 | 1,181.7 | 1.93× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,812.1 | 3,527.3 | 1.93× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 300,405.5 | 155,501.8 | 1.93× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,156.1 | 5,255.9 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,192.1 | 616.6 | 1.93× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 329.5 | 170.4 | 1.93× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 560.5 | 289.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,514.8 | 2,850.4 | 1.93× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 15,788.4 | 8,159.0 | 1.94× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 129,288.3 | 66,773.7 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 720.2 | 371.8 | 1.94× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,289.7 | 1,697.1 | 1.94× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 438.3 | 226.1 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,866.8 | 2,510.6 | 1.94× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 560.2 | 288.9 | 1.94× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 596.0 | 307.3 | 1.94× faster |
| cos | 3 elements | 358.0 | 184.5 | 1.94× faster |
| Arguments: astype dtype | 8 × 3, float64 | 360.3 | 185.7 | 1.94× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,285.3 | 66,600.0 | 1.94× faster |
| flatnonzero | 1,024 elements | 3,415.9 | 1,758.9 | 1.94× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 576.6 | 296.6 | 1.94× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,146.8 | 2,645.2 | 1.95× faster |
| Contour: readonly view | 100 × 2, float64 | 257.0 | 132.0 | 1.95× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,425.9 | 4,325.1 | 1.95× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,891.7 | 1,996.0 | 1.95× faster |
| integer operator.less | 1,024 elements, int64 | 763.9 | 391.4 | 1.95× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,006.4 | 3,589.7 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 129,510.0 | 66,347.3 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,074.1 | 550.2 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 714.2 | 365.8 | 1.95× faster |
| round.decimals | 1,024 elements | 3,718.7 | 1,904.2 | 1.95× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,275.1 | 1,676.9 | 1.95× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 372,231.2 | 190,572.3 | 1.95× faster |
| Contour: readonly view | 1,000 × 2, float64 | 257.4 | 131.7 | 1.95× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,895.3 | 3,526.7 | 1.96× faster |
| Contour: readonly view | 12 × 2, float64 | 257.2 | 131.5 | 1.96× faster |
| integer operator.greater | 1,024 elements, int64 | 765.9 | 391.5 | 1.96× faster |
| Contour: readonly view | 36 × 2, float64 | 257.3 | 131.5 | 1.96× faster |
| integer operator.less equal | 1,024 elements, int64 | 769.3 | 392.9 | 1.96× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,911.2 | 1,996.5 | 1.96× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,921.3 | 2,000.7 | 1.96× faster |
| minimum | 512 × 1, float64 | 634.4 | 323.1 | 1.96× faster |
| Array method: readonly_view | 1,024 elements | 252.3 | 128.5 | 1.96× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,941.8 | 155,239.6 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 918.1 | 467.4 | 1.96× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 317.6 | 161.6 | 1.96× faster |
| integer operator.greater equal | 1,024 elements, int64 | 771.9 | 392.6 | 1.97× faster |
| Array method: readonly_view | 3 elements | 252.2 | 128.1 | 1.97× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,995.6 | 3,045.3 | 1.97× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 547.5 | 278.0 | 1.97× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,643.0 | 155,703.6 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,727.7 | 1,892.4 | 1.97× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,662.8 | 1,858.9 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 298.5 | 151.4 | 1.97× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,648.8 | 1,850.3 | 1.97× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,214.7 | 2,644.2 | 1.97× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,485.0 | 155,865.8 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,032.7 | 2,042.8 | 1.97× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,410.5 | 36,656.7 | 1.98× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,579.4 | 155,078.6 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 618.3 | 312.5 | 1.98× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 565.3 | 285.7 | 1.98× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,725.4 | 2,891.6 | 1.98× faster |
| around.decimals | 1,024 elements | 3,722.2 | 1,879.8 | 1.98× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 549.3 | 277.4 | 1.98× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 548.2 | 276.4 | 1.98× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,825.2 | 10,998.0 | 1.98× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,469.4 | 1,746.0 | 1.99× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,850.2 | 5,459.3 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,045.2 | 2,034.1 | 1.99× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,350.2 | 5,200.2 | 1.99× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,835.2 | 10,961.3 | 1.99× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 454.7 | 228.2 | 1.99× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,939.5 | 2,478.8 | 1.99× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,790.5 | 1,901.6 | 1.99× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,066.6 | 2,038.8 | 1.99× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,193.1 | 1,600.6 | 1.99× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,498.5 | 1,753.5 | 2.00× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,888.7 | 2,449.4 | 2.00× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,049.1 | 2,027.2 | 2.00× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,802.0 | 1,902.8 | 2.00× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 3,190.6 | 1,596.9 | 2.00× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,866.7 | 1,433.2 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.7 | 2,055.6 | 2.00× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,524.5 | 3,261.0 | 2.00× faster |
| Output reuse: assign int to bool | 576 elements | 456.2 | 228.0 | 2.00× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,270.6 | 1,634.4 | 2.00× faster |
| sin | 3 elements | 360.1 | 179.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,766.5 | 2,879.5 | 2.00× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,028.6 | 1,512.2 | 2.00× faster |
| unravel index | 3 elements | 807.2 | 402.8 | 2.00× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,886.7 | 1,938.8 | 2.00× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,000.4 | 2,990.1 | 2.01× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,814.3 | 904.1 | 2.01× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 118,805.9 | 59,197.0 | 2.01× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,726.1 | 3,848.2 | 2.01× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,772.7 | 3,373.2 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,120.1 | 2,049.3 | 2.01× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,697.5 | 182,803.0 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,130.4 | 2,053.0 | 2.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,778.2 | 7,344.2 | 2.01× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 602.1 | 299.2 | 2.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 295,609.5 | 146,839.8 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,167.0 | 2,069.3 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 296,033.9 | 147,002.0 | 2.01× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 559.7 | 277.9 | 2.01× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,851.0 | 918.6 | 2.02× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,677.8 | 22,656.4 | 2.02× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,006.0 | 1,490.8 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 495.9 | 245.8 | 2.02× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,831.3 | 907.5 | 2.02× faster |
| Output reuse: square | 8 × 3, float64 | 328.0 | 162.4 | 2.02× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,748.4 | 3,339.3 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 745.4 | 368.8 | 2.02× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.6 | 168.5 | 2.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 195,051.2 | 96,493.2 | 2.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 625.5 | 309.4 | 2.02× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 135,976.3 | 67,263.3 | 2.02× faster |
| Arguments: empty like shape | 512 × 3, float64 | 433.9 | 214.6 | 2.02× faster |
| Column-major output: add | 99 × 331, float64, transposed | 15,551.6 | 7,688.8 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 445.2 | 219.7 | 2.03× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,614.5 | 5,238.8 | 2.03× faster |
| arange: float stop | 576 elements | 766.2 | 378.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,148.7 | 2,046.4 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,392.7 | 2,166.5 | 2.03× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,247.0 | 1,600.6 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,567.5 | 2,251.2 | 2.03× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,853.3 | 36,889.6 | 2.03× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,095,458.4 | 1,032,401.6 | 2.03× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,841.6 | 1,889.2 | 2.03× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,831.9 | 1,883.9 | 2.03× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 119,231.8 | 58,559.1 | 2.04× faster |
| squared length | 16,384 values, packed bool | 1,022.4 | 502.1 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,884.9 | 2,889.4 | 2.04× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,856.1 | 910.1 | 2.04× faster |
| mean: empty rows | 10,000 elements | 14,015.4 | 6,868.4 | 2.04× faster |
| left shift | 1,024 elements | 706.1 | 345.5 | 2.04× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,402.9 | 1,663.9 | 2.05× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,110,668.8 | 1,032,000.4 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,697.6 | 3,759.6 | 2.05× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,933.8 | 3,385.2 | 2.05× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,859.6 | 1,884.3 | 2.05× faster |
| Contour: column slice add | 40 × 2, float64 | 968.3 | 472.3 | 2.05× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 930.1 | 453.2 | 2.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.7 | 458.2 | 2.05× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 692,601.7 | 337,291.0 | 2.05× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,650.6 | 3,724.0 | 2.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 948.2 | 461.2 | 2.06× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,721.4 | 837.1 | 2.06× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,292.8 | 2,573.4 | 2.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,247.6 | 2,551.3 | 2.06× faster |
| Output reuse: logical and: rank 2, same shape, separate | 2,048 × 3, bool | 571.1 | 277.3 | 2.06× faster |
| empty like | 3 elements | 285.2 | 138.4 | 2.06× faster |
| bincount | 3 elements | 401.2 | 194.7 | 2.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.7 | 156.1 | 2.06× faster |
| integer mod | 3 elements, int64 | 383.8 | 186.2 | 2.06× faster |
| Output reuse: divmod interleaved | 10,000 elements | 89,356.5 | 43,338.0 | 2.06× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,741.8 | 1,814.2 | 2.06× faster |
| ndim | 1,024 elements | 180.8 | 87.7 | 2.06× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,971.5 | 1,924.2 | 2.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,575.8 | 178,020.6 | 2.06× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,789.3 | 1,834.6 | 2.07× faster |
| Array method: flatten | 3 elements | 247.0 | 119.6 | 2.07× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,185.6 | 177,741.5 | 2.07× faster |
| arange: integer step | 576 elements | 696.9 | 337.3 | 2.07× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,169.3 | 27,172.7 | 2.07× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,252.1 | 2,538.2 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 384.1 | 185.5 | 2.07× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,216.5 | 1,070.1 | 2.07× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,318.0 | 27,189.0 | 2.07× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,920.5 | 1,892.7 | 2.07× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 141,650.4 | 68,354.0 | 2.07× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,241.1 | 598.9 | 2.07× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,796.5 | 1,831.9 | 2.07× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,083.0 | 27,060.0 | 2.07× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,248.9 | 27,137.0 | 2.07× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 253,115,830.3 | 122,082,201.7 | 2.07× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,329.1 | 2,569.1 | 2.07× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 43,686.2 | 21,057.0 | 2.07× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,783.2 | 1,821.7 | 2.08× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,968.1 | 3,354.8 | 2.08× faster |
| copysign | 3 elements | 410.2 | 197.4 | 2.08× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,465.1 | 1,667.0 | 2.08× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 625.0 | 300.6 | 2.08× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,257.7 | 1,566.8 | 2.08× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,880.5 | 2,346.9 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 970.8 | 466.8 | 2.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,920.4 | 1,884.9 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 937.9 | 450.5 | 2.08× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 118,870.7 | 57,091.0 | 2.08× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,035.8 | 1,938.2 | 2.08× faster |
| integer operator.equal | 1,024 elements, int64 | 688.1 | 330.4 | 2.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,939.8 | 2,371.7 | 2.08× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 204,210.3 | 98,035.9 | 2.08× faster |
| Array method: copy | 3 elements | 242.0 | 116.1 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,970.1 | 2,864.0 | 2.08× faster |
| Arguments: take clip | 8 × 3, float64 | 965.3 | 462.6 | 2.09× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,082.2 | 1,476.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,770.5 | 3,240.9 | 2.09× faster |
| frombuffer | 1,024 elements | 254.8 | 121.9 | 2.09× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 138,225.7 | 66,145.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 423.6 | 202.6 | 2.09× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,026.1 | 490.6 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 967.6 | 462.4 | 2.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 365,955.0 | 174,773.5 | 2.09× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,297.5 | 1,574.8 | 2.09× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,962.2 | 3,800.7 | 2.09× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 980.8 | 468.1 | 2.10× faster |
| ravel multi index | 1,024 elements | 6,140.6 | 2,930.6 | 2.10× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 117,656.4 | 56,126.9 | 2.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,789.1 | 7,054.5 | 2.10× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,980.7 | 3,805.5 | 2.10× faster |
| square | 1,024 elements | 689.6 | 328.4 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,906.2 | 2,335.0 | 2.10× faster |
| Output reuse: isfinite | 512 × 3, float64 | 646.8 | 307.8 | 2.10× faster |
| cumprod | 1,024 elements | 5,258.9 | 2,501.9 | 2.10× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,954.5 | 1,880.5 | 2.10× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 141,779.0 | 67,411.3 | 2.10× faster |
| squared length | 128 values, packed bool | 245.7 | 116.8 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,850.1 | 3,255.6 | 2.10× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 117,863.1 | 56,014.0 | 2.10× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,349.2 | 1,115.5 | 2.11× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 475,196.2 | 225,650.6 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,840.1 | 3,246.6 | 2.11× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,795.5 | 7,022.1 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 984.0 | 466.9 | 2.11× faster |
| rint | 3 elements | 366.5 | 173.7 | 2.11× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.3 | 159.8 | 2.11× faster |
| frombuffer | 3 elements | 255.2 | 120.8 | 2.11× faster |
| prod | 1,024 elements | 2,403.6 | 1,138.0 | 2.11× faster |
| where | 1,024 elements | 1,736.4 | 821.4 | 2.11× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,963.7 | 1,873.7 | 2.12× faster |
| fmin | 3 elements | 436.8 | 206.3 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 943.4 | 445.4 | 2.12× faster |
| nonzero | 3 elements | 507.7 | 239.2 | 2.12× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.7 | 158.1 | 2.12× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,057.8 | 497.7 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.4 | 446.4 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 948.8 | 445.6 | 2.13× faster |
| Contour: fill rows | 40 × 2, float64 | 702.9 | 329.6 | 2.13× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 214,563.1 | 100,571.1 | 2.13× faster |
| signbit | 3 elements | 377.8 | 177.0 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 534.3 | 250.3 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,920.0 | 3,241.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,718.7 | 1,273.2 | 2.14× faster |
| isnan | 1,024 elements | 601.8 | 281.8 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 319.5 | 149.5 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 316.9 | 148.3 | 2.14× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,134.0 | 3,804.6 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,625.3 | 759.2 | 2.14× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,988.6 | 1,862.7 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 927.9 | 433.3 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 949.2 | 443.2 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.7 | 157.1 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 954.5 | 445.3 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 608.9 | 284.0 | 2.14× faster |
| Arguments: interp boundaries | 8 elements | 1,378.4 | 642.4 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,157.1 | 171,513.2 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 744.3 | 346.5 | 2.15× faster |
| isinf | 3 elements | 385.2 | 179.2 | 2.15× faster |
| vecdot | 1,024 elements | 816.9 | 380.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 399.9 | 185.9 | 2.15× faster |
| Arguments: fromiter count | 8 Python integers | 686.8 | 319.1 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,723.2 | 2,194.1 | 2.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 962.2 | 446.8 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 477.5 | 221.5 | 2.16× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,826.4 | 5,949.0 | 2.16× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,242.5 | 7,069.0 | 2.16× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 409.7 | 189.9 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 613.1 | 284.0 | 2.16× faster |
| remainder | 3 elements | 389.9 | 180.6 | 2.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.4 | 440.1 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 615.3 | 284.7 | 2.16× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,602.3 | 26,649.3 | 2.16× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,805.3 | 834.9 | 2.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 951.4 | 440.0 | 2.16× faster |
| arange: integer step float dtype | 10,000 elements | 5,517.3 | 2,551.1 | 2.16× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,304.2 | 602.2 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 933.7 | 431.0 | 2.17× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,829.1 | 5,917.9 | 2.17× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 118,668.3 | 54,738.9 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 750.0 | 345.8 | 2.17× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,353.8 | 3,852.0 | 2.17× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,074.7 | 3,262.0 | 2.17× faster |
| Output reuse: negative | 512 × 3, float64 | 693.1 | 319.5 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 964.0 | 444.0 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 965.9 | 444.3 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 968.8 | 445.6 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,390.4 | 2,019.5 | 2.17× faster |
| fmax | 3 elements | 436.4 | 200.7 | 2.17× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 16,934.5 | 7,780.1 | 2.18× faster |
| Contour: isfinite all | 4,096 elements | 2,006.4 | 921.3 | 2.18× faster |
| Arguments: full array fill | 8 × 3, float64 | 670.7 | 307.7 | 2.18× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,357.0 | 1,080.0 | 2.18× faster |
| divmod | 1,024 elements | 10,283.9 | 4,711.9 | 2.18× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,775.8 | 3,560.7 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,429.0 | 2,485.1 | 2.18× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,337.8 | 1,068.9 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,357.2 | 1,991.9 | 2.19× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,782.9 | 3,557.6 | 2.19× faster |
| Output reuse: rint | 512 × 3, float64 | 697.3 | 318.6 | 2.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,999.0 | 2,284.0 | 2.19× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,247.1 | 167,704.7 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,325.1 | 1,973.8 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 930.5 | 424.6 | 2.19× faster |
| column stack | 3 elements | 1,644.9 | 750.1 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,380.8 | 1,997.1 | 2.19× faster |
| isinf | 1,024 elements | 620.0 | 282.6 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 978.3 | 445.6 | 2.20× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 130,579.6 | 59,459.8 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,367.2 | 1,988.5 | 2.20× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 126,434.1 | 57,568.2 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 978.9 | 445.6 | 2.20× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 130,450.4 | 59,385.3 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 724.0 | 329.5 | 2.20× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,244.3 | 1,476.5 | 2.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 342.1 | 155.6 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 638.2 | 290.1 | 2.20× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,461.5 | 7,028.5 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.3 | 211.6 | 2.20× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,906,462.0 | 4,492,019.8 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 595.7 | 269.8 | 2.21× faster |
| isnan | 3 elements | 387.9 | 175.6 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 638.8 | 289.0 | 2.21× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,880.8 | 5,366.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,368.2 | 1,972.4 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.3 | 148.7 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,949.5 | 2,233.9 | 2.22× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 599.4 | 270.5 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 329.8 | 148.8 | 2.22× faster |
| Output reuse: abs | 8 × 3, float64 | 331.4 | 149.5 | 2.22× faster |
| Output reuse: floor | 512 × 3, float64 | 716.2 | 323.1 | 2.22× faster |
| Output reuse: trunc | 512 × 3, float64 | 705.5 | 318.3 | 2.22× faster |
| trunc | 3 elements | 380.9 | 171.8 | 2.22× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,825.5 | 165,353.9 | 2.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,493.0 | 10,137.6 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,647.1 | 741.9 | 2.22× faster |
| vstack | 1,024 elements | 2,403.3 | 1,081.5 | 2.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 946.6 | 426.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,136.5 | 511.0 | 2.22× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 218,466.5 | 98,215.1 | 2.22× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 181,656.5 | 81,592.4 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,428.5 | 1,988.4 | 2.23× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 649.2 | 291.4 | 2.23× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,378.0 | 1,066.9 | 2.23× faster |
| arange: descending float | 10,000 elements | 5,592.5 | 2,508.4 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 935.0 | 419.1 | 2.23× faster |
| arange: float stop | 10,000 elements | 5,596.5 | 2,508.5 | 2.23× faster |
| arange: descending float | 576 elements | 820.8 | 367.7 | 2.23× faster |
| arange: fractional step | 576 elements | 819.8 | 367.2 | 2.23× faster |
| mod | 3 elements | 407.4 | 182.5 | 2.23× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 646.3 | 289.4 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 933.6 | 418.0 | 2.23× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,566.8 | 10,100.1 | 2.23× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 130,452.8 | 58,355.1 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,331.1 | 2,384.4 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,968.7 | 1,327.8 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 962.6 | 430.3 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 939.3 | 419.5 | 2.24× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,021,864.6 | 455,530.8 | 2.24× faster |
| random.uniform | 1,024 elements | 7,890.4 | 3,517.3 | 2.24× faster |
| floor divide | 3 elements | 406.9 | 181.4 | 2.24× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,787.6 | 10,156.6 | 2.24× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 130,650.3 | 58,209.8 | 2.24× faster |
| arange: fractional step | 10,000 elements | 5,619.4 | 2,503.3 | 2.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,925.8 | 163,367.6 | 2.25× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,782.5 | 10,142.1 | 2.25× faster |
| Output reuse: abs | 512 × 3, float64 | 726.2 | 323.3 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 332.5 | 147.9 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 920.0 | 409.1 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 976.2 | 434.1 | 2.25× faster |
| count nonzero | 128 values, packed bool | 245.5 | 109.2 | 2.25× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 181,598.2 | 80,711.2 | 2.25× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 182,890.3 | 81,268.5 | 2.25× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,752.9 | 2,998.7 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,152.1 | 511.4 | 2.25× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 130,804.8 | 58,022.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 944.4 | 418.9 | 2.25× faster |
| Column-major output: add | 128 × 256, float64, transposed | 17,637.4 | 7,816.5 | 2.26× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,241.9 | 993.1 | 2.26× faster |
| ndim | 3 elements | 199.3 | 88.2 | 2.26× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,559.5 | 690.5 | 2.26× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 17,469.2 | 7,729.5 | 2.26× faster |
| bitwise not | 1,024 elements | 564.0 | 249.4 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 948.3 | 419.0 | 2.26× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,880.7 | 2,155.1 | 2.26× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 182,829.0 | 80,707.3 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 951.2 | 419.7 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 613.4 | 270.6 | 2.27× faster |
| bitwise invert | 1,024 elements | 566.0 | 249.6 | 2.27× faster |
| 3D vector unary plus | pre-existing rows | 376.4 | 166.0 | 2.27× faster |
| integer subtract | 1,024 elements, int64 | 616.8 | 271.9 | 2.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,560.6 | 3,333.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,894.6 | 2,598.0 | 2.27× faster |
| 2D vector unary plus | pre-existing rows | 375.5 | 165.5 | 2.27× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 182,330.6 | 80,339.5 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.3 | 502.3 | 2.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 983.8 | 433.4 | 2.27× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 708,483.0 | 312,066.9 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 347.2 | 152.8 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 947.9 | 417.3 | 2.27× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,057.1 | 67,818.4 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 642.9 | 283.0 | 2.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 953.7 | 419.0 | 2.28× faster |
| fromiter | 3 elements | 563.6 | 247.5 | 2.28× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,345.8 | 1,029.7 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,178.1 | 517.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,560.5 | 2,440.1 | 2.28× faster |
| Output reuse: trunc | 8 × 3, float64 | 330.6 | 145.1 | 2.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,609.4 | 3,334.7 | 2.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,604.0 | 3,332.0 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 942.0 | 412.8 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 963.8 | 422.3 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.9 | 502.1 | 2.28× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 705,398.3 | 308,434.3 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.2 | 498.1 | 2.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,628.8 | 3,335.3 | 2.29× faster |
| array | 3 elements | 320.0 | 139.9 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 949.9 | 415.1 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 948.8 | 413.9 | 2.29× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 680.5 | 296.8 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 967.4 | 421.9 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 938.8 | 409.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,952.5 | 2,154.3 | 2.30× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,531.3 | 58,484.5 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,644.3 | 8,964.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 946.1 | 410.7 | 2.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,771.1 | 22,898.0 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,996.3 | 67,243.3 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,691.4 | 733.4 | 2.31× faster |
| Array method: copy | 1,024 elements | 416.2 | 180.3 | 2.31× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 676.4 | 292.7 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,686.9 | 8,946.2 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 972.1 | 420.3 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 155,110.0 | 67,060.0 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,709.4 | 22,776.7 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,035.5 | 447.4 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,601.9 | 8,901.0 | 2.31× faster |
| Output reuse: ceil | 512 × 3, float64 | 717.5 | 309.9 | 2.32× faster |
| arange: float dtype | 10,000 elements | 5,474.0 | 2,363.2 | 2.32× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,811.1 | 2,939.2 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,668.9 | 8,918.3 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 952.0 | 410.5 | 2.32× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,622.5 | 11,044.8 | 2.32× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,589.3 | 1,116.1 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,785.0 | 66,703.3 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 954.4 | 411.3 | 2.32× faster |
| sqrt out | 8 elements | 383.7 | 165.3 | 2.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,591.6 | 22,652.0 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,785.0 | 66,639.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,979.6 | 2,573.0 | 2.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,850.4 | 22,740.6 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,044.4 | 449.3 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 532,387.4 | 229,045.9 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 675.1 | 290.4 | 2.32× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 533,826.5 | 229,536.3 | 2.33× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,183.4 | 1,367.6 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,358.5 | 1,872.3 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,684.3 | 723.5 | 2.33× faster |
| positive | 3 elements | 335.5 | 144.0 | 2.33× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,617.5 | 10,987.9 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,809.7 | 1,204.9 | 2.33× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,286.1 | 1,408.1 | 2.33× faster |
| isfinite | 1,024 elements | 660.7 | 283.1 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 959.0 | 410.8 | 2.33× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,972,528.4 | 2,129,061.2 | 2.34× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,286.4 | 2,263.2 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 676.4 | 289.2 | 2.34× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,940.4 | 4,676.8 | 2.34× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 80,080.1 | 34,232.1 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,047.7 | 447.5 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,502.2 | 1,922.5 | 2.34× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,287.4 | 549.6 | 2.34× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,468.0 | 8,734.5 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,361.3 | 1,860.6 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.6 | 448.0 | 2.35× faster |
| Arguments: interp period | 512 elements | 16,645.6 | 7,092.1 | 2.35× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,613.5 | 687.4 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,416.3 | 1,881.5 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,387.1 | 1,867.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,107.5 | 2,598.5 | 2.35× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,634.9 | 695.6 | 2.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,329.1 | 8,646.2 | 2.35× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 136,032.7 | 57,793.0 | 2.35× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,500.1 | 8,706.9 | 2.35× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,305.6 | 978.4 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.3 | 447.3 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 969.7 | 410.9 | 2.36× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,365.5 | 4,815.0 | 2.36× faster |
| reshape | 1,024 elements | 660.4 | 279.8 | 2.36× faster |
| transpose | 16 × 64 | 366.3 | 155.0 | 2.36× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 140,694.0 | 59,483.4 | 2.37× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,629.0 | 688.5 | 2.37× faster |
| repeat | 3 elements | 832.0 | 351.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,029.4 | 2,545.4 | 2.37× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,351.2 | 1,413.7 | 2.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,091.1 | 460.1 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,534.6 | 1,911.4 | 2.37× faster |
| integer add | 1,024 elements, int64 | 640.4 | 269.9 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.0 | 520.7 | 2.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,873.2 | 789.1 | 2.37× faster |
| bitwise and | 1,024 elements | 687.2 | 289.5 | 2.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,460.5 | 1,036.3 | 2.37× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,281.5 | 8,535.2 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,242.5 | 522.8 | 2.38× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,496.1 | 9,461.4 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.4 | 468.7 | 2.38× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,982.5 | 1,253.4 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 543.6 | 228.3 | 2.38× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,271.8 | 3,471.7 | 2.38× faster |
| atleast 2d | 3 elements | 466.7 | 195.8 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,245.0 | 522.3 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 398.3 | 167.1 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,447.4 | 1,864.8 | 2.38× faster |
| atleast 2d | 1,024 elements | 468.0 | 196.1 | 2.39× faster |
| empty like | 1,024 elements | 340.9 | 142.8 | 2.39× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 797.3 | 333.9 | 2.39× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,090.0 | 456.3 | 2.39× faster |
| Output reuse: sign | 512 × 3, float64 | 1,678.8 | 702.7 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,265.0 | 529.3 | 2.39× faster |
| transpose | 1 × 3 | 369.0 | 154.3 | 2.39× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 138,615.4 | 57,941.0 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,013.1 | 3,766.7 | 2.39× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,850.8 | 1,191.3 | 2.39× faster |
| arange | 1,024 elements | 677.1 | 282.8 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,144.1 | 477.6 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,210.0 | 504.2 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.2 | 464.8 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,265.3 | 526.7 | 2.40× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,364.5 | 1,398.9 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,281.0 | 532.4 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,149.0 | 477.5 | 2.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,635.1 | 1,924.8 | 2.41× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,333.2 | 1,383.6 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.2 | 469.1 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,267.3 | 525.6 | 2.41× faster |
| operator.left shift | 1,024 elements | 807.3 | 334.6 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,353.7 | 1,804.2 | 2.41× faster |
| negative | 1,024 elements | 552.5 | 228.9 | 2.41× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,085.0 | 12,046.1 | 2.41× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,392.3 | 50,259.7 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,499.6 | 1,034.3 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,231.4 | 2,164.5 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,156.2 | 478.2 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,093.5 | 1,278.8 | 2.42× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 682.0 | 281.9 | 2.42× faster |
| atleast 1d | 3 elements | 245.0 | 101.2 | 2.42× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,073.6 | 3,749.4 | 2.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,128.1 | 2,118.5 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 937.4 | 387.2 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.1 | 521.6 | 2.42× faster |
| isscalar | 3 elements | 688.0 | 283.9 | 2.42× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,259.0 | 50,449.7 | 2.42× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,829.6 | 5,292.2 | 2.42× faster |
| fmin.different | 3 elements | 406.7 | 167.7 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 934.7 | 385.2 | 2.43× faster |
| integer positive | 3 elements, int64 | 354.3 | 145.9 | 2.43× faster |
| atleast 1d | 1,024 elements | 244.9 | 100.7 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 943.4 | 387.9 | 2.43× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,403.8 | 577.0 | 2.43× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,856.9 | 1,173.8 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.8 | 1,916.5 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 689.5 | 283.1 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 949.8 | 389.9 | 2.44× faster |
| Array method: flatten | 1,024 elements | 440.2 | 180.7 | 2.44× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 504,732.9 | 207,040.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,403.8 | 1,805.7 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 951.1 | 389.7 | 2.44× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,360,573.4 | 967,094.4 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 534,625.6 | 219,001.4 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 942.5 | 386.0 | 2.44× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 534,878.9 | 219,043.7 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,567.3 | 1,050.8 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 431.2 | 176.4 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,568.6 | 1,050.3 | 2.45× faster |
| around.decimals | 3 elements | 2,318.6 | 948.0 | 2.45× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,694.0 | 692.6 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,264.4 | 2,151.8 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,414.1 | 1,803.3 | 2.45× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,127.4 | 869.0 | 2.45× faster |
| where(condition): 1d | 512 elements | 1,471.6 | 601.1 | 2.45× faster |
| integer operator.multiply | 1,024 elements, int64 | 885.1 | 361.3 | 2.45× faster |
| isscalar | 1,024 elements | 688.0 | 280.5 | 2.45× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 628,755.1 | 256,236.2 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 912.8 | 371.5 | 2.46× faster |
| subtract | 1,024 elements | 712.8 | 290.0 | 2.46× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,155.9 | 876.7 | 2.46× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,146.9 | 872.8 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,284.9 | 522.3 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 954.8 | 388.0 | 2.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,619.6 | 657.7 | 2.46× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,146.3 | 871.2 | 2.46× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,921.8 | 5,650.5 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,821.9 | 1,955.8 | 2.47× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,467.3 | 595.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,277.3 | 517.6 | 2.47× faster |
| Array protocol: unpickle | 3 int64 elements | 2,816.6 | 1,140.6 | 2.47× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 633,079.7 | 256,084.6 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,319.2 | 2,150.2 | 2.47× faster |
| vstack | 3 elements | 1,805.2 | 729.7 | 2.47× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,977.2 | 5,648.4 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,598.1 | 1,856.4 | 2.48× faster |
| rint | 1,024 elements | 679.0 | 274.1 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,068.7 | 431.4 | 2.48× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 632,906.7 | 255,442.7 | 2.48× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,694.7 | 8,751.2 | 2.48× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,065.3 | 1,235.7 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,255.0 | 505.9 | 2.48× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,938.3 | 3,602.9 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,541.8 | 3,038.2 | 2.48× faster |
| round.decimals | 3 elements | 2,332.4 | 939.3 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,064.6 | 428.6 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,229.6 | 494.7 | 2.49× faster |
| true divide | 3 elements | 361.5 | 145.3 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,071.2 | 430.6 | 2.49× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,187.0 | 477.0 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.9 | 446.8 | 2.49× faster |
| multiply | 1,024 elements | 728.1 | 292.5 | 2.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,784.6 | 1,118.8 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,069.4 | 429.6 | 2.49× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 125,516.3 | 50,400.6 | 2.49× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 840.2 | 337.3 | 2.49× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 629,873.8 | 252,838.2 | 2.49× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,701.1 | 3,490.2 | 2.49× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,976.4 | 1,193.9 | 2.49× faster |
| operator.floordiv | 3 elements | 440.6 | 176.7 | 2.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,824.5 | 1,934.9 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,480.4 | 1,794.0 | 2.50× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,930.8 | 5,577.2 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,068.9 | 427.7 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,120.1 | 448.1 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.8 | 413.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,224.1 | 489.5 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,119.3 | 447.3 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.9 | 413.4 | 2.50× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,932.7 | 5,565.0 | 2.50× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,149.8 | 3,653.9 | 2.50× faster |
| subtract | 3 elements | 368.1 | 146.9 | 2.51× faster |
| result type | 3 elements | 183.6 | 73.3 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 578.5 | 230.7 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,630.7 | 1,049.1 | 2.51× faster |
| bitwise and | 3 elements | 363.2 | 144.8 | 2.51× faster |
| Arguments: diag offset | 512 × 3, float64 | 870.5 | 346.8 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,148.6 | 457.6 | 2.51× faster |
| interp.unordered | 3 elements | 832.4 | 331.5 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,104.4 | 3,624.6 | 2.51× faster |
| interp | 3 elements | 832.0 | 331.2 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,066.8 | 424.5 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,580.8 | 1,822.5 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,632.9 | 1,047.4 | 2.51× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,530,711.3 | 1,403,606.7 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,526.7 | 1,798.9 | 2.52× faster |
| result type | 1,024 elements | 183.4 | 72.9 | 2.52× faster |
| invert | 1,024 elements | 572.0 | 227.0 | 2.52× faster |
| integer minimum | 3 elements, int64 | 373.6 | 148.3 | 2.52× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,779.0 | 8,639.3 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,131.4 | 448.8 | 2.52× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 126,316.7 | 50,100.0 | 2.52× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,539.7 | 96,557.0 | 2.52× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,816.9 | 8,647.6 | 2.52× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 574,626.2 | 227,761.0 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,076.5 | 426.7 | 2.52× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,976.6 | 1,971.7 | 2.52× faster |
| integer subtract | 3 elements, int64 | 365.6 | 144.8 | 2.53× faster |
| Arguments: diag offset | 8 × 3, float64 | 851.5 | 337.0 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,803.0 | 1,109.1 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,231.6 | 2,070.0 | 2.53× faster |
| diagonal | 1 × 3 | 608.6 | 240.6 | 2.53× faster |
| bitwise or | 3 elements | 364.1 | 143.9 | 2.53× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 715.6 | 282.8 | 2.53× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,245.0 | 887.0 | 2.53× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,376.1 | 543.7 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 477.3 | 188.6 | 2.53× faster |
| integer maximum | 3 elements, int64 | 374.9 | 148.1 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.2 | 518.5 | 2.53× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,889.2 | 5,482.8 | 2.53× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,700.6 | 42,506.3 | 2.53× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 61,438.0 | 24,242.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,554.8 | 613.4 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,133.6 | 447.2 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,295.7 | 510.9 | 2.54× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 575,724.8 | 226,994.4 | 2.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,547.7 | 42,402.3 | 2.54× faster |
| logical and | 3 elements | 377.1 | 148.6 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,620.8 | 1,819.3 | 2.54× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 61,417.6 | 24,173.6 | 2.54× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 633,835.2 | 249,412.0 | 2.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,705.1 | 670.6 | 2.54× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,915.7 | 5,471.2 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,234.5 | 485.3 | 2.54× faster |
| frombuffer.offset | 3 elements | 477.3 | 187.7 | 2.54× faster |
| bitwise or | 1,024 elements | 683.7 | 268.8 | 2.54× faster |
| integer add | 3 elements, int64 | 365.7 | 143.7 | 2.54× faster |
| add | 3 elements | 370.7 | 145.7 | 2.54× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,923.2 | 5,471.0 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,787.1 | 1,094.9 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,155.9 | 454.0 | 2.55× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,589.3 | 8,477.8 | 2.55× faster |
| bitwise invert | 3 elements | 330.0 | 129.6 | 2.55× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 577,342.4 | 226,669.9 | 2.55× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 576,630.9 | 226,385.1 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,053.3 | 413.4 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,125.6 | 441.7 | 2.55× faster |
| invert | 3 elements | 329.9 | 129.4 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,566.4 | 1,790.5 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.4 | 521.3 | 2.55× faster |
| left shift | 3 elements | 368.9 | 144.6 | 2.55× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 241,778.0 | 94,765.7 | 2.55× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,363,996.0 | 1,318,507.7 | 2.55× faster |
| bitwise xor | 3 elements | 364.7 | 142.9 | 2.55× faster |
| sqrt | 3 elements | 328.5 | 128.7 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,252.5 | 490.5 | 2.55× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,557,017.3 | 1,392,169.0 | 2.56× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,973.8 | 5,464.8 | 2.56× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,362,071.7 | 1,314,048.0 | 2.56× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,267.5 | 886.1 | 2.56× faster |
| reshape | 3 elements | 658.8 | 257.4 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.0 | 485.7 | 2.56× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,277.1 | 888.9 | 2.56× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,278.5 | 889.4 | 2.56× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,225.1 | 80,474.1 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.8 | 518.1 | 2.56× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,009.5 | 393.9 | 2.56× faster |
| logical not | 3 elements | 337.3 | 131.6 | 2.56× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,275.8 | 886.5 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,313.1 | 511.5 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.2 | 488.2 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,059.2 | 412.1 | 2.57× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,189.4 | 15,633.4 | 2.57× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 726.9 | 282.6 | 2.57× faster |
| arange: float dtype | 576 elements | 711.9 | 276.7 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,429.1 | 944.0 | 2.57× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,279.6 | 885.9 | 2.57× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,283.3 | 887.1 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,063.8 | 413.2 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,354.0 | 2,078.9 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.9 | 449.8 | 2.58× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 242,302.6 | 94,028.8 | 2.58× faster |
| maximum | 3 elements | 381.1 | 147.9 | 2.58× faster |
| divide | 3 elements | 374.4 | 145.3 | 2.58× faster |
| right shift | 3 elements | 371.9 | 144.2 | 2.58× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,273.3 | 79,967.1 | 2.58× faster |
| integer abs | 3 elements, int64 | 332.3 | 128.7 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,289.9 | 499.7 | 2.58× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,203.6 | 3,560.1 | 2.59× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,295.3 | 887.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,401.0 | 2,087.4 | 2.59× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 474,830.9 | 183,392.3 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.4 | 128.0 | 2.59× faster |
| arange | 3 elements | 367.4 | 141.9 | 2.59× faster |
| Output reuse: hypot | 8 × 3, float64 | 750.0 | 289.5 | 2.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,555.0 | 56,170.3 | 2.59× faster |
| ceil | 3 elements | 338.9 | 130.7 | 2.59× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,231.6 | 79,890.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,176.1 | 453.1 | 2.60× faster |
| trunc | 1,024 elements | 705.8 | 271.7 | 2.60× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,358.1 | 522.6 | 2.60× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 771,626.6 | 296,609.0 | 2.60× faster |
| bitwise xor | 1,024 elements | 697.4 | 267.9 | 2.60× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,054.2 | 12,682.7 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.2 | 450.4 | 2.61× faster |
| ceil | 1,024 elements | 612.5 | 234.9 | 2.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,160.8 | 10,800.4 | 2.61× faster |
| diagonal | 32 × 32 | 627.7 | 240.7 | 2.61× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,101.5 | 1,189.3 | 2.61× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,862.4 | 1,097.6 | 2.61× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,930.9 | 3,040.6 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 475,026.7 | 181,790.4 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,436.0 | 2,078.9 | 2.61× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,123.8 | 3,105.9 | 2.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,932.7 | 55,773.6 | 2.62× faster |
| logical or | 3 elements | 392.7 | 149.9 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,208.0 | 1,988.1 | 2.62× faster |
| sign | 1,024 elements | 1,192.6 | 455.2 | 2.62× faster |
| squeeze | 1 × 3 | 288.1 | 109.9 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.7 | 2,078.9 | 2.62× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,149.0 | 24,094.9 | 2.62× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 19,946.1 | 7,605.4 | 2.62× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,067.2 | 406.9 | 2.62× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,234.7 | 24,107.0 | 2.62× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,551.3 | 591.2 | 2.62× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,427.7 | 78,590.4 | 2.63× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,252.6 | 15,319.2 | 2.63× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 833.6 | 317.2 | 2.63× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,850.1 | 4,884.9 | 2.63× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,606.3 | 78,529.2 | 2.63× faster |
| flip | 3 elements | 409.3 | 155.5 | 2.63× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 12,970.7 | 4,919.5 | 2.64× faster |
| logical xor | 3 elements | 374.1 | 141.8 | 2.64× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,423.1 | 918.5 | 2.64× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,233.1 | 3,500.1 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,147.2 | 434.3 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,324.2 | 501.0 | 2.64× faster |
| flip | 1,024 elements | 410.4 | 155.3 | 2.64× faster |
| fliplr | 1,024 elements | 353.1 | 133.6 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,325.9 | 501.6 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,171.7 | 443.1 | 2.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 736.0 | 278.3 | 2.64× faster |
| dot | 1,024 elements | 638.8 | 241.4 | 2.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 483,811.7 | 182,701.9 | 2.65× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,179.5 | 3,088.7 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,228.8 | 1,974.0 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,681.7 | 78,019.7 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,132.4 | 427.4 | 2.65× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,376.8 | 519.3 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,055.7 | 398.2 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.0 | 149.0 | 2.65× faster |
| shape | 1,024 elements | 218.9 | 82.5 | 2.65× faster |
| shape | 3 elements | 219.4 | 82.7 | 2.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,609.9 | 77,862.5 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,133.0 | 426.8 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,249.6 | 470.7 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,397.4 | 2,031.3 | 2.66× faster |
| diag | 3 elements | 1,043.3 | 392.4 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,145.0 | 1,934.5 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,257.1 | 1,975.8 | 2.66× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,947.5 | 1,107.6 | 2.66× faster |
| integer multiply | 3 elements, int64 | 382.9 | 143.9 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,056.5 | 396.8 | 2.66× faster |
| abs | 1,024 elements | 627.3 | 235.6 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,214.0 | 1,957.5 | 2.66× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,229.0 | 461.4 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,336.5 | 501.6 | 2.66× faster |
| sign | 3 elements | 342.7 | 128.6 | 2.66× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,539.1 | 6,580.1 | 2.67× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,533.1 | 950.1 | 2.67× faster |
| abs | 3 elements | 342.7 | 128.5 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,342.6 | 503.6 | 2.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,252.0 | 469.3 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,061.6 | 397.8 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 484,268.9 | 181,418.1 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,447.7 | 2,040.6 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,146.1 | 429.3 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,223.9 | 1,956.6 | 2.67× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,333.1 | 499.3 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,142.6 | 427.9 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,269.2 | 3,096.3 | 2.67× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 784,908.0 | 293,852.8 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,060.4 | 397.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,069.6 | 1,523.5 | 2.67× faster |
| multiply | 3 elements | 388.2 | 145.3 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,192.7 | 446.3 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,185.1 | 1,939.9 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,133.2 | 424.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,106.9 | 414.1 | 2.67× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,530.7 | 946.6 | 2.67× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,525.1 | 944.3 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,299.5 | 3,101.7 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,106.8 | 413.6 | 2.68× faster |
| 3D vector absolute value | pre-existing rows | 343.5 | 128.3 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,057.1 | 394.6 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,310.8 | 489.1 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,456.1 | 2,035.6 | 2.68× faster |
| absolute | 3 elements | 344.5 | 128.5 | 2.68× faster |
| integer operator.absolute | 1,024 elements, int64 | 690.6 | 257.6 | 2.68× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 150,025.0 | 55,943.7 | 2.68× faster |
| minimum | 3 elements | 399.4 | 148.9 | 2.68× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 855.4 | 318.7 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,324.9 | 493.6 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,107.8 | 412.7 | 2.68× faster |
| bitwise not | 3 elements | 348.0 | 129.6 | 2.68× faster |
| floor | 3 elements | 356.7 | 132.9 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,238.3 | 461.1 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,153.0 | 429.3 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,165.4 | 433.8 | 2.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,450.3 | 10,218.3 | 2.69× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,747.8 | 1,022.1 | 2.69× faster |
| 2D vector absolute value | pre-existing rows | 342.9 | 127.6 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,111.7 | 413.2 | 2.69× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,323.0 | 2,350.0 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,238.6 | 460.0 | 2.69× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,101.8 | 1,523.4 | 2.69× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,944.9 | 722.2 | 2.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,166.9 | 433.3 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.1 | 464.9 | 2.69× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 280,128.6 | 104,003.0 | 2.69× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 280,419.4 | 104,031.7 | 2.70× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,105.1 | 4,856.4 | 2.70× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,003.0 | 371.4 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.2 | 485.0 | 2.70× faster |
| integer positive | 1,024 elements, int64 | 603.4 | 223.1 | 2.70× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,536.7 | 8,329.6 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,247.7 | 461.0 | 2.71× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,571.5 | 6,492.1 | 2.71× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,050.2 | 14,794.6 | 2.71× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,531.4 | 935.1 | 2.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,843.9 | 10,282.7 | 2.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,352.1 | 868.6 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,255.3 | 463.5 | 2.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,034.1 | 14,773.9 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.9 | 485.3 | 2.71× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,592.0 | 587.1 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,062.8 | 1,127.2 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,036.2 | 1,117.4 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,172.0 | 1,535.3 | 2.72× faster |
| not equal | 3 elements | 378.1 | 139.1 | 2.72× faster |
| integer equal | 3 elements, int64 | 369.6 | 135.7 | 2.72× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,747.2 | 2,109.1 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,429.0 | 1,992.0 | 2.73× faster |
| integer operator.positive | 1,024 elements, int64 | 670.9 | 246.1 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.4 | 1,503.9 | 2.73× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,114.2 | 408.6 | 2.73× faster |
| count nonzero | 1,024 elements | 789.5 | 289.5 | 2.73× faster |
| operator.divmod | 3 elements | 1,056.7 | 387.5 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,292.6 | 473.9 | 2.73× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,906.0 | 1,798.4 | 2.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,169.3 | 428.6 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,280.0 | 468.9 | 2.73× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 801.1 | 293.4 | 2.73× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,199.7 | 805.4 | 2.73× faster |
| floor | 1,024 elements | 625.0 | 228.7 | 2.73× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,594.0 | 155,082.0 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.2 | 415.1 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,358.3 | 495.7 | 2.74× faster |
| integer divmod | 3 elements, int64 | 997.6 | 363.9 | 2.74× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,554.8 | 930.9 | 2.74× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,656.6 | 155,030.0 | 2.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 768.8 | 279.8 | 2.75× faster |
| absolute | 1,024 elements | 626.7 | 228.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.6 | 485.9 | 2.75× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,065.4 | 1,476.4 | 2.75× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,074.7 | 1,478.7 | 2.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,472.8 | 534.4 | 2.76× faster |
| integer greater equal | 3 elements, int64 | 373.9 | 135.5 | 2.76× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,250.3 | 452.9 | 2.76× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,774.4 | 1,729.0 | 2.76× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,813.1 | 1,741.9 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,509.5 | 1,993.0 | 2.76× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,467,584.4 | 530,662.8 | 2.77× faster |
| operator.divmod | 1,024 elements | 10,293.1 | 3,721.4 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,172.1 | 423.7 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,016.9 | 1,090.5 | 2.77× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,010.4 | 726.1 | 2.77× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,413.8 | 510.4 | 2.77× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,208.7 | 797.2 | 2.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 911,702.0 | 328,885.4 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,278.0 | 461.0 | 2.77× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,084.7 | 390.7 | 2.78× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,372.8 | 494.2 | 2.78× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,387.4 | 499.2 | 2.78× faster |
| fliplr | 3 elements | 352.8 | 126.9 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,176.8 | 423.3 | 2.78× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,405.0 | 505.0 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,149.9 | 413.3 | 2.78× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 681.2 | 244.8 | 2.78× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,590.8 | 929.9 | 2.79× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,951.8 | 17,211.6 | 2.79× faster |
| integer divmod | 1,024 elements, int64 | 10,239.5 | 3,674.0 | 2.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.3 | 415.1 | 2.79× faster |
| less equal | 3 elements | 381.0 | 136.6 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,427.2 | 1,945.8 | 2.79× faster |
| Array protocol: pickle | 3 int64 elements | 4,053.0 | 1,452.9 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,199.2 | 429.9 | 2.79× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,115.1 | 1,474.8 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,424.4 | 1,944.0 | 2.79× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,136.2 | 1,839.1 | 2.79× faster |
| integer negative | 3 elements, int64 | 355.0 | 127.1 | 2.79× faster |
| divmod | 3 elements | 1,003.6 | 359.1 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,376.1 | 1,923.5 | 2.80× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,604.1 | 931.5 | 2.80× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,407.9 | 503.5 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,027.1 | 1,081.0 | 2.80× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 839.2 | 299.5 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,049.1 | 1,088.0 | 2.80× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,352.2 | 837.8 | 2.81× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,583.3 | 919.9 | 2.81× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,903.8 | 1,033.6 | 2.81× faster |
| Contour: multiply row | 32 × 3, float64 | 1,054.7 | 375.2 | 2.81× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,617.4 | 930.1 | 2.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.2 | 426.9 | 2.82× faster |
| inner | 1,024 elements | 848.9 | 301.0 | 2.82× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,160.2 | 13,157.9 | 2.82× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,685.3 | 950.4 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,051.4 | 1,079.7 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 429.2 | 2.83× faster |
| greater | 3 elements | 383.4 | 135.6 | 2.83× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,167.2 | 2,179.0 | 2.83× faster |
| array equiv | 1,024 elements | 1,969.8 | 695.9 | 2.83× faster |
| operator.xor | 1,024 elements | 791.0 | 279.4 | 2.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,043.9 | 368.7 | 2.83× faster |
| Contour: multiply row | 31 × 3, float64 | 1,061.0 | 374.4 | 2.83× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,333.2 | 470.3 | 2.83× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,077.9 | 1,437.6 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,306.1 | 460.3 | 2.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.7 | 427.7 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,351.4 | 475.6 | 2.84× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,697.5 | 949.1 | 2.84× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,427.7 | 853.9 | 2.84× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,450.6 | 510.2 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,447.5 | 508.7 | 2.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,085.0 | 381.2 | 2.85× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,423.5 | 851.4 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,319.5 | 1,166.2 | 2.85× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,453.7 | 510.6 | 2.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,051.1 | 369.0 | 2.85× faster |
| Output reuse: round | 512 × 3, float64 | 1,362.3 | 478.2 | 2.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,045.8 | 367.0 | 2.85× faster |
| hstack | 1,024 elements | 1,767.4 | 619.9 | 2.85× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,431.5 | 852.4 | 2.85× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 914.2 | 320.3 | 2.85× faster |
| Array method: max | 1,024 elements | 712.3 | 249.4 | 2.86× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,190.3 | 2,166.5 | 2.86× faster |
| trace | 32 × 32 | 1,017.4 | 356.1 | 2.86× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,440.8 | 854.2 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 964.5 | 337.4 | 2.86× faster |
| array equal | 1,024 elements | 1,759.4 | 615.3 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,136.2 | 397.3 | 2.86× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,665.6 | 931.9 | 2.86× faster |
| integer not equal | 3 elements, int64 | 393.5 | 137.6 | 2.86× faster |
| Array method: min | 1,024 elements | 713.2 | 249.3 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,615.5 | 1,263.5 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,055.1 | 1,067.3 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,539.7 | 1,934.7 | 2.86× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,158.8 | 2,150.8 | 2.86× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,210.1 | 2,164.7 | 2.87× faster |
| Contour: isfinite all | 2,048 elements | 1,645.1 | 573.1 | 2.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 732.5 | 255.2 | 2.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,048.0 | 364.9 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,134.8 | 395.1 | 2.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,231.8 | 428.7 | 2.87× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,514.0 | 526.9 | 2.87× faster |
| Contour: multiply row | 36 × 2, float64 | 1,062.9 | 369.9 | 2.87× faster |
| equal | 3 elements | 397.0 | 138.1 | 2.87× faster |
| trace | 1 × 3 | 1,012.3 | 352.2 | 2.87× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,656.7 | 923.6 | 2.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.0 | 425.1 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,006.1 | 349.5 | 2.88× faster |
| integer greater | 3 elements, int64 | 390.2 | 135.5 | 2.88× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 37,131.1 | 12,879.5 | 2.88× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 22,954.9 | 7,961.6 | 2.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,233.8 | 427.8 | 2.88× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,687.5 | 931.7 | 2.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,204.1 | 417.0 | 2.89× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,746.2 | 950.8 | 2.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,055.3 | 365.3 | 2.89× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,539.9 | 2,954.0 | 2.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,053.5 | 364.4 | 2.89× faster |
| add | 1,024 elements | 843.2 | 291.6 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,370.5 | 473.4 | 2.90× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,600.2 | 2,970.3 | 2.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,047.7 | 361.8 | 2.90× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,450.2 | 500.7 | 2.90× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 274,369.6 | 94,729.6 | 2.90× faster |
| Array method: prod | 3 elements | 666.3 | 230.0 | 2.90× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,112.0 | 10,047.5 | 2.90× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,591.3 | 2,962.8 | 2.90× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,591.8 | 2,962.9 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,620.8 | 1,248.5 | 2.90× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,636.1 | 2,977.2 | 2.90× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,224.0 | 2,145.2 | 2.90× faster |
| integer operator.invert | 1,024 elements, int64 | 625.6 | 215.6 | 2.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,056.3 | 363.7 | 2.90× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,758.8 | 2,670.2 | 2.91× faster |
| integer less | 3 elements, int64 | 399.7 | 137.5 | 2.91× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,428.2 | 491.2 | 2.91× faster |
| Arguments: full like array fill | 8 × 3, float64 | 779.7 | 267.7 | 2.91× faster |
| diag | 32 elements | 1,405.7 | 482.5 | 2.91× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,181.0 | 2,121.5 | 2.91× faster |
| integer less equal | 3 elements, int64 | 397.6 | 136.5 | 2.91× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 73,449.2 | 25,200.9 | 2.91× faster |
| Contour: multiply row | 40 × 2, float64 | 1,086.4 | 372.5 | 2.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,036.0 | 354.6 | 2.92× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,074.0 | 41,756.9 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,826.3 | 5,751.5 | 2.93× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,125,616.8 | 724,720.6 | 2.93× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,825.4 | 5,736.6 | 2.93× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,626.3 | 894.7 | 2.94× faster |
| greater equal | 3 elements | 399.9 | 136.1 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,138.1 | 1,066.9 | 2.94× faster |
| less | 3 elements | 405.6 | 137.9 | 2.94× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,140.6 | 6,504.5 | 2.94× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,254.4 | 7,560.8 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,244.5 | 422.7 | 2.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,869.6 | 1,312.1 | 2.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,079.5 | 366.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,422.1 | 2,177.1 | 2.95× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,334.1 | 451.7 | 2.95× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,560.2 | 866.5 | 2.95× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,119.9 | 378.9 | 2.96× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,644.8 | 893.9 | 2.96× faster |
| in-place mod | 3 elements | 939.0 | 317.3 | 2.96× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 37,730.7 | 12,751.3 | 2.96× faster |
| Output reuse: add | 32,768 elements, packed float64 | 19,403.8 | 6,557.5 | 2.96× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,779.3 | 2,966.8 | 2.96× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,205.5 | 407.2 | 2.96× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,813.8 | 2,976.3 | 2.96× faster |
| negative | 3 elements | 378.0 | 127.6 | 2.96× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,611.3 | 543.8 | 2.96× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,574.7 | 867.8 | 2.97× faster |
| Contour: multiply row | 47 × 2, float64 | 1,123.2 | 378.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,315.2 | 442.8 | 2.97× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,769.9 | 2,952.7 | 2.97× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,371.4 | 798.0 | 2.97× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,365.7 | 795.7 | 2.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,008.7 | 2,692.1 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,395.2 | 469.0 | 2.97× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,388.8 | 802.6 | 2.98× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,554.9 | 2,538.0 | 2.98× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,766.8 | 2,942.1 | 2.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,915.5 | 1,313.1 | 2.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,414.5 | 2,151.0 | 2.98× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,173.6 | 2,401.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,329.0 | 444.7 | 2.99× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 432,399.6 | 144,632.0 | 2.99× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,765.1 | 590.4 | 2.99× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 432,204.0 | 144,447.1 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,334.5 | 2,116.4 | 2.99× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,386.5 | 1,799.5 | 2.99× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,132.0 | 8,726.6 | 2.99× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,988.1 | 2,667.5 | 2.99× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,471.6 | 2,494.6 | 3.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,688.1 | 4,568.8 | 3.00× faster |
| Contour: multiply row | 48 × 2, float64 | 1,142.4 | 381.2 | 3.00× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,592.7 | 8,872.5 | 3.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,063.9 | 2,689.7 | 3.00× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,216.8 | 2,073.4 | 3.00× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,427.5 | 1,808.2 | 3.00× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,985.0 | 2,659.7 | 3.00× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,724.7 | 13,225.7 | 3.00× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,566.0 | 7,513.0 | 3.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,395,991.2 | 464,744.2 | 3.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 214,473.8 | 71,298.7 | 3.01× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,527.9 | 2,502.2 | 3.01× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,373.0 | 1,785.9 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,181.9 | 2,054.4 | 3.01× faster |
| in-place floor divide | 3 elements | 976.8 | 324.6 | 3.01× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 214,789.2 | 71,359.8 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,355.2 | 450.2 | 3.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,137.4 | 377.6 | 3.01× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,468.8 | 487.5 | 3.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,196,181.6 | 1,060,641.8 | 3.01× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,749.6 | 912.2 | 3.01× faster |
| broadcast arrays | 3 elements | 1,079.0 | 357.7 | 3.02× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,532.5 | 2,496.6 | 3.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,452.0 | 2,137.0 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,414.8 | 468.4 | 3.02× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,415.1 | 799.2 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,085.9 | 359.3 | 3.02× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,058.6 | 350.2 | 3.02× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,431.0 | 803.2 | 3.03× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,296.4 | 427.5 | 3.03× faster |
| Contour: bound column add | 40 × 2, float64 | 570.5 | 188.0 | 3.04× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,177.6 | 156,111.7 | 3.04× faster |
| integer operator.negative | 1,024 elements, int64 | 656.4 | 216.0 | 3.04× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,347.0 | 443.0 | 3.04× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 273,425.0 | 89,922.0 | 3.04× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,817.8 | 597.8 | 3.04× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,735.8 | 7,462.5 | 3.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,991.6 | 16,405.3 | 3.05× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,740.6 | 898.6 | 3.05× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,407.0 | 1,117.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,248.0 | 1,720.5 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,523.2 | 8,692.5 | 3.05× faster |
| 3D vector component-wise division | pre-existing rows | 412.2 | 135.0 | 3.05× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,596.7 | 24,758.5 | 3.05× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,443.5 | 800.1 | 3.05× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,806.3 | 2,554.2 | 3.06× faster |
| sort | 3 elements, non-monotonic | 826.7 | 270.2 | 3.06× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,862.0 | 25,114.2 | 3.06× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,923.5 | 139,475.8 | 3.06× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,233.7 | 21,306.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,044.5 | 1,645.9 | 3.06× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,906.4 | 621.9 | 3.07× faster |
| integer operator.add | 1,024 elements, int64 | 767.4 | 250.3 | 3.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,699.2 | 2,510.9 | 3.07× faster |
| where | 3 elements | 839.4 | 273.7 | 3.07× faster |
| normalize | 1,024 elements | 2,691.9 | 877.3 | 3.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,707.7 | 154,696.6 | 3.07× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,793.6 | 584.3 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 521.0 | 169.6 | 3.07× faster |
| 2D vector component-wise division | pre-existing rows | 411.0 | 133.8 | 3.07× faster |
| random.rand | 3 elements | 548.5 | 178.6 | 3.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,284.1 | 1,719.5 | 3.07× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,529.6 | 823.0 | 3.07× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,182.3 | 2,336.5 | 3.07× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,524.0 | 1,797.0 | 3.07× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,224.1 | 154,544.0 | 3.08× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,347.4 | 154,312.4 | 3.08× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,526.2 | 495.3 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,090.0 | 1,651.9 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,732.7 | 1,535.7 | 3.08× faster |
| clip | 1,024 elements | 2,416.1 | 782.8 | 3.09× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,827.7 | 24,872.7 | 3.09× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,370.9 | 767.4 | 3.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,688.5 | 2,486.4 | 3.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,400.0 | 2,391.3 | 3.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,927.9 | 12,899.9 | 3.10× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,196.6 | 386.5 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,575.9 | 2,444.3 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,889.3 | 1,577.3 | 3.10× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,588.5 | 1,797.8 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,205.3 | 387.7 | 3.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,883.5 | 1,570.4 | 3.11× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,548.2 | 819.4 | 3.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,775.5 | 1,213.9 | 3.11× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,267.7 | 62,129.1 | 3.11× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,276.3 | 7,482.4 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 358.5 | 115.2 | 3.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,789.2 | 1,217.9 | 3.11× faster |
| squared length | 1,024 elements | 708.4 | 227.7 | 3.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,131.7 | 62,052.6 | 3.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,553.2 | 2,426.4 | 3.11× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,788.3 | 574.2 | 3.11× faster |
| operator.right shift | 3 elements | 420.2 | 134.9 | 3.12× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,662.2 | 854.3 | 3.12× faster |
| array equiv | 3 elements | 1,523.4 | 488.7 | 3.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,378.2 | 442.1 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 422.5 | 135.5 | 3.12× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 430,103.5 | 137,881.4 | 3.12× faster |
| bool | scalar 1,024 | 259.3 | 83.1 | 3.12× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 430,532.8 | 137,946.6 | 3.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 419.9 | 134.4 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,715.0 | 4,389.0 | 3.12× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,533.9 | 2,410.8 | 3.13× faster |
| bool | scalar 3 | 259.0 | 82.9 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 371.9 | 118.9 | 3.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,540.2 | 1,131.5 | 3.13× faster |
| operator.left shift | 3 elements | 423.0 | 135.1 | 3.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,988.1 | 24,909.1 | 3.13× faster |
| argwhere | 1,024 elements | 5,153.5 | 1,645.7 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,213.1 | 387.4 | 3.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,610.5 | 4,345.0 | 3.13× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,537,357.3 | 20,266,916.7 | 3.14× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,779.3 | 566.7 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,003.3 | 1,592.8 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,175.1 | 1,646.2 | 3.14× faster |
| 2D vector subtraction | pre-existing rows | 422.3 | 134.2 | 3.15× faster |
| Output reuse: add | 1,024 elements, packed float64 | 820.9 | 260.9 | 3.15× faster |
| operator.xor | 3 elements | 421.6 | 134.0 | 3.15× faster |
| integer operator.absolute | 3 elements, int64 | 372.5 | 118.3 | 3.15× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,142.3 | 61,335.9 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,285.1 | 5,806.6 | 3.15× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,721.9 | 14,200.9 | 3.15× faster |
| Arguments: full dtype | 8 × 3, int64 | 907.1 | 288.0 | 3.15× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,609.0 | 1,780.3 | 3.15× faster |
| integer operator.add | 3 elements, int64 | 421.1 | 133.6 | 3.15× faster |
| 3D vector addition | pre-existing rows | 426.4 | 135.3 | 3.15× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,612.3 | 1,780.0 | 3.15× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,801.4 | 571.4 | 3.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 851.0 | 269.7 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,328.0 | 1,688.0 | 3.16× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,323.4 | 61,198.9 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,351.5 | 1,693.6 | 3.16× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,999.2 | 1,581.6 | 3.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,151.5 | 1,629.8 | 3.16× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,252.3 | 1,660.2 | 3.16× faster |
| 2D vector addition | pre-existing rows | 426.5 | 134.8 | 3.16× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,364.6 | 747.1 | 3.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,033.2 | 1,590.1 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 425.8 | 134.5 | 3.17× faster |
| eye | 2 × 2 | 1,070.6 | 338.0 | 3.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,985.7 | 1,257.8 | 3.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 428.8 | 135.3 | 3.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,899.9 | 55,171.6 | 3.17× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,694.8 | 850.0 | 3.17× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,067.6 | 336.4 | 3.17× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,674.3 | 842.4 | 3.17× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,855.9 | 55,071.1 | 3.18× faster |
| integer operator.multiply | 3 elements, int64 | 424.0 | 133.3 | 3.18× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,673.8 | 840.2 | 3.18× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 483,903.9 | 152,032.3 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,213.5 | 5,722.1 | 3.18× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,545.3 | 42,895.4 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,184.9 | 5,711.6 | 3.18× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,595.2 | 814.6 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,445.7 | 453.6 | 3.19× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 76,301.9 | 23,929.1 | 3.19× faster |
| ix | 1,024 elements | 1,945.8 | 610.2 | 3.19× faster |
| in-place multiply | 1,024 elements | 1,311.1 | 410.9 | 3.19× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,672.5 | 837.2 | 3.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,294.0 | 42,695.3 | 3.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 425.7 | 133.3 | 3.19× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,166.6 | 12,888.0 | 3.19× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,729.8 | 854.5 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,522.0 | 2,980.5 | 3.19× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,726.5 | 853.1 | 3.20× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,743.8 | 1,794.9 | 3.20× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,329.0 | 415.3 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,902.8 | 1,531.3 | 3.20× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,716.2 | 1,784.1 | 3.20× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,467.6 | 3,889.8 | 3.21× faster |
| Array method: sum | 1,024 elements | 761.2 | 237.5 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,008.6 | 1,249.9 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,069.5 | 1,580.4 | 3.21× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,603.7 | 42,585.3 | 3.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,865.2 | 12,113.9 | 3.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,535.4 | 1,101.9 | 3.21× faster |
| in-place true divide | 3 elements | 968.0 | 301.5 | 3.21× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,029.3 | 12,156.6 | 3.21× faster |
| unique: return index | 512 elements | 14,441.9 | 4,493.5 | 3.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,248.3 | 42,391.0 | 3.21× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,068.1 | 1,265.6 | 3.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,700.3 | 45,309.7 | 3.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,507.7 | 2,334.3 | 3.22× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,057.3 | 12,126.8 | 3.22× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,131.0 | 58,375.4 | 3.22× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,428.0 | 58,443.4 | 3.22× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,017.9 | 58,316.2 | 3.22× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,757.7 | 1,164.9 | 3.23× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,066.2 | 12,109.1 | 3.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,574.5 | 3,896.6 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,986.5 | 1,545.1 | 3.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,259.5 | 1,629.0 | 3.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,421.1 | 2,298.3 | 3.23× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,669.4 | 171,129.1 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 147,015.3 | 45,518.4 | 3.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,493.7 | 3,866.2 | 3.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 429,694.3 | 132,961.5 | 3.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,986.4 | 45,471.7 | 3.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,895.4 | 1,514.1 | 3.23× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,872.9 | 3,981.4 | 3.23× faster |
| logical not | 1,024 elements | 1,084.3 | 335.0 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,513.0 | 2,320.7 | 3.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,814.2 | 1,486.6 | 3.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,651.6 | 45,280.4 | 3.24× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,771.2 | 1,164.2 | 3.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,709.2 | 132,850.0 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,211.3 | 1,606.7 | 3.24× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,725.3 | 839.8 | 3.25× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,195.3 | 170,146.9 | 3.25× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,952.6 | 601.5 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,672.8 | 1,131.3 | 3.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,647.8 | 3,894.1 | 3.25× faster |
| full | 1,024 elements | 1,056.8 | 325.4 | 3.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,656.0 | 3,890.3 | 3.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,784.9 | 2,392.6 | 3.25× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,466.5 | 450.6 | 3.25× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,411.9 | 740.9 | 3.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 147,088.3 | 45,145.6 | 3.26× faster |
| array equal | 3 elements | 1,316.7 | 404.0 | 3.26× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,395.0 | 734.6 | 3.26× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,497.3 | 1,071.2 | 3.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,613.7 | 3,863.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 2,970.1 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,222.5 | 1,597.6 | 3.27× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,065.5 | 325.8 | 3.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,938.9 | 3,954.8 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,308.7 | 1,622.4 | 3.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,292.9 | 1,617.5 | 3.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,051.9 | 1,543.7 | 3.27× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,136.4 | 2,791.3 | 3.27× faster |
| copy | 3 elements | 458.4 | 139.9 | 3.28× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,730.7 | 6,629.5 | 3.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,178,486.0 | 969,367.2 | 3.28× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,091.1 | 2,771.8 | 3.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,017.7 | 310.1 | 3.28× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,007.6 | 1,525.9 | 3.28× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,794.9 | 6,640.9 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,943.4 | 1,201.0 | 3.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,884.4 | 1,487.3 | 3.28× faster |
| rollaxis | 16 × 64 | 616.1 | 187.5 | 3.29× faster |
| integer operator.subtract | 3 elements, int64 | 438.0 | 133.3 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,506.1 | 457.7 | 3.29× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,184.4 | 1,575.5 | 3.29× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,650.6 | 805.3 | 3.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,122.2 | 644.2 | 3.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,885.4 | 3,607.5 | 3.29× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,979.9 | 600.8 | 3.30× faster |
| interp.unordered | 1,024 elements | 61,081.3 | 18,506.0 | 3.30× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,024.9 | 309.9 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,050.6 | 1,525.8 | 3.31× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,641.9 | 797.0 | 3.31× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,098.0 | 331.2 | 3.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,003.3 | 1,508.8 | 3.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,122.7 | 2,749.5 | 3.32× faster |
| flatnonzero | 3 elements | 902.4 | 271.8 | 3.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,054.7 | 166,539.4 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,332.2 | 1,304.5 | 3.32× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,066.8 | 166,534.8 | 3.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,657.3 | 6,520.7 | 3.32× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,641.2 | 6,512.5 | 3.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,280.5 | 52,729.9 | 3.32× faster |
| ix | 3 elements | 1,956.0 | 587.8 | 3.33× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,744.6 | 166,114.1 | 3.33× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,980.5 | 595.2 | 3.33× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,538.1 | 11,276.5 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,245.1 | 5,180.3 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,303.5 | 166,102.4 | 3.33× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,305.8 | 19,291.0 | 3.33× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,531.8 | 1,058.6 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,026.4 | 1,506.5 | 3.34× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,561.5 | 1,666.6 | 3.34× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,922.0 | 11,962.4 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,295.6 | 5,181.7 | 3.34× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,661.8 | 797.4 | 3.34× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,512.8 | 1,052.1 | 3.34× faster |
| cumsum | 1,024 elements | 3,927.4 | 1,175.7 | 3.34× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,357.7 | 13,266.7 | 3.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,170.9 | 2,742.3 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,505.4 | 450.0 | 3.35× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,371.2 | 409.8 | 3.35× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,826.1 | 1,442.1 | 3.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,431.9 | 1,623.1 | 3.35× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,941.7 | 52,250.3 | 3.35× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,128.7 | 2,723.8 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,138.4 | 4,512.0 | 3.36× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,952.4 | 11,903.9 | 3.36× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,834.9 | 1,440.5 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,894.0 | 564.2 | 3.36× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,388.4 | 711.4 | 3.36× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,145.2 | 2,722.6 | 3.36× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,276.6 | 379.8 | 3.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,681.6 | 797.6 | 3.36× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,300.6 | 13,173.6 | 3.36× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,020.3 | 10,992.5 | 3.37× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,416.1 | 3,686.1 | 3.37× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,565.2 | 110,005.0 | 3.37× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,863.7 | 11,827.5 | 3.37× faster |
| full like | 1,024 elements | 1,245.2 | 369.4 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,660.5 | 1,382.4 | 3.37× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,177.5 | 8,061.3 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,198.4 | 4,505.7 | 3.37× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,989.5 | 11,845.1 | 3.38× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 379,792.2 | 112,434.8 | 3.38× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,168.2 | 127,210.0 | 3.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 430,190.9 | 127,184.7 | 3.38× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,356.0 | 13,112.3 | 3.38× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,293.4 | 13,087.6 | 3.38× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,938.3 | 572.3 | 3.39× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 44,772.7 | 13,216.0 | 3.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,869.3 | 551.7 | 3.39× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,518.2 | 3,694.9 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,645.5 | 5,792.5 | 3.39× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,687.8 | 792.1 | 3.39× faster |
| rollaxis | 1 × 3 | 615.8 | 181.5 | 3.39× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 44,680.0 | 13,164.6 | 3.39× faster |
| Array protocol: iter | 1,024 int64 elements | 28,638.4 | 8,436.6 | 3.39× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,975.7 | 581.9 | 3.40× faster |
| 2D vector negation | pre-existing rows | 398.5 | 117.3 | 3.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,844.8 | 3,778.8 | 3.40× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,602.0 | 3,706.0 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,850.9 | 2,013.1 | 3.40× faster |
| eye | 32 × 32 | 1,524.0 | 447.6 | 3.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 893,279.6 | 262,181.8 | 3.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,469.7 | 3,659.8 | 3.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 945.1 | 277.4 | 3.41× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,824.9 | 13,142.7 | 3.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,599.8 | 3,693.8 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,913.7 | 13,164.7 | 3.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,026.0 | 300.6 | 3.41× faster |
| operator.matmul | 1,024 elements | 902.8 | 264.4 | 3.41× faster |
| stack | 1,024 elements | 2,618.7 | 767.0 | 3.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,940.8 | 8,178.8 | 3.42× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,866.7 | 2,009.7 | 3.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,737.7 | 508.3 | 3.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,912.8 | 2,896.5 | 3.42× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,777.2 | 1,979.5 | 3.42× faster |
| Output reuse: equal | 8 × 3, float64 | 571.4 | 166.7 | 3.43× faster |
| take | 3 elements | 901.8 | 263.0 | 3.43× faster |
| ptp | 1,024 elements | 2,819.3 | 821.7 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,596.9 | 3,670.1 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,835.1 | 1,407.5 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,858.1 | 3,739.5 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,367.4 | 1,269.7 | 3.44× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,146.2 | 10,798.6 | 3.44× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,878.0 | 1,417.8 | 3.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,333.7 | 1,548.4 | 3.44× faster |
| integer operator.negative | 3 elements, int64 | 407.7 | 118.3 | 3.45× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,229.2 | 356.5 | 3.45× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,901.3 | 3,451.7 | 3.45× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,910.4 | 554.0 | 3.45× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,162.5 | 1,497.1 | 3.45× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,389.5 | 9,390.1 | 3.45× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,003.2 | 580.3 | 3.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,337.4 | 4,728.6 | 3.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 966.1 | 279.3 | 3.46× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 200,355.4 | 57,898.1 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,715.2 | 2,229.4 | 3.46× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,416.8 | 9,362.7 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,921,255.4 | 554,708.6 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,721.3 | 2,228.6 | 3.46× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 200,595.3 | 57,855.9 | 3.47× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,373.1 | 971.4 | 3.47× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,864.4 | 1,976.4 | 3.47× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,938.1 | 557.5 | 3.48× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,939.9 | 556.7 | 3.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,575.7 | 6,476.5 | 3.49× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,972.5 | 1,425.8 | 3.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,716.2 | 6,511.1 | 3.49× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,438.5 | 57,427.7 | 3.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,736.5 | 6,511.8 | 3.49× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,452.9 | 12,727.1 | 3.49× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,977.0 | 564.8 | 3.50× faster |
| Output reuse: add | 512 × 3, float64 | 961.0 | 274.5 | 3.50× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,936.1 | 1,409.8 | 3.50× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,871.3 | 1,105.3 | 3.50× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,558.0 | 1,014.6 | 3.51× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,614.3 | 1,030.3 | 3.51× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,213,007.0 | 345,762.3 | 3.51× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 383,368.8 | 109,246.2 | 3.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,090.1 | 2,589.5 | 3.51× faster |
| integer operator.not equal | 3 elements, int64 | 446.4 | 127.0 | 3.52× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,836.5 | 57,095.5 | 3.52× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,649.8 | 1,037.6 | 3.52× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,184.9 | 1,473.3 | 3.52× faster |
| Output reuse: greater equal | 8 × 3, float64 | 581.4 | 165.2 | 3.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,721.3 | 2,193.3 | 3.52× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,250.8 | 355.3 | 3.52× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,206.1 | 13,688.7 | 3.52× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,638.5 | 1,032.9 | 3.52× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,376.2 | 56,873.0 | 3.52× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 590,007.8 | 167,456.4 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,219.0 | 1,197.3 | 3.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,425.5 | 2,106.3 | 3.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 575.4 | 163.2 | 3.53× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,467.8 | 56,846.2 | 3.53× faster |
| repeat | 1,024 elements | 2,846.9 | 807.3 | 3.53× faster |
| copy | 1,024 elements | 729.5 | 206.5 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 880.1 | 249.0 | 3.54× faster |
| Array protocol: contains | 1,024 int64 elements | 1,945.8 | 550.2 | 3.54× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 602,086.4 | 170,223.8 | 3.54× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,534.1 | 56,659.7 | 3.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,957.9 | 553.0 | 3.54× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,370.8 | 669.3 | 3.54× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 386,336.4 | 109,055.8 | 3.54× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,657.4 | 1,032.2 | 3.54× faster |
| integer operator.less equal | 3 elements, int64 | 449.3 | 126.8 | 3.54× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,994.2 | 1,407.8 | 3.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,028.5 | 853.3 | 3.55× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,448.4 | 57,307.0 | 3.55× faster |
| Output reuse: less equal | 8 × 3, float64 | 572.6 | 161.3 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 877.1 | 247.0 | 3.55× faster |
| integer operator.equal | 3 elements, int64 | 451.4 | 127.0 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 577.1 | 162.3 | 3.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,173.5 | 2,578.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 883.0 | 247.7 | 3.56× faster |
| integer operator.greater equal | 3 elements, int64 | 450.8 | 126.4 | 3.56× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 297,545.6 | 83,428.0 | 3.57× faster |
| squared distance | 1,024 elements | 1,554.1 | 435.7 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,791.0 | 5,263.9 | 3.57× faster |
| mod | 1,024 elements | 8,095.9 | 2,267.5 | 3.57× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 382,972.0 | 107,155.3 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,245.3 | 628.1 | 3.57× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,031.7 | 10,359.3 | 3.57× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 382,867.0 | 107,080.6 | 3.58× faster |
| integer operator.greater | 3 elements, int64 | 451.4 | 126.2 | 3.58× faster |
| Output reuse: greater | 8 × 3, float64 | 582.2 | 162.7 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 893.6 | 249.8 | 3.58× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,534.1 | 2,103.3 | 3.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,431.0 | 2,073.3 | 3.58× faster |
| 2D vector addition | indexed row, tuple as left operand | 898.9 | 250.6 | 3.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,321.6 | 6,501.4 | 3.59× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,402.3 | 669.5 | 3.59× faster |
| integer operator.less | 3 elements, int64 | 453.8 | 126.5 | 3.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,096.3 | 10,336.3 | 3.59× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,031,336.4 | 1,121,505.8 | 3.59× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,920.7 | 1,090.6 | 3.59× faster |
| 3D vector negation | pre-existing rows | 423.4 | 117.8 | 3.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,430.5 | 4,290.7 | 3.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,885.0 | 8,029.0 | 3.60× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,670.1 | 1,575.2 | 3.60× faster |
| remainder | 1,024 elements | 8,061.8 | 2,238.2 | 3.60× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,393.6 | 663.7 | 3.61× faster |
| int64 | scalar 3 | 293.7 | 81.3 | 3.61× faster |
| int64 | scalar 1,024 | 293.7 | 81.2 | 3.62× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,240,595.0 | 342,558.7 | 3.62× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 296,130.8 | 81,768.0 | 3.62× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,952.5 | 1,090.6 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,451.4 | 1,228.1 | 3.62× faster |
| matmul | 1,024 elements | 898.9 | 247.9 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,414.0 | 1,217.2 | 3.63× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,973,234.8 | 543,234.0 | 3.63× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 825.7 | 227.2 | 3.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 624,215.2 | 171,655.8 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,652.3 | 1,828.7 | 3.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 664.7 | 182.6 | 3.64× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,521.0 | 417.6 | 3.64× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,576.6 | 432.7 | 3.64× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,073.8 | 3,861.8 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,585.5 | 983.8 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 904.5 | 248.0 | 3.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,699.0 | 1,834.5 | 3.65× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,319.8 | 54,778.6 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 919.2 | 251.3 | 3.66× faster |
| copysign | 1,024 elements | 1,323.4 | 361.7 | 3.66× faster |
| intp | scalar 1,024 | 297.5 | 81.3 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,717.8 | 1,835.1 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,480.9 | 1,497.2 | 3.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,664.9 | 1,000.2 | 3.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,143.9 | 1,130.9 | 3.66× faster |
| 2D vector addition | indexed row, tuple as right operand | 909.0 | 248.0 | 3.66× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,179.6 | 321.7 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 926.7 | 252.7 | 3.67× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 299,492.8 | 81,661.2 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 988.4 | 269.4 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.9 | 975.6 | 3.67× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,723.4 | 1,831.6 | 3.67× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,743.0 | 10,276.3 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 924.6 | 251.6 | 3.68× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,997.2 | 543.4 | 3.68× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,010.8 | 1,090.2 | 3.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,961.5 | 54,605.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 916.3 | 248.9 | 3.68× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,026.6 | 10,053.7 | 3.68× faster |
| positive | 1,024 elements | 821.8 | 223.1 | 3.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 394,416.9 | 107,069.3 | 3.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 394,201.4 | 106,978.7 | 3.68× faster |
| integer divide | 1,024 elements, int64 | 2,383.2 | 646.6 | 3.69× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,192.4 | 10,088.6 | 3.69× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,506.9 | 408.7 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,122.2 | 304.1 | 3.69× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,676.0 | 1,808.6 | 3.69× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 302,170.8 | 81,859.4 | 3.69× faster |
| intp | scalar 3 | 297.4 | 80.5 | 3.69× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,764.0 | 10,224.3 | 3.69× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 773.5 | 209.1 | 3.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 679.8 | 183.6 | 3.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,084.6 | 2,453.6 | 3.70× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,287.7 | 617.6 | 3.70× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,265.7 | 10,054.3 | 3.71× faster |
| diff | 1,024 elements | 2,223.7 | 599.9 | 3.71× faster |
| diff | 3 elements | 1,757.9 | 474.2 | 3.71× faster |
| integer true divide | 1,024 elements, int64 | 2,398.8 | 646.6 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 928.8 | 250.1 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,666.7 | 987.5 | 3.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,793.0 | 482.7 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,576.3 | 1,500.7 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,340.9 | 899.0 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,348.8 | 900.5 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 938.2 | 252.2 | 3.72× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,515.0 | 407.0 | 3.72× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,091.4 | 3,247.4 | 3.72× faster |
| around | 3 elements | 956.5 | 256.8 | 3.72× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,020.6 | 810.1 | 3.73× faster |
| Output reuse: all | 512 × 3, float64 | 8,490.8 | 2,276.3 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,509.9 | 1,209.0 | 3.73× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,736.8 | 1,804.7 | 3.73× faster |
| Output reuse: remainder | 8 × 3, float64 | 749.2 | 200.4 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,738.2 | 999.2 | 3.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,148.3 | 1,108.7 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 951.7 | 254.3 | 3.74× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,032.3 | 1,077.0 | 3.74× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,402.2 | 374.1 | 3.75× faster |
| Output reuse: round | 8 × 3, float64 | 878.0 | 234.1 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,316.9 | 1,151.2 | 3.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,823.9 | 8,475.4 | 3.75× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,212.5 | 589.0 | 3.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 571,902.0 | 152,126.0 | 3.76× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 587,736.0 | 156,281.0 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,576.6 | 1,482.7 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 945.8 | 251.3 | 3.76× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,878.4 | 16,168.8 | 3.77× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 577,965.2 | 153,474.4 | 3.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,231.2 | 2,450.5 | 3.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,568.0 | 1,477.7 | 3.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,528.0 | 3,058.4 | 3.77× faster |
| in-place left shift | 1,024 elements | 1,246.5 | 330.6 | 3.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,797.3 | 1,272.5 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,472.2 | 8,346.4 | 3.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,342.6 | 8,310.5 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,551.3 | 941.5 | 3.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,566.2 | 8,353.4 | 3.78× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 792.6 | 209.5 | 3.78× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,547.7 | 2,523.5 | 3.78× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,272.6 | 9,850.9 | 3.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,114.5 | 2,408.8 | 3.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,503.3 | 23,900.1 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,540.9 | 934.6 | 3.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,490.9 | 3,032.5 | 3.79× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,067.5 | 545.4 | 3.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,371.4 | 1,153.0 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,738.5 | 986.1 | 3.79× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 805.9 | 212.6 | 3.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,185.5 | 312.6 | 3.79× faster |
| in-place add | 1,024 elements | 1,188.9 | 313.5 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 960.0 | 253.1 | 3.79× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,473.0 | 8,553.8 | 3.80× faster |
| ones | 1,024 elements | 1,059.2 | 278.9 | 3.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 681,376.6 | 179,400.8 | 3.80× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 43,459.8 | 11,440.8 | 3.80× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,141.4 | 300.4 | 3.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,176.7 | 23,711.7 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 774.0 | 203.5 | 3.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,870.8 | 6,528.2 | 3.81× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,401.2 | 630.0 | 3.81× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,243,865.3 | 326,220.3 | 3.81× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,578.2 | 413.9 | 3.81× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,599.6 | 23,752.3 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,581.8 | 4,345.9 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,197.6 | 1,099.9 | 3.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,872.7 | 2,062.7 | 3.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,184.0 | 23,623.6 | 3.82× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,664.0 | 10,123.6 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,201.9 | 1,099.9 | 3.82× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,811.1 | 9,895.4 | 3.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,601.4 | 1,203.7 | 3.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,889.3 | 38,413.0 | 3.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,337.6 | 871.3 | 3.83× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,736.4 | 16,112.6 | 3.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,684.6 | 8,266.5 | 3.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 769.8 | 200.8 | 3.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,123.0 | 23,501.3 | 3.83× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,850.9 | 1,004.0 | 3.84× faster |
| in-place bitwise or | 1,024 elements | 1,200.6 | 312.9 | 3.84× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 783.0 | 204.1 | 3.84× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 743,864.6 | 193,658.2 | 3.84× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,507.9 | 912.6 | 3.84× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 784.1 | 204.0 | 3.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,124.4 | 1,072.9 | 3.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,719.6 | 38,160.6 | 3.84× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,602.6 | 16,541.0 | 3.85× faster |
| around | 1,024 elements | 1,400.9 | 364.3 | 3.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,795.4 | 1,246.8 | 3.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,888.9 | 1,011.0 | 3.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,293.4 | 8,131.9 | 3.85× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,166.3 | 302.9 | 3.85× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 147,132.3 | 38,211.4 | 3.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,509.3 | 23,492.7 | 3.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,627.1 | 1,200.8 | 3.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 146,260.0 | 37,953.3 | 3.85× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 784.4 | 203.5 | 3.85× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,248.7 | 9,661.9 | 3.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,642.8 | 1,204.1 | 3.86× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,123.4 | 1,587.9 | 3.86× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,681.0 | 10,024.7 | 3.86× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,784.2 | 721.5 | 3.86× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,102.7 | 544.4 | 3.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,544.0 | 23,436.7 | 3.86× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,413.4 | 624.3 | 3.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,407.4 | 8,123.1 | 3.87× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,714.4 | 960.1 | 3.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,425.6 | 8,120.6 | 3.87× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,996.7 | 1,290.9 | 3.87× faster |
| in-place bitwise and | 1,024 elements | 1,220.5 | 314.9 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,052.6 | 1,045.6 | 3.88× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,441.0 | 629.6 | 3.88× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,245,705.6 | 321,074.4 | 3.88× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,615.7 | 930.8 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,871.1 | 995.8 | 3.89× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,492.0 | 5,527.5 | 3.89× faster |
| floor divide | 1,024 elements | 9,066.2 | 2,331.2 | 3.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,685.3 | 1,204.7 | 3.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,012.4 | 1,288.1 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,828.5 | 4,322.0 | 3.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,545.8 | 15,290.2 | 3.89× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,839.8 | 2,011.1 | 3.90× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,751.4 | 15,320.5 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,610.9 | 925.5 | 3.90× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 308,945.8 | 79,150.2 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 373,991.9 | 95,806.5 | 3.90× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,841.7 | 2,007.7 | 3.91× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,115.6 | 541.3 | 3.91× faster |
| argmax | 1,024 elements | 1,174.8 | 300.3 | 3.91× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,879,598.8 | 480,255.2 | 3.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,411.1 | 1,127.0 | 3.91× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,792.6 | 968.6 | 3.92× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,285,276.7 | 328,124.0 | 3.92× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,876,434.6 | 479,010.2 | 3.92× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,819.7 | 719.2 | 3.92× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,238.9 | 1,590.9 | 3.92× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,355.1 | 855.5 | 3.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,507.2 | 638.7 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,516.9 | 23,052.0 | 3.93× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,057.2 | 3,319.4 | 3.93× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,433.7 | 618.6 | 3.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,161.7 | 12,739.9 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 936.3 | 237.7 | 3.94× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,036.4 | 95,654.9 | 3.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,255.0 | 1,079.3 | 3.94× faster |
| identity | 2 × 2 | 1,449.2 | 367.6 | 3.94× faster |
| vecdot | 3 elements | 741.6 | 188.0 | 3.94× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,604.1 | 1,928.0 | 3.94× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 306,684.2 | 77,715.4 | 3.95× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,978.3 | 12,661.3 | 3.95× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,550.6 | 898.8 | 3.95× faster |
| in-place subtract | 1,024 elements | 1,179.5 | 298.5 | 3.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,261.1 | 1,078.3 | 3.95× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,541.9 | 12,781.7 | 3.95× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,548.9 | 1,907.1 | 3.96× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,695.0 | 9,515.3 | 3.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,546.7 | 894.9 | 3.96× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,148.0 | 12,652.0 | 3.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.6 | 890.6 | 3.96× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 187,411.0 | 47,269.4 | 3.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,942.9 | 2,001.6 | 3.97× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,101.8 | 1,284.8 | 3.97× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,681.7 | 9,486.1 | 3.97× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,007.1 | 1,259.9 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 517,191.3 | 130,120.3 | 3.97× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 187,980.5 | 47,275.7 | 3.98× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,563.5 | 393.0 | 3.98× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,149.3 | 1,042.2 | 3.98× faster |
| Array method: sum | 3 elements | 536.6 | 134.7 | 3.98× faster |
| ptp | 3 elements | 2,295.3 | 576.2 | 3.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.6 | 979.1 | 3.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,614.5 | 2,913.5 | 3.99× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,983.8 | 1,249.7 | 3.99× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,906.4 | 95,465.6 | 3.99× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 520,066.4 | 130,290.7 | 3.99× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,610.1 | 8,162.9 | 3.99× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,038,250.4 | 259,865.6 | 4.00× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,765.3 | 3,945.4 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,873.6 | 969.4 | 4.00× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,953.4 | 1,989.5 | 4.00× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,964.1 | 95,279.1 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,356.7 | 838.9 | 4.00× faster |
| Array method: max | 3 elements | 540.9 | 135.1 | 4.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,371.4 | 841.8 | 4.01× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,337.3 | 1,582.0 | 4.01× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,202.5 | 1,049.0 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,209.7 | 1,548.1 | 4.01× faster |
| in-place bitwise xor | 1,024 elements | 1,194.1 | 297.6 | 4.01× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,016.9 | 1,250.1 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,964.2 | 1,982.5 | 4.02× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 670.2 | 166.4 | 4.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.5 | 1,042.5 | 4.03× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,195.4 | 544.6 | 4.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,616.6 | 1,391.5 | 4.04× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 311,134.0 | 77,077.0 | 4.04× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,690.6 | 666.4 | 4.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,454.0 | 1,845.8 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,641.5 | 1,395.5 | 4.04× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,285,978.0 | 318,046.0 | 4.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,481.2 | 860.8 | 4.04× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,239.6 | 1,542.2 | 4.05× faster |
| Array method: all | 1,024 elements | 1,442.7 | 356.4 | 4.05× faster |
| Arguments: ones dtype | 8 × 3, int64 | 863.1 | 213.1 | 4.05× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,020.2 | 497.4 | 4.06× faster |
| in-place bitwise xor | 3 elements | 910.0 | 224.0 | 4.06× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,762.1 | 1,910.4 | 4.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,127.7 | 523.2 | 4.07× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,761.3 | 1,662.5 | 4.07× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,637.3 | 7,777.4 | 4.07× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,771.5 | 1,908.0 | 4.07× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 39,917.3 | 9,795.7 | 4.07× faster |
| Array method: min | 3 elements | 547.8 | 134.2 | 4.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,600.4 | 22,200.3 | 4.08× faster |
| Output reuse: argmax | 8 × 3, float64 | 864.6 | 211.9 | 4.08× faster |
| Contour: assign row | 40 × 2, float64 | 280.9 | 68.8 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,210.0 | 541.5 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,214.2 | 1,032.4 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,326.0 | 7,670.8 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,261.9 | 7,646.7 | 4.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,625.8 | 3,332.2 | 4.09× faster |
| full like | 3 elements | 923.2 | 225.7 | 4.09× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,253.0 | 8,130.3 | 4.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,202.4 | 7,628.1 | 4.09× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,411.5 | 833.3 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,591.1 | 1,119.9 | 4.10× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,256.6 | 22,012.3 | 4.10× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,829.0 | 75,806.0 | 4.10× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,555.3 | 1,842.2 | 4.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,125.5 | 3,200.0 | 4.10× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 39,852.6 | 9,708.6 | 4.10× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,256.3 | 7,368.9 | 4.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,273.3 | 21,985.3 | 4.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,540.7 | 22,035.9 | 4.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,680.4 | 4,302.3 | 4.11× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,865,154.0 | 1,183,014.6 | 4.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,169.6 | 7,579.1 | 4.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,426.0 | 7,639.1 | 4.11× faster |
| Array protocol: iter | 3 int64 elements | 571.7 | 139.0 | 4.11× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,446.1 | 351.5 | 4.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,328.7 | 4,937.1 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,510.7 | 21,971.7 | 4.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,640.0 | 883.3 | 4.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 863.8 | 209.6 | 4.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,648.6 | 7,675.0 | 4.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,443.7 | 21,929.4 | 4.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,857.7 | 4,814.4 | 4.12× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,360.3 | 7,602.5 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,393.3 | 21,904.0 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,083.3 | 21,814.0 | 4.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,876.9 | 938.5 | 4.13× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,817.9 | 1,891.8 | 4.13× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,371.3 | 4,445.1 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,237.9 | 541.2 | 4.13× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 575,205.4 | 138,985.7 | 4.14× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,734.1 | 6,216.0 | 4.14× faster |
| Output reuse: stack | 512 × 3, float64 | 6,958.1 | 1,678.6 | 4.15× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,987,150.0 | 961,327.0 | 4.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,337,295.8 | 563,379.4 | 4.15× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 609,266.6 | 146,700.0 | 4.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,274.8 | 4,399.8 | 4.15× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,197.8 | 7,751.4 | 4.15× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,853,290.2 | 446,031.6 | 4.16× faster |
| full | 3 elements | 742.6 | 178.7 | 4.16× faster |
| Arguments: index range | 8 × 3, float64 | 2,161.1 | 520.0 | 4.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,168.5 | 6,292.9 | 4.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,830.7 | 1,883.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,664.0 | 640.6 | 4.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,506.6 | 124,918.0 | 4.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,437.7 | 124,851.5 | 4.16× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,342.8 | 7,767.0 | 4.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,567.0 | 124,682.5 | 4.17× faster |
| identity | 32 × 32 | 1,957.7 | 469.2 | 4.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,025.8 | 4,797.8 | 4.17× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,876,421.8 | 449,001.6 | 4.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,074.3 | 4,800.1 | 4.18× faster |
| in-place bitwise and | 3 elements | 916.5 | 219.1 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 18,033.2 | 4,310.4 | 4.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,136.2 | 125,038.2 | 4.18× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,629.9 | 124,628.3 | 4.19× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,375.4 | 567.5 | 4.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,547.5 | 2,280.9 | 4.19× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,355,310.4 | 562,427.4 | 4.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 591.8 | 141.3 | 4.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,531.9 | 6,334.2 | 4.19× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 561,775.4 | 134,048.6 | 4.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,509.6 | 836.8 | 4.19× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,277.5 | 124,220.7 | 4.20× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,998,470.4 | 950,963.4 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,032.5 | 958.4 | 4.21× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,102.0 | 3,113.6 | 4.21× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,368.7 | 562.7 | 4.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,451.7 | 819.3 | 4.21× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,724.2 | 1,831.9 | 4.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,752.9 | 1,834.5 | 4.23× faster |
| logical or | 1,024 elements | 1,609.2 | 380.7 | 4.23× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 554,313.0 | 131,109.0 | 4.23× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,521.7 | 2,015.3 | 4.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,160.6 | 510.0 | 4.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,115.8 | 970.9 | 4.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,452.4 | 11,899.0 | 4.24× faster |
| Output reuse: divide | 8 × 3, float64 | 568.0 | 133.9 | 4.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,607.8 | 849.8 | 4.25× faster |
| 2D vector cross product | pre-existing rows | 455.5 | 107.3 | 4.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,157.6 | 508.0 | 4.25× faster |
| stack | 3 elements | 1,830.7 | 430.8 | 4.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,633.0 | 6,264.5 | 4.25× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,276.4 | 38,634.0 | 4.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,224.7 | 11,782.7 | 4.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,190.6 | 11,768.0 | 4.27× faster |
| hstack | 3 elements | 1,223.3 | 286.3 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,646.5 | 618.9 | 4.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,032,981.4 | 1,176,884.4 | 4.28× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,181.7 | 743.8 | 4.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,635.9 | 1,785.2 | 4.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,845.0 | 1,131.6 | 4.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,076.8 | 484.7 | 4.29× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 64,162.4 | 14,968.0 | 4.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,170.8 | 506.4 | 4.29× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,606.4 | 1,773.9 | 4.29× faster |
| inner | 3 elements | 746.8 | 174.1 | 4.29× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,359.4 | 782.8 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,278.6 | 6,354.9 | 4.29× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,215.1 | 1,680.3 | 4.29× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,046.2 | 3,968.3 | 4.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,420.9 | 795.6 | 4.30× faster |
| unique: return counts | 512 elements | 12,742.6 | 2,963.1 | 4.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,067,723.0 | 1,177,808.4 | 4.30× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,844.6 | 2,055.3 | 4.30× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,416.4 | 561.4 | 4.30× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 560,384.4 | 130,199.4 | 4.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,599.2 | 835.8 | 4.31× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,211.1 | 1,209.6 | 4.31× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,426.6 | 795.0 | 4.31× faster |
| Output reuse: fmax | 8 × 3, float64 | 602.4 | 139.7 | 4.31× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,316.7 | 7,496.2 | 4.31× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,388.7 | 554.0 | 4.31× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,404.4 | 789.5 | 4.31× faster |
| logical and | 1,024 elements | 1,616.0 | 374.7 | 4.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 596.8 | 138.3 | 4.31× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,431.3 | 795.0 | 4.32× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,441.7 | 7,514.0 | 4.32× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 555,980.6 | 128,751.4 | 4.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,029.6 | 1,164.6 | 4.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,176.7 | 1,430.1 | 4.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,413.0 | 1,252.5 | 4.32× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 573,444.3 | 132,624.7 | 4.32× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,095.5 | 484.4 | 4.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,172.6 | 1,425.6 | 4.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,893.2 | 1,129.7 | 4.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 596.2 | 137.6 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,040.4 | 931.3 | 4.34× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 100,957.0 | 23,265.3 | 4.34× faster |
| Output reuse: subtract | 8 × 3, float64 | 589.1 | 135.7 | 4.34× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 100,930.4 | 23,243.6 | 4.34× faster |
| logical xor | 1,024 elements | 1,613.7 | 371.5 | 4.34× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,507.9 | 807.6 | 4.34× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,425.4 | 788.0 | 4.35× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 101,810.7 | 23,420.0 | 4.35× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,092.1 | 1,170.1 | 4.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,124.6 | 5,773.0 | 4.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,301.8 | 1,674.7 | 4.36× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,964.9 | 1,138.3 | 4.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 581.9 | 133.4 | 4.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,271.9 | 1,666.4 | 4.36× faster |
| integer remainder | 1,024 elements, int64 | 8,371.4 | 1,917.1 | 4.37× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 575,293.6 | 131,736.6 | 4.37× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,001.7 | 3,892.3 | 4.37× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,969.0 | 1,592.5 | 4.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,785.4 | 864.8 | 4.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,990.1 | 62,087.6 | 4.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,121.0 | 1,396.9 | 4.38× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,123.4 | 1,396.7 | 4.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,638.5 | 1,970.0 | 4.39× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,053.9 | 62,037.7 | 4.39× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,996.6 | 1,595.5 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,987.9 | 909.3 | 4.39× faster |
| integer mod | 1,024 elements, int64 | 8,384.9 | 1,911.5 | 4.39× faster |
| Output reuse: add | 8 × 3, float64 | 583.6 | 133.0 | 4.39× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,637.3 | 62,154.1 | 4.39× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,947.4 | 61,917.1 | 4.39× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,915.1 | 61,835.0 | 4.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 576.2 | 131.0 | 4.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,360.3 | 1,672.5 | 4.40× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,562.0 | 61,926.8 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,435.9 | 5,322.4 | 4.40× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,620.0 | 23,072.4 | 4.40× faster |
| Output reuse: right shift | 8 × 3, int64 | 666.4 | 151.3 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,098.9 | 1,156.6 | 4.41× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 54,533.7 | 12,365.1 | 4.41× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,629.3 | 23,037.4 | 4.41× faster |
| in-place subtract | 3 elements | 892.0 | 202.1 | 4.41× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,911.7 | 23,310.4 | 4.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,823.9 | 1,997.0 | 4.42× faster |
| argsort | 3 elements, non-monotonic | 1,164.9 | 263.5 | 4.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,410.0 | 4,391.1 | 4.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,954.9 | 1,119.0 | 4.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,369.6 | 986.8 | 4.43× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,347.0 | 529.8 | 4.43× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 348,561.2 | 78,673.7 | 4.43× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,832.3 | 1,542.0 | 4.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,317.0 | 4,584.4 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,654.5 | 1,275.0 | 4.43× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 101,751.3 | 22,890.4 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,994.0 | 1,123.1 | 4.45× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,630.0 | 1,265.4 | 4.45× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 564,187.1 | 126,778.3 | 4.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,996.6 | 448.6 | 4.45× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 565,453.0 | 127,010.4 | 4.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,424.5 | 5,257.5 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 724.0 | 162.4 | 4.46× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,139.3 | 2,046.8 | 4.47× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,660.8 | 71,328.4 | 4.47× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,192.7 | 78,588.7 | 4.47× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,843.4 | 4,438.6 | 4.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,621.1 | 78,191.2 | 4.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,150.4 | 78,038.5 | 4.47× faster |
| Output reuse: any | 512 × 3, float64 | 7,746.1 | 1,729.8 | 4.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.2 | 837.4 | 4.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,078.8 | 4,483.0 | 4.48× faster |
| ones like | 1,024 elements | 1,433.7 | 319.9 | 4.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,332.5 | 16,134.3 | 4.48× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,510,418.0 | 336,785.6 | 4.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,944.9 | 4,445.7 | 4.49× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,300.2 | 2,072.8 | 4.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,075.9 | 1,131.0 | 4.49× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,830.5 | 12,438.4 | 4.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,080.4 | 1,131.7 | 4.49× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,917.0 | 22,921.3 | 4.49× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,476.6 | 2,778.4 | 4.49× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 320,040.6 | 71,258.0 | 4.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,918.4 | 3,764.3 | 4.49× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 726.2 | 161.2 | 4.51× faster |
| in-place add | 3 elements | 890.5 | 197.6 | 4.51× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,679.4 | 1,259.9 | 4.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,218.2 | 2,930.6 | 4.51× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,673.8 | 1,255.6 | 4.52× faster |
| round | 1,024 elements | 1,257.2 | 277.9 | 4.52× faster |
| broadcast shapes | 3 elements | 1,130.4 | 249.7 | 4.53× faster |
| coplanar: integer points | 10,000 elements | 122,876.2 | 27,133.3 | 4.53× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,192.2 | 704.9 | 4.53× faster |
| 2D vector addition | existing row, tuple as left operand | 739.4 | 163.3 | 4.53× faster |
| broadcast shapes | 1,024 elements | 1,132.6 | 250.1 | 4.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,150.4 | 3,785.5 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,938.5 | 5,283.5 | 4.53× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,255.9 | 2,042.8 | 4.53× faster |
| in-place bitwise or | 3 elements | 896.9 | 197.9 | 4.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,831.0 | 1,286.3 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,780.8 | 392.8 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,221.5 | 5,339.6 | 4.54× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,980.0 | 1,317.8 | 4.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,860.4 | 1,291.5 | 4.54× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,631.0 | 6,089.0 | 4.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,520.6 | 1,876.6 | 4.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 73,082.4 | 16,095.6 | 4.54× faster |
| moveaxis | 1 × 3 | 2,106.3 | 463.8 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 754.5 | 165.9 | 4.55× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,446.4 | 755.8 | 4.56× faster |
| moveaxis | 16 × 64 | 2,087.2 | 457.5 | 4.56× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,538,684.7 | 337,106.0 | 4.56× faster |
| searchsorted | 3 elements | 880.6 | 192.8 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 746.1 | 163.3 | 4.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,971.7 | 431.5 | 4.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,758.0 | 384.4 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,973.7 | 1,305.4 | 4.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,689.3 | 806.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,341.0 | 948.0 | 4.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 191,779.8 | 41,875.5 | 4.58× faster |
| 2D vector addition | existing row, tuple as right operand | 735.6 | 160.6 | 4.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,000.1 | 1,309.5 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 741.8 | 161.9 | 4.58× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,107,143.0 | 241,537.7 | 4.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,505.8 | 2,945.5 | 4.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,668.7 | 800.1 | 4.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 738.9 | 161.1 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 755.4 | 164.5 | 4.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 739.2 | 160.8 | 4.60× faster |
| array | 1,024 elements | 30,180.1 | 6,564.8 | 4.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,574.0 | 2,951.3 | 4.60× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,143.3 | 1,770.0 | 4.60× faster |
| unravel index | 1,024 elements | 15,456.3 | 3,356.5 | 4.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,666.9 | 2,532.5 | 4.61× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,964.6 | 2,810.3 | 4.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,594.8 | 2,512.4 | 4.61× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,615.6 | 783.3 | 4.62× faster |
| 3D vector addition | existing row, tuple as left operand | 770.5 | 166.9 | 4.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 193,477.8 | 41,890.6 | 4.62× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,925.9 | 1,282.9 | 4.62× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 14,185.0 | 3,070.6 | 4.62× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,162.1 | 1,765.7 | 4.62× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,077.2 | 449.3 | 4.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,952.1 | 854.8 | 4.62× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 667.1 | 144.3 | 4.62× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,383.6 | 731.6 | 4.62× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,890.9 | 841.3 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,305.5 | 4,821.0 | 4.63× faster |
| meshgrid | two 32-element vectors | 11,680.2 | 2,523.7 | 4.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,613.0 | 2,508.9 | 4.63× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,526.0 | 760.0 | 4.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.4 | 976.8 | 4.64× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 727,171.2 | 156,615.6 | 4.64× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 669.5 | 144.0 | 4.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,671.7 | 2,510.0 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,633.9 | 2,285.6 | 4.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,828.8 | 822.6 | 4.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 643,607.4 | 138,238.0 | 4.66× faster |
| 3D vector subtraction | existing row, tuple as right operand | 775.2 | 166.4 | 4.66× faster |
| Output reuse: left shift | 8 × 3, int64 | 669.5 | 143.7 | 4.66× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,281.7 | 3,922.9 | 4.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,749.8 | 1,233.8 | 4.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,964.8 | 3,208.6 | 4.66× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 673.2 | 144.3 | 4.66× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,760.6 | 1,234.6 | 4.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,123.6 | 1,311.9 | 4.67× faster |
| Output reuse: stack | 8 × 3, float64 | 2,101.8 | 450.2 | 4.67× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,930.9 | 1,269.6 | 4.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 581,250.0 | 124,411.6 | 4.67× faster |
| tile | 1,024 elements | 2,762.4 | 591.1 | 4.67× faster |
| unique: return index | 8 elements | 4,860.7 | 1,039.7 | 4.68× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 166,928.5 | 35,690.2 | 4.68× faster |
| linalg.norm | 1,024 elements | 1,131.7 | 241.9 | 4.68× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,052.4 | 38,911.9 | 4.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,711.4 | 2,926.8 | 4.68× faster |
| 3D vector subtraction | existing row, tuple as left operand | 780.2 | 166.5 | 4.69× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 193,212.7 | 41,207.3 | 4.69× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 772.6 | 164.7 | 4.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,069.8 | 3,213.5 | 4.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,652.3 | 2,904.9 | 4.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 194,496.4 | 41,373.0 | 4.70× faster |
| dot | 3 elements | 536.1 | 114.0 | 4.70× faster |
| 3D vector addition | existing row, tuple as right operand | 771.6 | 164.0 | 4.70× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,380.3 | 9,857.0 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 539.1 | 114.6 | 4.71× faster |
| integer floor divide | 1,024 elements, int64 | 8,319.6 | 1,767.7 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 778.0 | 165.2 | 4.71× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,322.1 | 704.9 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,940.9 | 1,684.1 | 4.72× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 166,633.3 | 35,286.6 | 4.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,691.8 | 780.2 | 4.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,513.9 | 2,010.5 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 537.6 | 113.6 | 4.73× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,210.7 | 6,370.5 | 4.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,094.1 | 1,706.4 | 4.74× faster |
| distance | 1,024 elements | 2,361.9 | 497.4 | 4.75× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,422.6 | 9,775.0 | 4.75× faster |
| in-place right shift | 3 elements | 891.5 | 187.5 | 4.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,817.3 | 1,013.0 | 4.76× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,558,140.6 | 958,488.0 | 4.76× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,926.4 | 1,245.0 | 4.76× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 30,343.9 | 6,373.3 | 4.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,551.5 | 955.5 | 4.76× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 21,400.4 | 4,483.5 | 4.77× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,693.6 | 1,192.6 | 4.77× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,963.1 | 830.1 | 4.77× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,205.3 | 880.3 | 4.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,884.3 | 1,022.3 | 4.78× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 21,399.7 | 4,478.8 | 4.78× faster |
| Arguments: fromiter count | 512 Python integers | 10,257.6 | 2,146.1 | 4.78× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,077.9 | 1,271.2 | 4.78× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,884.8 | 1,647.9 | 4.78× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,876.3 | 1,645.8 | 4.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,941.7 | 8,136.2 | 4.79× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,932.9 | 5,207.0 | 4.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,647.4 | 970.6 | 4.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,034.0 | 8,145.9 | 4.79× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,486,550.2 | 518,704.4 | 4.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,601,816.8 | 959,895.4 | 4.79× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 186,187.1 | 38,833.7 | 4.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,056.0 | 1,679.6 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,896.3 | 812.3 | 4.80× faster |
| operator.floordiv | 1,024 elements | 8,343.3 | 1,739.3 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,071.0 | 1,682.0 | 4.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,757.0 | 991.0 | 4.80× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,384.6 | 7,371.6 | 4.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,618.0 | 960.9 | 4.81× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 21,249.3 | 4,421.3 | 4.81× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,986.0 | 9,979.0 | 4.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,050.1 | 4,790.0 | 4.81× faster |
| argmin | 1,024 elements | 1,184.7 | 246.2 | 4.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,737.1 | 1,814.6 | 4.81× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,419.7 | 1,748.2 | 4.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,392.0 | 4,856.5 | 4.82× faster |
| in-place multiply | 3 elements | 896.0 | 186.0 | 4.82× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,097.9 | 1,680.9 | 4.82× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 21,480.0 | 4,458.4 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,462.9 | 718.3 | 4.82× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 21,534.0 | 4,466.4 | 4.82× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 460,443.2 | 95,409.1 | 4.83× faster |
| Arguments: index range | 512 × 3, float64 | 27,169.9 | 5,628.6 | 4.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,888.0 | 1,219.3 | 4.83× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 21,276.8 | 4,405.3 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,410.5 | 912.0 | 4.84× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,402.5 | 290.0 | 4.84× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,073.9 | 2,907.6 | 4.84× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,046.8 | 1,248.7 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,922.9 | 1,429.6 | 4.84× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,646.2 | 6,533.0 | 4.84× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 48,032.0 | 9,910.4 | 4.85× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,220.6 | 8,916.9 | 4.85× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,960.0 | 1,641.8 | 4.85× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 7,971.3 | 1,639.7 | 4.86× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,091.7 | 1,663.3 | 4.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,973.1 | 1,022.0 | 4.87× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,923.0 | 805.8 | 4.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,816.5 | 2,015.0 | 4.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,128.1 | 847.0 | 4.87× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,923.2 | 96,407.9 | 4.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.9 | 645.4 | 4.88× faster |
| round | 3 elements | 875.6 | 179.4 | 4.88× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,327.4 | 8,876.9 | 4.88× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 470,382.7 | 96,362.7 | 4.88× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,362.9 | 688.6 | 4.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,015.2 | 1,640.9 | 4.88× faster |
| in-place left shift | 3 elements | 914.0 | 187.0 | 4.89× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,341.0 | 8,456.3 | 4.89× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,099.4 | 632.9 | 4.90× faster |
| Array method: any | 3 elements | 1,111.5 | 226.8 | 4.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,779.1 | 973.1 | 4.91× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,174.3 | 8,783.2 | 4.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,593.0 | 4,797.0 | 4.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,210.0 | 8,776.8 | 4.92× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,067.7 | 1,638.7 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,061.5 | 1,231.0 | 4.92× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,115,636.2 | 429,602.4 | 4.92× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,416.5 | 287.5 | 4.93× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,276.9 | 2,896.2 | 4.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,933.6 | 1,203.6 | 4.93× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,405.0 | 284.6 | 4.94× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,927.8 | 795.3 | 4.94× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,675.8 | 1,149.1 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,416.6 | 142,874.2 | 4.94× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,778.7 | 1,168.6 | 4.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,870.0 | 1,791.5 | 4.95× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 478,858.9 | 96,410.2 | 4.97× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,113.1 | 825.7 | 4.98× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,357.8 | 1,676.6 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,360.3 | 673.9 | 4.99× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 19,335.4 | 3,877.2 | 4.99× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,937.2 | 1,190.0 | 4.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,431.0 | 686.3 | 5.00× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,348.6 | 469.7 | 5.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,410.0 | 281.5 | 5.01× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,159.8 | 3,023.1 | 5.01× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,724.1 | 1,540.1 | 5.02× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,308.6 | 9,228.3 | 5.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,493.6 | 2,688.7 | 5.02× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 21,802.7 | 4,344.2 | 5.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,111.7 | 3,009.4 | 5.02× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,446.6 | 287.5 | 5.03× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,404.1 | 676.5 | 5.03× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 46,345.6 | 9,208.7 | 5.03× faster |
| broadcast to | 1,024 elements | 2,081.1 | 413.5 | 5.03× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,843.4 | 36,079.5 | 5.04× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,656.6 | 36,022.8 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,320.1 | 856.0 | 5.05× faster |
| indices | 32 × 32 | 3,245.8 | 642.5 | 5.05× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,362.9 | 1,259.2 | 5.05× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,674.8 | 1,122.9 | 5.05× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 21,959.5 | 4,344.7 | 5.05× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 404,535.7 | 80,030.7 | 5.05× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,064.7 | 1,199.3 | 5.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 42,980.2 | 8,491.5 | 5.06× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,754.9 | 1,334.3 | 5.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,885.2 | 964.0 | 5.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,350.1 | 661.0 | 5.07× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,432.5 | 1,268.7 | 5.07× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,207.0 | 8,506.2 | 5.08× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,838.9 | 1,541.9 | 5.08× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,680.2 | 1,117.2 | 5.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,583.5 | 94,286.5 | 5.09× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,307.6 | 4,765.5 | 5.10× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,429.6 | 280.1 | 5.10× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,942.8 | 2,339.7 | 5.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,853.5 | 2,513.1 | 5.11× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,561.8 | 2,650.5 | 5.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,526.0 | 688.0 | 5.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 481,498.4 | 93,868.0 | 5.13× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,126.9 | 5,676.3 | 5.13× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,759.5 | 1,121.7 | 5.13× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,494.4 | 8,855.6 | 5.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,549.3 | 2,442.2 | 5.14× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,562.8 | 3,028.6 | 5.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,156.7 | 5,669.4 | 5.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 890.2 | 173.0 | 5.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 897,655.4 | 174,378.6 | 5.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,435.3 | 2,412.5 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,316.6 | 5,298.1 | 5.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,611.8 | 2,445.8 | 5.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,352.3 | 5,683.3 | 5.16× faster |
| zeros like: dtype=bool | 8 elements | 1,032.0 | 199.5 | 5.17× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,305.5 | 8,743.0 | 5.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,241.0 | 5,642.3 | 5.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,552.1 | 94,595.0 | 5.19× faster |
| fromiter | 1,024 elements | 20,077.9 | 3,870.7 | 5.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,832.4 | 2,473.9 | 5.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,770.0 | 1,111.0 | 5.19× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 371,345.6 | 71,495.4 | 5.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 74,986.5 | 14,432.8 | 5.20× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,410.7 | 6,620.9 | 5.20× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,679.4 | 322.9 | 5.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,918.6 | 94,310.5 | 5.21× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,611.0 | 71,345.4 | 5.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 75,170.0 | 14,414.4 | 5.21× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,499.4 | 2,393.8 | 5.22× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 62,941.6 | 12,050.4 | 5.22× faster |
| clip | 3 elements | 1,737.5 | 332.5 | 5.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,790.2 | 1,107.8 | 5.23× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,999.0 | 2,677.3 | 5.23× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,425.6 | 71,375.4 | 5.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 907,207.0 | 173,315.8 | 5.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,450.1 | 2,375.1 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,299.0 | 1,200.9 | 5.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,030.0 | 387.0 | 5.25× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 374,297.8 | 71,293.4 | 5.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 83,902.0 | 15,975.0 | 5.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,710.9 | 516.1 | 5.25× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,263.8 | 621.4 | 5.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 922,845.0 | 175,605.8 | 5.26× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,947.3 | 1,321.5 | 5.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,172.9 | 793.0 | 5.26× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,896,982.4 | 740,455.6 | 5.26× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,082.0 | 205.4 | 5.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,581.4 | 2,385.5 | 5.27× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,666.9 | 1,074.4 | 5.27× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 978,339.4 | 185,339.5 | 5.28× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,661.5 | 1,072.2 | 5.28× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,363,966.6 | 447,647.4 | 5.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,928.6 | 743.9 | 5.28× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,366,546.2 | 448,068.6 | 5.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 83,685.7 | 15,844.3 | 5.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,586.9 | 489.7 | 5.28× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,972.0 | 751.8 | 5.28× faster |
| broadcast to | 3 elements | 2,168.8 | 409.0 | 5.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 916,175.4 | 172,598.6 | 5.31× faster |
| Array protocol: repr | 1,024 int64 elements | 30,498.4 | 5,731.9 | 5.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,819.9 | 1,093.3 | 5.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,349.0 | 816.4 | 5.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,654.5 | 686.0 | 5.33× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,686.2 | 1,252.5 | 5.34× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,505.5 | 281.5 | 5.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,452.5 | 65,690.0 | 5.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,364.8 | 65,452.9 | 5.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,527.0 | 283.6 | 5.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,790.5 | 1,816.3 | 5.39× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,689.2 | 1,237.3 | 5.41× faster |
| Output reuse: clip | 8 × 3, float64 | 1,793.9 | 331.4 | 5.41× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,261.8 | 416.8 | 5.43× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,170.3 | 21,919.0 | 5.44× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,605.3 | 21,956.0 | 5.45× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,282.6 | 65,345.4 | 5.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,574.9 | 65,374.5 | 5.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,421.5 | 810.5 | 5.46× faster |
| Output reuse: std | 512 × 3, float64 | 29,900.5 | 5,477.4 | 5.46× faster |
| Output reuse: sum | 512 × 3, float64 | 8,953.4 | 1,639.5 | 5.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,857.6 | 340.0 | 5.46× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,108.8 | 7,335.1 | 5.47× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,143.1 | 1,123.1 | 5.47× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,923.2 | 2,544.3 | 5.47× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,860.0 | 30,484.8 | 5.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,201.9 | 7,331.1 | 5.48× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,567.8 | 1,012.6 | 5.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,853.6 | 1,242.9 | 5.51× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,298.7 | 4,754.2 | 5.53× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,597.2 | 2,819.2 | 5.53× faster |
| zeros like: dtype=float | 8 elements | 1,035.5 | 187.1 | 5.53× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,906,598.0 | 344,481.0 | 5.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,379.0 | 790.5 | 5.54× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 549,227.0 | 99,041.0 | 5.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,545.6 | 819.1 | 5.55× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,418.7 | 15,918.0 | 5.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,771.6 | 1,754.0 | 5.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,502.0 | 807.6 | 5.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,254.5 | 3,631.0 | 5.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,054.0 | 1,084.6 | 5.58× faster |
| zeros like: dtype=bool | 512 elements | 1,130.7 | 202.4 | 5.59× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,006.5 | 2,328.5 | 5.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,406.0 | 4,362.5 | 5.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,056,602.0 | 903,713.8 | 5.60× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,047,541.4 | 901,670.6 | 5.60× faster |
| expand dims | 1,024 elements | 1,303.6 | 232.8 | 5.60× faster |
| expand dims | 3 elements | 1,305.7 | 232.7 | 5.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 88,908.9 | 15,836.1 | 5.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,215.8 | 572.3 | 5.62× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 329,797.2 | 58,675.4 | 5.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,336.2 | 415.6 | 5.62× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,255.0 | 223.1 | 5.62× faster |
| integer divide | 3 elements, int64 | 840.5 | 149.4 | 5.63× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,089.4 | 58,508.2 | 5.64× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 171,449.5 | 30,371.2 | 5.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,105.1 | 1,258.1 | 5.65× faster |
| Output reuse: var | 512 × 3, float64 | 28,985.7 | 5,131.6 | 5.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,373.1 | 2,540.6 | 5.66× faster |
| zeros like: dtype=int | 8 elements | 1,072.4 | 189.6 | 5.66× faster |
| integer true divide | 3 elements, int64 | 845.7 | 149.4 | 5.66× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,636.4 | 995.5 | 5.66× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,939.5 | 58,373.8 | 5.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,027.0 | 1,062.8 | 5.67× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,853.2 | 58,324.8 | 5.67× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,062.5 | 538.6 | 5.69× faster |
| linspace: dtype=int64 | 512 samples | 7,313.7 | 1,286.1 | 5.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,258.9 | 572.5 | 5.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,380.9 | 3,579.0 | 5.69× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,499.4 | 965.2 | 5.70× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,063.2 | 1,064.0 | 5.70× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 199,292.6 | 34,919.7 | 5.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,105.9 | 5,273.4 | 5.71× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,159.1 | 1,078.7 | 5.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,499.4 | 1,136.2 | 5.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,102.3 | 1,066.0 | 5.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,886.5 | 4,344.5 | 5.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,699.6 | 3,608.1 | 5.74× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,499.7 | 609.6 | 5.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,511.1 | 1,133.3 | 5.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,817.9 | 664.3 | 5.75× faster |
| rad2deg | 1,024 elements | 1,760.1 | 306.1 | 5.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,115.5 | 3,672.1 | 5.75× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,527.5 | 613.3 | 5.75× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 124,963.0 | 21,719.0 | 5.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,869.9 | 4,311.4 | 5.77× faster |
| degrees | 1,024 elements | 1,761.3 | 305.1 | 5.77× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,039.1 | 526.2 | 5.78× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,497.5 | 950.5 | 5.78× faster |
| operator.matmul | 3 elements | 785.9 | 135.9 | 5.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,122.3 | 539.5 | 5.79× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,567.8 | 616.3 | 5.79× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 125,576.4 | 21,692.0 | 5.79× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,269.9 | 392.0 | 5.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,398.0 | 4,380.9 | 5.80× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 197,861.7 | 34,117.9 | 5.80× faster |
| deg2rad | 1,024 elements | 1,767.1 | 304.4 | 5.80× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,229.8 | 211.8 | 5.81× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,526.4 | 607.0 | 5.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,258.4 | 1,076.4 | 5.81× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,927.5 | 5,316.4 | 5.82× faster |
| Arguments: std correction | 512 × 3, float64 | 30,918.9 | 5,309.0 | 5.82× faster |
| radians | 1,024 elements | 1,761.9 | 302.1 | 5.83× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,192.9 | 5,342.1 | 5.84× faster |
| Output reuse: prod | 512 × 3, float64 | 8,525.6 | 1,458.0 | 5.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,734.6 | 980.3 | 5.85× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 121,135.7 | 20,660.0 | 5.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,857,458.2 | 486,833.8 | 5.87× faster |
| random.randint | 1,024 elements | 11,628.3 | 1,980.7 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,260.5 | 1,236.6 | 5.87× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 551,845.0 | 93,971.7 | 5.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,620.0 | 55,817.6 | 5.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,082.4 | 55,591.5 | 5.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,552.0 | 1,109.5 | 5.91× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,162.3 | 1,040.6 | 5.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,167.2 | 534.4 | 5.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,768.4 | 972.7 | 5.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,594.0 | 1,111.3 | 5.93× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 328,461.7 | 55,354.9 | 5.93× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 120,851.0 | 20,314.0 | 5.95× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,550.8 | 56,367.2 | 5.95× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 199,377.7 | 33,474.4 | 5.96× faster |
| meshgrid | two 3-element vectors | 10,249.7 | 1,720.6 | 5.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,582.2 | 1,104.5 | 5.96× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 904,663.6 | 151,703.4 | 5.96× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 332,102.2 | 55,686.7 | 5.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,724,359.8 | 958,616.2 | 5.97× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 331,210.1 | 55,463.1 | 5.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 332,973.1 | 55,737.4 | 5.97× faster |
| split | 1,024 elements | 6,220.7 | 1,040.6 | 5.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,186.6 | 56,370.2 | 5.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,634.9 | 1,109.0 | 5.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,831.9 | 4,981.0 | 5.99× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,657.5 | 1,111.6 | 5.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,077.5 | 5,019.6 | 5.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,928.1 | 654.7 | 6.00× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,710,055.4 | 950,701.2 | 6.01× faster |
| 3D vector squared length | pre-existing rows | 583.5 | 97.1 | 6.01× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,761.6 | 958.7 | 6.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,566.6 | 758.7 | 6.02× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,136.8 | 32,711.5 | 6.03× faster |
| squared length | 3 elements | 584.1 | 96.8 | 6.04× faster |
| integer operator.matmul | 3 elements, int64 | 815.3 | 135.0 | 6.04× faster |
| zeros like: dtype=int | 512 elements | 1,335.1 | 220.9 | 6.04× faster |
| Arguments: split axis | 512 × 3, float64 | 5,864.9 | 969.3 | 6.05× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 198,241.9 | 32,758.1 | 6.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,176.7 | 52,234.3 | 6.05× faster |
| 2D vector squared length | pre-existing rows | 585.3 | 96.7 | 6.05× faster |
| array split | 1,024 elements | 5,742.4 | 947.2 | 6.06× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,628.0 | 14,948.0 | 6.06× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,519.8 | 744.9 | 6.07× faster |
| Arguments: var correction | 512 × 3, float64 | 30,352.8 | 4,995.3 | 6.08× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,906.8 | 51,935.7 | 6.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,238.6 | 14,830.0 | 6.08× faster |
| zeros like: dtype=float | 512 elements | 1,343.0 | 220.4 | 6.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,580.4 | 1,079.6 | 6.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,506.7 | 14,842.3 | 6.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,282.0 | 4,307.5 | 6.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,559.0 | 1,074.1 | 6.11× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,540.0 | 1,070.9 | 6.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,791.1 | 947.9 | 6.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,100.0 | 14,746.3 | 6.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,754.8 | 941.2 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,537.3 | 414.8 | 6.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,647.7 | 757.9 | 6.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,392.6 | 390.2 | 6.13× faster |
| Arguments: split axis | 8 × 3, float64 | 5,883.7 | 959.0 | 6.14× faster |
| ones like | 3 elements | 1,113.5 | 181.5 | 6.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,561.3 | 1,068.9 | 6.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,629.8 | 5,142.6 | 6.15× faster |
| Output reuse: mean | 512 × 3, float64 | 11,618.0 | 1,887.6 | 6.15× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,185.6 | 5,060.3 | 6.16× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,253.9 | 5,060.3 | 6.18× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,415.1 | 5,080.9 | 6.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,413.9 | 551.0 | 6.20× faster |
| outer | 3 elements | 1,737.5 | 280.4 | 6.20× faster |
| ones | 3 elements | 781.0 | 125.9 | 6.21× faster |
| cross | 1,024 × 3 | 23,047.7 | 3,708.3 | 6.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,664.8 | 589.6 | 6.22× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,599.2 | 3,956.2 | 6.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,827.5 | 453.4 | 6.24× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,383.1 | 50,249.8 | 6.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,771.5 | 443.0 | 6.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,283.4 | 1,963.0 | 6.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,807.1 | 927.9 | 6.26× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,870.5 | 934.9 | 6.28× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,323.3 | 50,059.2 | 6.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,845.4 | 5,851.3 | 6.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,830,421.6 | 448,137.6 | 6.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,302.0 | 681.0 | 6.32× faster |
| fabs | 1,024 elements | 1,834.1 | 290.3 | 6.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,899.7 | 9,635.3 | 6.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,273.0 | 4,312.0 | 6.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,623.1 | 9,568.4 | 6.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,199.0 | 4,290.0 | 6.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,961.7 | 308.8 | 6.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,329.4 | 681.5 | 6.35× faster |
| Output reuse: radians | 512 × 3, float64 | 2,400.6 | 377.8 | 6.35× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,941.8 | 2,193.7 | 6.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,308.5 | 835.1 | 6.36× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,771.7 | 2,164.9 | 6.36× faster |
| isneginf | 1,024 elements | 1,844.0 | 289.9 | 6.36× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,915.2 | 2,186.4 | 6.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,978.6 | 310.9 | 6.36× faster |
| integer operator.true divide | 3 elements, int64 | 885.9 | 139.1 | 6.37× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,849.2 | 2,171.6 | 6.38× faster |
| split | 3 elements | 5,609.0 | 879.4 | 6.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,579.9 | 1,970.1 | 6.39× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,240.4 | 1,133.1 | 6.39× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 360,746.0 | 56,363.2 | 6.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,016.1 | 3,122.0 | 6.41× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,909.3 | 2,169.5 | 6.41× faster |
| Arguments: unique options | 512 elements | 32,136.1 | 5,006.7 | 6.42× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,960.2 | 2,173.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,343.5 | 675.4 | 6.43× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,709.2 | 5,081.6 | 6.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,864.5 | 4,328.1 | 6.44× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,932.3 | 2,162.8 | 6.44× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 13,932.9 | 2,162.4 | 6.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,046.3 | 3,110.6 | 6.44× faster |
| argmax | 3 elements | 921.2 | 142.8 | 6.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,213.5 | 3,904.0 | 6.46× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,749.5 | 1,044.9 | 6.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,365.5 | 3,926.5 | 6.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,194.2 | 1,113.2 | 6.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,196.3 | 1,112.5 | 6.47× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,166.5 | 9,610.7 | 6.47× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,730.0 | 5,813.5 | 6.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,214.5 | 1,111.5 | 6.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,193.3 | 9,572.0 | 6.50× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,500.3 | 690.0 | 6.52× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,939.9 | 910.6 | 6.52× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,882.4 | 441.0 | 6.54× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 120,720.0 | 18,458.3 | 6.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,841.0 | 1,961.3 | 6.55× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,920.1 | 445.5 | 6.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,923.9 | 293.3 | 6.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,951.6 | 449.9 | 6.56× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 120,875.3 | 18,424.4 | 6.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,920.5 | 3,949.5 | 6.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,960.0 | 451.0 | 6.56× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,561.7 | 390.2 | 6.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,619.1 | 398.9 | 6.57× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,142.7 | 1,390.8 | 6.57× faster |
| Array method: any | 1,024 elements | 1,492.3 | 227.0 | 6.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,893.1 | 3,936.5 | 6.58× faster |
| array split | 3 elements | 5,111.2 | 776.2 | 6.59× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,743.8 | 567.7 | 6.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,109.1 | 622.9 | 6.60× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,236.5 | 490.6 | 6.60× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,089.5 | 468.2 | 6.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,394.0 | 816.5 | 6.61× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,939.3 | 1,953.9 | 6.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,760.4 | 416.5 | 6.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,838.0 | 428.1 | 6.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,517.7 | 9,569.9 | 6.64× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,191.9 | 1,083.6 | 6.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,918.6 | 9,626.6 | 6.64× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,822.6 | 2,968.0 | 6.68× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,932.2 | 2,982.3 | 6.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,465.6 | 668.0 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,646.9 | 395.9 | 6.69× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,164.4 | 1,069.9 | 6.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,167.3 | 9,581.1 | 6.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,571.3 | 9,640.4 | 6.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,636.9 | 1,139.9 | 6.70× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,773.5 | 413.4 | 6.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,375.9 | 652.0 | 6.71× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,206.6 | 1,072.7 | 6.72× faster |
| zeros like | 1,024 elements | 1,210.2 | 179.5 | 6.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,860.1 | 424.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,763.5 | 409.0 | 6.76× faster |
| isneginf | 3 elements | 1,242.4 | 183.7 | 6.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,379.5 | 499.5 | 6.77× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,874.1 | 424.0 | 6.78× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,758.2 | 1,143.5 | 6.78× faster |
| matmul | 3 elements | 799.2 | 117.7 | 6.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,341.6 | 492.0 | 6.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,712.2 | 399.1 | 6.80× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,732.4 | 3,047.3 | 6.80× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,817.8 | 3,349.5 | 6.81× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,157.3 | 24,668.8 | 6.82× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,426.8 | 209.3 | 6.82× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 341,531.4 | 50,094.4 | 6.82× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,634.7 | 1,116.9 | 6.84× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 345,959.7 | 50,432.7 | 6.86× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,737.7 | 51,444.8 | 6.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 343,921.4 | 50,004.9 | 6.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,524.0 | 13,149.0 | 6.88× faster |
| argmin | 3 elements | 952.6 | 138.2 | 6.89× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,213.0 | 51,380.1 | 6.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,378.2 | 344.9 | 6.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,923.3 | 51,105.1 | 6.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,195.4 | 51,128.6 | 6.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,286.1 | 475.4 | 6.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,617.8 | 4,573.6 | 6.91× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,291.4 | 1,199.3 | 6.91× faster |
| mean: empty rows | 576 elements | 7,189.9 | 1,039.6 | 6.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,031.0 | 13,014.6 | 6.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,906.0 | 419.9 | 6.92× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,373.2 | 1,354.1 | 6.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,227.6 | 12,988.3 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,873.1 | 413.5 | 6.95× faster |
| amin | 1,024 elements | 1,609.7 | 231.6 | 6.95× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,981.7 | 3,015.8 | 6.96× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,216.6 | 1,037.2 | 6.96× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,191.9 | 4,478.5 | 6.96× faster |
| linspace: dtype=bool | 512 samples | 6,539.4 | 938.7 | 6.97× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,421.6 | 12,962.4 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,846.6 | 408.0 | 6.98× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 342,232.1 | 49,041.1 | 6.98× faster |
| amax | 1,024 elements | 1,616.5 | 231.4 | 6.98× faster |
| cumsum | 3 elements | 1,286.3 | 184.1 | 6.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,283.7 | 4,474.4 | 6.99× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,287.3 | 9,037.4 | 7.00× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,557.6 | 24,067.5 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,879.0 | 410.9 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,926.0 | 417.5 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,936.9 | 419.0 | 7.01× faster |
| indices | 2 × 2 | 2,229.3 | 317.6 | 7.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,108.3 | 442.6 | 7.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,759.4 | 392.6 | 7.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,377.2 | 4,458.0 | 7.04× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,775.6 | 392.6 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,837.5 | 400.9 | 7.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,653.6 | 373.9 | 7.10× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,704.6 | 17,008.4 | 7.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,815.5 | 396.5 | 7.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,781.0 | 391.2 | 7.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,539.6 | 357.0 | 7.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,917.0 | 410.0 | 7.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,764.0 | 388.5 | 7.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,189.1 | 167.1 | 7.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,707.5 | 380.1 | 7.12× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,129.9 | 298.8 | 7.13× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,806.9 | 393.5 | 7.13× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 22,313.8 | 3,126.7 | 7.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,944.7 | 1,113.1 | 7.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,875.0 | 402.4 | 7.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,035.1 | 704.1 | 7.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,826.0 | 395.1 | 7.15× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,158.3 | 6,033.6 | 7.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,861.6 | 400.0 | 7.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,719.0 | 380.0 | 7.16× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,229.7 | 4,921.9 | 7.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,765.9 | 385.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,852.1 | 397.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,946.5 | 410.0 | 7.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 34,167.3 | 4,753.9 | 7.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,741.5 | 381.1 | 7.19× faster |
| Arguments: allclose atol | 512 × 3, float64 | 22,477.4 | 3,124.8 | 7.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,845.5 | 395.6 | 7.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,003.0 | 1,111.8 | 7.20× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 25,197.9 | 3,498.7 | 7.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,789.1 | 387.0 | 7.21× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,678.4 | 36,021.5 | 7.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,784.1 | 386.0 | 7.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,752.1 | 381.5 | 7.21× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,345.1 | 602.2 | 7.22× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,036.9 | 1,113.2 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 5,931.4 | 821.1 | 7.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,716.0 | 375.9 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,719.5 | 376.0 | 7.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,859.4 | 395.3 | 7.23× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,236.1 | 447.1 | 7.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,801.9 | 386.6 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,857.5 | 394.1 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,891.5 | 398.5 | 7.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,765.6 | 380.9 | 7.26× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,064.6 | 5,103.7 | 7.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,971.0 | 409.0 | 7.26× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 17,526.7 | 2,409.6 | 7.27× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,933.9 | 403.1 | 7.28× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,207.4 | 36,292.3 | 7.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,576.5 | 2,688.5 | 7.28× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 90,932.7 | 12,487.4 | 7.28× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,952.7 | 1,091.6 | 7.29× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 263,742.0 | 36,172.7 | 7.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,923.1 | 400.5 | 7.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,697.5 | 506.5 | 7.30× faster |
| logical and: int64 / float scalar | 576 elements | 1,820.2 | 249.3 | 7.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,711.0 | 371.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,118.1 | 563.5 | 7.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,909.9 | 398.0 | 7.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,986.5 | 408.5 | 7.31× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,238.1 | 12,468.7 | 7.32× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,701.5 | 232.5 | 7.32× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,971.4 | 1,088.6 | 7.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,424.9 | 330.9 | 7.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,408.1 | 328.5 | 7.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,889.0 | 394.1 | 7.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,084.9 | 9,423.4 | 7.33× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,003.6 | 1,091.5 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,936.6 | 400.5 | 7.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,780.1 | 379.0 | 7.33× faster |
| Output reuse: amax | 512 × 3, float64 | 18,891.2 | 2,574.5 | 7.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,686.5 | 366.0 | 7.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,936.6 | 400.0 | 7.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,154.6 | 429.5 | 7.35× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,598.7 | 35,690.4 | 7.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,940.1 | 399.5 | 7.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,731.9 | 371.1 | 7.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,630.9 | 46,673.0 | 7.36× faster |
| Array method: mean | 1,024 elements | 2,475.2 | 336.1 | 7.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,754.1 | 2,681.5 | 7.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,557.1 | 347.0 | 7.37× faster |
| Output reuse: amin | 512 × 3, float64 | 18,917.4 | 2,566.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,812.9 | 381.5 | 7.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,863.4 | 46,620.3 | 7.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,738.0 | 371.1 | 7.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,582.6 | 350.1 | 7.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,490.7 | 46,693.7 | 7.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,552.6 | 43,176.5 | 7.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,797.2 | 43,196.9 | 7.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 264,484.0 | 35,827.7 | 7.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,782.9 | 241.4 | 7.39× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,741.0 | 46,660.0 | 7.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,116.5 | 1,232.6 | 7.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,072.7 | 5,008.0 | 7.40× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,106.3 | 35,633.6 | 7.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 342,766.8 | 46,242.4 | 7.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,925.6 | 664.5 | 7.41× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,732.5 | 368.6 | 7.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,543.0 | 343.0 | 7.41× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 263,928.0 | 35,577.3 | 7.42× faster |
| isposinf | 3 elements | 1,667.6 | 224.7 | 7.42× faster |
| all | 1,024 elements | 2,514.1 | 338.5 | 7.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,782.0 | 374.4 | 7.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 320,455.7 | 43,125.2 | 7.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,912.0 | 391.6 | 7.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,894.1 | 523.5 | 7.44× faster |
| logical and: int64 / int scalar first | 576 elements | 1,922.1 | 258.4 | 7.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,360.6 | 317.1 | 7.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 47,163.9 | 6,335.2 | 7.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,442.9 | 9,460.8 | 7.45× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,743.8 | 368.5 | 7.45× faster |
| logical and: int64 / float scalar first | 576 elements | 1,852.8 | 248.8 | 7.45× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 320,341.9 | 43,009.5 | 7.45× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,624.3 | 754.9 | 7.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,582.1 | 346.6 | 7.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,802.5 | 376.0 | 7.45× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 346,036.0 | 46,356.2 | 7.46× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,204.4 | 1,232.5 | 7.47× faster |
| linalg.det | 3 × 3 | 2,587.1 | 346.2 | 7.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,662.4 | 356.0 | 7.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,663.5 | 356.0 | 7.48× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,999.9 | 400.9 | 7.48× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,848.5 | 380.4 | 7.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,389.6 | 2,717.9 | 7.50× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 340,216.8 | 45,340.2 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,795.4 | 372.5 | 7.50× faster |
| logical and: int64 / int scalar | 576 elements | 1,940.2 | 258.4 | 7.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,914.1 | 388.0 | 7.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,311.6 | 2,702.6 | 7.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,910.5 | 387.0 | 7.52× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,907.5 | 386.5 | 7.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,709.0 | 360.0 | 7.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,370.4 | 1,244.5 | 7.53× faster |
| determinant | 3 × 3 | 2,610.1 | 346.6 | 7.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,599.9 | 345.1 | 7.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,737.5 | 363.0 | 7.54× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,478.9 | 45,381.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,774.5 | 367.5 | 7.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,791.4 | 369.5 | 7.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,869.1 | 379.4 | 7.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,682.9 | 354.5 | 7.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,785.5 | 368.0 | 7.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,846.5 | 375.6 | 7.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,631.1 | 347.0 | 7.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,687.4 | 354.0 | 7.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,895.0 | 381.0 | 7.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,880.5 | 378.5 | 7.61× faster |
| Arguments: interp period | 8 elements | 9,365.4 | 1,230.4 | 7.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,399.2 | 315.2 | 7.61× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 48,358.5 | 6,350.1 | 7.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,337.4 | 700.5 | 7.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,244.0 | 425.4 | 7.63× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,860.5 | 243.6 | 7.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,063.0 | 400.5 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,224.0 | 552.0 | 7.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,813.1 | 367.6 | 7.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,705.6 | 353.6 | 7.65× faster |
| random.uniform | 3 elements | 1,740.5 | 227.3 | 7.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,761.0 | 360.5 | 7.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,769.1 | 361.6 | 7.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,979.5 | 388.9 | 7.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,904.0 | 379.0 | 7.66× faster |
| diagflat | 32 elements | 4,373.2 | 570.7 | 7.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,905.0 | 379.0 | 7.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,975.1 | 387.5 | 7.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,732.0 | 355.4 | 7.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,320.4 | 431.9 | 7.69× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,914.5 | 378.6 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,548.6 | 330.5 | 7.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,857.5 | 370.4 | 7.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,671.5 | 346.1 | 7.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 408.0 | 7.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,829.5 | 366.5 | 7.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,673.5 | 346.0 | 7.73× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,883.7 | 243.7 | 7.73× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 262,622.6 | 33,966.0 | 7.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,109.5 | 402.1 | 7.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,858.5 | 369.5 | 7.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,915.0 | 376.5 | 7.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,919.1 | 377.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,969.9 | 382.5 | 7.76× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 262,704.4 | 33,803.7 | 7.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,730.5 | 350.9 | 7.78× faster |
| tile | 3 elements | 2,331.1 | 299.2 | 7.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,936.9 | 376.5 | 7.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,930.6 | 375.1 | 7.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,739.5 | 350.4 | 7.82× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,870.6 | 366.4 | 7.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,860.4 | 364.8 | 7.84× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,983.4 | 253.0 | 7.84× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,988.9 | 253.5 | 7.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,103.4 | 395.5 | 7.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,869.5 | 365.5 | 7.85× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,903.5 | 242.4 | 7.85× faster |
| outer | 1,024 elements | 12,230.7 | 1,557.4 | 7.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,489.9 | 697.4 | 7.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,793.0 | 354.5 | 7.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,897.1 | 621.3 | 7.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,436.0 | 308.6 | 7.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,845.4 | 360.4 | 7.89× faster |
| interp.periodic | 3 elements | 9,329.5 | 1,181.2 | 7.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,921.5 | 622.9 | 7.90× faster |
| Array method: mean | 3 elements | 1,969.8 | 249.1 | 7.91× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,713.7 | 343.0 | 7.91× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,811.3 | 1,489.5 | 7.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,864.5 | 612.9 | 7.94× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,848.8 | 1,489.6 | 7.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,836.6 | 356.5 | 7.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,885.6 | 362.5 | 7.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,225.1 | 530.5 | 7.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,807.5 | 352.4 | 7.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,894.5 | 38,622.3 | 7.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,131.9 | 643.0 | 7.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,499.5 | 688.6 | 7.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,895.9 | 362.4 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,738.0 | 342.5 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,739.5 | 342.5 | 8.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,743.3 | 7,715.5 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,894.6 | 361.6 | 8.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,965.0 | 370.0 | 8.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 368.0 | 8.02× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,423.6 | 302.2 | 8.02× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,702.3 | 38,227.6 | 8.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,837.8 | 38,481.4 | 8.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,859.9 | 356.0 | 8.03× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,506.7 | 436.0 | 8.04× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,919.5 | 363.0 | 8.04× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,577.2 | 38,101.7 | 8.05× faster |
| isposinf | 1,024 elements | 2,302.9 | 286.1 | 8.05× faster |
| diagflat | 3 elements | 3,868.9 | 479.7 | 8.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,537.2 | 314.3 | 8.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,001.9 | 619.4 | 8.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,284.4 | 406.4 | 8.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,523.4 | 432.9 | 8.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,084.1 | 378.9 | 8.14× faster |
| zeros like | 3 elements | 896.8 | 110.1 | 8.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,645.1 | 324.5 | 8.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,652.8 | 324.2 | 8.18× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,980.1 | 363.4 | 8.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,844.5 | 345.5 | 8.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,960.1 | 359.5 | 8.23× faster |
| isclose | 1,024 elements | 17,293.2 | 2,094.7 | 8.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,877.0 | 348.4 | 8.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,906.0 | 351.9 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 5,452.1 | 659.3 | 8.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,891.4 | 349.0 | 8.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,224.0 | 7,622.8 | 8.29× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,229.7 | 389.2 | 8.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,632.4 | 437.0 | 8.31× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 184,107.7 | 22,110.9 | 8.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,022.5 | 363.0 | 8.33× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 184,318.4 | 22,104.4 | 8.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,973.0 | 356.0 | 8.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,466.0 | 651.1 | 8.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,128.5 | 371.9 | 8.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,811.0 | 452.5 | 8.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,214.6 | 44,169.4 | 8.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,974.7 | 44,129.0 | 8.45× faster |
| prod | 3 elements | 1,260.9 | 149.1 | 8.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,766.0 | 44,162.5 | 8.46× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,796.3 | 1,388.3 | 8.50× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,604.7 | 305.9 | 8.51× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,592.9 | 43,821.5 | 8.53× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,968.4 | 347.6 | 8.54× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,591.9 | 43,734.6 | 8.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,771.0 | 1,377.9 | 8.54× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,768.9 | 1,376.8 | 8.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,101.2 | 43,761.3 | 8.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,167.5 | 836.0 | 8.57× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 185,990.7 | 21,616.2 | 8.60× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 185,831.7 | 21,590.3 | 8.61× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,290.7 | 730.4 | 8.61× faster |
| sum | 1,024 elements | 1,768.4 | 205.2 | 8.62× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,809.9 | 325.9 | 8.62× faster |
| allclose | 1,024 elements | 19,179.6 | 2,219.5 | 8.64× faster |
| linspace: endpoint=False | 512 samples | 4,924.1 | 569.2 | 8.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,296.1 | 840.5 | 8.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,201.4 | 367.5 | 8.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,369.7 | 383.6 | 8.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,758.6 | 2,590.6 | 8.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,401.0 | 499.0 | 8.82× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,646.0 | 2,331.0 | 8.86× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,653.4 | 2,318.7 | 8.91× faster |
| linspace: endpoint=False | 8 samples | 4,080.1 | 456.3 | 8.94× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,108.4 | 1,241.3 | 8.95× faster |
| cumprod | 3 elements | 1,263.7 | 141.2 | 8.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,981.0 | 1,003.5 | 8.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,260.7 | 696.6 | 8.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,897.0 | 431.9 | 9.02× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,182.2 | 17,519.0 | 9.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,114.5 | 1,008.5 | 9.04× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,070.7 | 560.7 | 9.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,833.1 | 2,625.5 | 9.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,770.2 | 6,795.0 | 9.09× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,812.1 | 419.2 | 9.09× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,801.1 | 17,653.5 | 9.11× faster |
| Array method: all | 3 elements | 1,121.0 | 122.3 | 9.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,611.6 | 611.7 | 9.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,723.9 | 2,584.9 | 9.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,749.7 | 6,718.9 | 9.19× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 41,271.2 | 4,490.1 | 9.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,548.8 | 168.4 | 9.20× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,637.2 | 35,590.9 | 9.21× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,536.2 | 6,790.0 | 9.21× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,513.0 | 272.8 | 9.21× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,522.2 | 35,545.7 | 9.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,535.9 | 2,554.0 | 9.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,421.0 | 479.4 | 9.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,315.5 | 358.4 | 9.25× faster |
| linspace | 1,024 elements | 5,481.3 | 591.9 | 9.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,254.7 | 6,707.2 | 9.28× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,258.1 | 35,610.6 | 9.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,561.0 | 35,595.4 | 9.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,791.6 | 192.2 | 9.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,562.0 | 488.9 | 9.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,817.0 | 1,262.7 | 9.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,258.5 | 348.0 | 9.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,815.1 | 44,033.4 | 9.38× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,811.8 | 43,972.8 | 9.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,176.6 | 43,943.0 | 9.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,863.6 | 44,005.6 | 9.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,732.7 | 43,981.4 | 9.41× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,072.9 | 645.5 | 9.41× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,683.7 | 43,929.3 | 9.42× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,630.4 | 278.6 | 9.44× faster |
| linspace: retstep=True | 512 samples | 5,501.7 | 581.7 | 9.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,201.4 | 444.0 | 9.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,693.7 | 1,235.4 | 9.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,603.4 | 34,866.4 | 9.48× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,271.7 | 34,880.3 | 9.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,618.0 | 1,221.8 | 9.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,282.5 | 450.1 | 9.52× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 326,304.8 | 34,243.5 | 9.53× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,947.4 | 204.2 | 9.53× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,955.3 | 34,551.9 | 9.55× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,666.1 | 1,115.7 | 9.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.2 | 360.9 | 9.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,704.4 | 1,116.1 | 9.59× faster |
| Output reuse: all | 8 × 3, float64 | 1,833.3 | 191.1 | 9.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,723.3 | 1,115.7 | 9.61× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,673.8 | 8,596.4 | 9.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.2 | 368.1 | 9.62× faster |
| roll | 1,024 elements | 6,749.1 | 701.1 | 9.63× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,902.3 | 6,105.6 | 9.65× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,377.7 | 16,397.8 | 9.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,501.5 | 361.9 | 9.67× faster |
| Output reuse: prod | 8 × 3, float64 | 1,728.3 | 178.5 | 9.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,013.0 | 1,342.0 | 9.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,657.3 | 1,095.4 | 9.73× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,655.6 | 6,022.2 | 9.74× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,988.5 | 2,872.8 | 9.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,495.0 | 461.1 | 9.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,907.5 | 1,324.0 | 9.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,841.5 | 188.4 | 9.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,393.9 | 449.0 | 9.79× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,685.7 | 1,091.3 | 9.79× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,724.0 | 1,093.8 | 9.80× faster |
| Output reuse: amax | 8 × 3, float64 | 2,044.2 | 207.8 | 9.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,895.1 | 6,074.9 | 9.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.5 | 329.0 | 9.88× faster |
| Arguments: unique equal nan | 8 elements | 8,451.8 | 854.8 | 9.89× faster |
| argwhere | 3 elements | 1,886.4 | 190.4 | 9.91× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,512.0 | 6,006.4 | 9.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,147.3 | 6,367.0 | 9.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,443.5 | 448.0 | 9.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,459.2 | 146.6 | 9.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,950.4 | 697.9 | 9.96× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,391.7 | 337.7 | 10.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,590.4 | 5,226.0 | 10.06× faster |
| Output reuse: amin | 8 × 3, float64 | 2,072.2 | 205.6 | 10.08× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,432.4 | 339.7 | 10.10× faster |
| linspace: retstep=True | 8 samples | 4,787.1 | 473.6 | 10.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,664.3 | 5,209.4 | 10.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,076.0 | 501.6 | 10.12× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,156,467.8 | 508,279.6 | 10.14× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,587.4 | 6,360.5 | 10.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,126.4 | 701.5 | 10.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,436.0 | 336.6 | 10.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,499.4 | 342.5 | 10.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,250.9 | 317.8 | 10.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,448.9 | 141.6 | 10.23× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,162.6 | 308.5 | 10.25× faster |
| linspace: dtype=float64 | 512 samples | 5,825.4 | 563.7 | 10.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,592.4 | 1,408.5 | 10.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,873.2 | 855.2 | 10.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,752.9 | 455.3 | 10.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,191.1 | 687.5 | 10.46× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,813,173.4 | 1,028,275.4 | 10.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,607.2 | 8,600.1 | 10.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,547.9 | 526.0 | 10.55× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,838.5 | 44,230.0 | 10.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,520.1 | 44,231.3 | 10.57× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,520.3 | 44,170.8 | 10.58× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 173,705.6 | 16,405.4 | 10.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,047.2 | 44,102.5 | 10.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,311.3 | 44,097.7 | 10.60× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,427.8 | 699.8 | 10.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,115.5 | 575.6 | 10.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,058.6 | 44,126.8 | 10.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,119.0 | 481.0 | 10.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,937.9 | 2,132.0 | 10.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,371.2 | 312.6 | 10.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,196.0 | 2,056.7 | 10.79× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,797.4 | 258.4 | 10.83× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,809.6 | 14,276.9 | 10.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,361.0 | 586.5 | 10.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,622.0 | 518.0 | 10.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,734.5 | 1,356.6 | 10.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,738.7 | 252.1 | 10.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,611,407.0 | 516,404.4 | 10.87× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,799.7 | 14,238.6 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,278.0 | 2,506.9 | 10.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,019.0 | 460.5 | 10.90× faster |
| mean | 1,024 elements | 2,736.0 | 250.5 | 10.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,441.0 | 405.0 | 10.97× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,303,466.2 | 1,028,135.0 | 10.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,702.6 | 6,329.4 | 11.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,305.1 | 6,359.1 | 11.06× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,501.3 | 767.9 | 11.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,585.5 | 504.1 | 11.08× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 23,844.2 | 2,137.4 | 11.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,487.0 | 2,101.5 | 11.18× faster |
| linspace: dtype=float64 | 8 samples | 5,100.7 | 455.5 | 11.20× faster |
| Arguments: size axis | 512 × 3, float64 | 1,722.9 | 153.4 | 11.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,531.0 | 492.1 | 11.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,633.6 | 499.9 | 11.27× faster |
| roll | 3 elements | 6,040.6 | 532.7 | 11.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,269.4 | 2,039.5 | 11.41× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,424.3 | 124.8 | 11.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,510.0 | 2,058.9 | 11.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,045.4 | 441.4 | 11.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 70,447.4 | 6,149.4 | 11.46× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,757.5 | 240.6 | 11.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,571.4 | 397.0 | 11.52× faster |
| linspace | 3 elements | 4,230.4 | 367.2 | 11.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,588.5 | 1,862.7 | 11.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,723.4 | 1,870.6 | 11.61× faster |
| Arguments: size axis | 8 × 3, float64 | 1,693.7 | 145.3 | 11.66× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,080.3 | 62,357.7 | 11.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,705.2 | 231.3 | 11.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,534.4 | 62,346.8 | 11.70× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 727,801.0 | 62,021.3 | 11.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,672.2 | 738.0 | 11.75× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,362.5 | 61,961.0 | 11.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,254.5 | 446.0 | 11.78× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,958.1 | 166.2 | 11.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,769.9 | 742.2 | 11.82× faster |
| in-place mod | 1,024 elements | 9,093.0 | 768.5 | 11.83× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,976.8 | 167.0 | 11.84× faster |
| amin | 3 elements | 1,377.2 | 116.1 | 11.86× faster |
| amax | 3 elements | 1,381.3 | 116.4 | 11.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,405.1 | 454.5 | 11.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,637.5 | 1,651.0 | 11.89× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,308.1 | 193.3 | 11.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,471.4 | 372.4 | 12.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,394.4 | 363.9 | 12.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,866.9 | 400.1 | 12.16× faster |
| any | 3 elements | 1,787.8 | 146.8 | 12.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,804.8 | 146.2 | 12.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,208.5 | 1,622.8 | 12.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,628.4 | 451.6 | 12.46× faster |
| sum | 3 elements | 1,446.1 | 115.8 | 12.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,235.5 | 1,613.1 | 12.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,070.5 | 1,589.1 | 12.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,822.8 | 144.3 | 12.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,504.0 | 432.5 | 12.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 28,874.1 | 2,232.4 | 12.93× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,327.4 | 2,255.8 | 13.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,620.5 | 427.9 | 13.13× faster |
| nanmin | 1,024 elements, finite/NaN | 2,968.8 | 225.9 | 13.14× faster |
| nanmax | 1,024 elements, finite/NaN | 2,980.3 | 226.6 | 13.15× faster |
| Arguments: unique options | 8 elements | 18,136.3 | 1,372.2 | 13.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 278,192.8 | 21,000.0 | 13.25× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,076.8 | 383.2 | 13.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,172.4 | 54,464.2 | 13.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,162.1 | 54,174.2 | 13.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,547.5 | 409.5 | 13.55× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,278.4 | 900.6 | 13.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,928.5 | 508.0 | 13.64× faster |
| 3D vector distance | pre-existing rows | 1,616.0 | 117.9 | 13.71× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,151.1 | 375.7 | 13.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,179.0 | 1,398.7 | 13.71× faster |
| 2D vector distance | pre-existing rows | 1,619.4 | 117.5 | 13.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 414.9 | 13.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,580.5 | 476.0 | 13.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,570.7 | 402.4 | 13.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,720.0 | 412.9 | 13.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,448.9 | 392.9 | 13.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,080.6 | 436.1 | 13.94× faster |
| distance | 3 elements | 1,643.8 | 117.8 | 13.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,430.4 | 460.4 | 13.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,792.0 | 414.1 | 13.99× faster |
| unique: axis=0, return counts | 512 × 2 | 198,186.5 | 14,167.9 | 13.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,496.6 | 464.0 | 14.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,643.2 | 900.4 | 14.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,107.0 | 432.9 | 14.11× faster |
| mean | 3 elements | 2,289.0 | 162.3 | 14.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,896.4 | 487.1 | 14.16× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,794.1 | 895.7 | 14.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,911.7 | 1,182.6 | 14.30× faster |
| linalg.norm | 3 elements | 1,065.8 | 74.5 | 14.31× faster |
| 2D vector squared distance | pre-existing rows | 1,075.8 | 75.1 | 14.32× faster |
| 2D vector length (norm) | pre-existing rows | 1,058.2 | 73.8 | 14.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,092.0 | 1,259.0 | 14.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,845.4 | 406.5 | 14.38× faster |
| 3D vector length (norm) | pre-existing rows | 1,072.5 | 74.6 | 14.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,605.6 | 388.4 | 14.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,423.9 | 374.5 | 14.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,010.1 | 414.4 | 14.50× faster |
| squared distance | 3 elements | 1,076.4 | 74.1 | 14.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,047.9 | 897.9 | 14.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,644.5 | 388.0 | 14.55× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 878,761.0 | 60,326.2 | 14.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,057.0 | 2,324.9 | 14.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,214.5 | 44,639.3 | 14.70× faster |
| any | 1,024 elements | 2,146.3 | 146.0 | 14.70× faster |
| 3D vector squared distance | pre-existing rows | 1,077.3 | 73.2 | 14.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,878.0 | 399.0 | 14.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,782.3 | 44,575.4 | 14.76× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 187,303.0 | 12,687.5 | 14.76× faster |
| unique: axis=0, return index | 512 × 2 | 207,865.2 | 14,080.2 | 14.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,881.1 | 398.0 | 14.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 659,582.0 | 44,599.8 | 14.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,819.5 | 44,362.5 | 14.81× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 87,613.7 | 5,908.3 | 14.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,919.6 | 44,331.6 | 14.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,396.4 | 431.0 | 14.84× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 658,128.3 | 44,342.1 | 14.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,369.1 | 360.7 | 14.89× faster |
| random.randint | 3 elements | 4,175.1 | 279.7 | 14.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,737.5 | 1,321.0 | 14.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,692.9 | 1,317.9 | 14.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,456.5 | 365.1 | 14.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,979.0 | 399.5 | 14.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,896.4 | 325.3 | 15.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,898.5 | 389.1 | 15.16× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,391.9 | 421.2 | 15.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,124.0 | 403.5 | 15.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,018.0 | 396.0 | 15.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,665.0 | 372.4 | 15.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 87,776.0 | 5,748.4 | 15.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,906.0 | 386.0 | 15.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,830.4 | 1,287.6 | 15.40× faster |
| normalize | 3 elements | 1,820.8 | 117.1 | 15.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,999.3 | 384.5 | 15.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 863,682.0 | 55,175.4 | 15.65× faster |
| nanmin | 3 elements, finite/NaN | 2,531.2 | 160.9 | 15.73× faster |
| nanmax | 3 elements, finite/NaN | 2,539.3 | 160.8 | 15.79× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,505.7 | 348.1 | 15.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,097.0 | 383.0 | 15.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 938,220.8 | 58,736.6 | 15.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,224.7 | 14,521.1 | 15.99× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,047.5 | 375.6 | 16.10× faster |
| Output reuse: var | 8 × 3, float64 | 9,856.2 | 612.0 | 16.10× faster |
| 3D vector normalization | pre-existing rows | 1,938.9 | 119.5 | 16.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 931,557.2 | 56,639.4 | 16.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,476.9 | 453.1 | 16.50× faster |
| 2D vector normalization | pre-existing rows | 1,939.9 | 115.1 | 16.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,109.8 | 420.0 | 16.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,402.0 | 437.0 | 16.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,590.1 | 323.1 | 17.30× faster |
| Output reuse: std | 8 × 3, float64 | 10,392.6 | 599.6 | 17.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,446.9 | 773.5 | 17.39× faster |
| sum | 128 values, packed bool | 2,110.6 | 116.8 | 18.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,327.6 | 678.1 | 18.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,746.4 | 755.4 | 18.20× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,760.9 | 1,134.5 | 18.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,072.0 | 713.4 | 18.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,069.5 | 704.5 | 18.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,135.0 | 700.0 | 18.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,142.5 | 694.0 | 18.94× faster |
| unique: return counts | 8 elements | 9,166.2 | 480.9 | 19.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,952.0 | 678.6 | 19.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,589.0 | 707.9 | 19.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,203.5 | 633.1 | 19.28× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,163.6 | 578.6 | 19.29× faster |
| sum | 16,384 values, packed bool | 9,738.7 | 503.6 | 19.34× faster |
| Arguments: var correction | 8 × 3, float64 | 10,961.5 | 563.1 | 19.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,827.3 | 704.5 | 19.63× faster |
| all | 3 elements | 2,043.9 | 103.1 | 19.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,105.0 | 610.5 | 19.83× faster |
| Output reuse: mean | 8 × 3, float64 | 3,996.5 | 200.5 | 19.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,259.0 | 664.5 | 19.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,626.5 | 582.1 | 19.97× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,339.1 | 1,064.7 | 20.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,533.0 | 623.5 | 20.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,117.0 | 652.5 | 20.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,030.0 | 595.9 | 20.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,233.0 | 604.9 | 20.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,677.4 | 676.0 | 20.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,202.0 | 652.0 | 20.25× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,861.4 | 534.0 | 20.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,421.9 | 707.5 | 20.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,238.0 | 600.0 | 20.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,920.0 | 679.1 | 20.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,883.0 | 675.0 | 20.57× faster |
| Arguments: std correction | 8 × 3, float64 | 11,524.3 | 559.6 | 20.60× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,325.8 | 936.1 | 20.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,601.0 | 609.6 | 20.67× faster |
| coplanar: integer points | 576 elements | 33,645.5 | 1,623.6 | 20.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,904.0 | 719.0 | 20.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,887.1 | 620.5 | 20.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,783.1 | 615.0 | 20.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,124.0 | 679.1 | 20.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,988.1 | 662.4 | 21.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,860.5 | 609.0 | 21.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,280.9 | 674.5 | 21.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,353.8 | 534.6 | 21.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,814.5 | 646.0 | 21.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,788.5 | 644.5 | 21.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,310.9 | 572.4 | 21.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,859.5 | 593.0 | 21.68× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,130.9 | 236.2 | 21.72× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,821.7 | 129.8 | 21.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,937.0 | 684.1 | 21.84× faster |
| Array protocol: contains | 3 int64 elements | 1,508.9 | 68.6 | 22.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,592.2 | 208.5 | 22.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,652.6 | 574.0 | 22.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,775.1 | 622.0 | 22.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,536.5 | 565.0 | 22.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,665.0 | 659.5 | 22.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,201.6 | 637.5 | 22.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,912.6 | 621.0 | 22.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,587.3 | 688.9 | 22.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,291.1 | 631.0 | 22.65× faster |
| nansum | 3 elements, finite/NaN | 3,805.8 | 167.5 | 22.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,587.0 | 633.5 | 23.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,826.0 | 636.6 | 23.29× faster |
| var | 1,024 elements | 10,940.8 | 469.6 | 23.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,684.5 | 628.5 | 23.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,570.5 | 618.5 | 23.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,588.5 | 614.7 | 23.73× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,541.3 | 1,033.0 | 23.76× faster |
| nansum | 1,024 elements, finite/NaN | 7,690.4 | 316.8 | 24.27× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,173.6 | 1,398.6 | 24.43× faster |
| std | 1,024 elements | 11,721.3 | 468.6 | 25.01× faster |
| unique: axis=0, return index | 8 × 2 | 33,513.8 | 1,249.7 | 26.82× faster |
| unique: axis=0, return counts | 8 × 2 | 40,356.4 | 1,317.8 | 30.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,839.9 | 1,331.8 | 32.17× faster |
| unique | 3 elements | 7,093.9 | 216.3 | 32.80× faster |
| allclose | 3 elements | 14,957.5 | 444.0 | 33.69× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,475.9 | 481.3 | 34.23× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,607.5 | 465.5 | 35.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,468.6 | 1,444.7 | 37.01× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 18,319.4 | 477.6 | 38.36× faster |
| var | 3 elements | 9,189.7 | 236.7 | 38.82× faster |
| isclose | 3 elements | 13,379.7 | 329.9 | 40.55× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,108.2 | 2,871.4 | 41.48× faster |
| std | 3 elements | 9,929.2 | 239.2 | 41.51× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,536.9 | 336.8 | 43.16× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,589.7 | 337.8 | 43.19× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,407.3 | 350.1 | 46.86× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,793.0 | 336.1 | 91.63× faster |
| 3D vector cross product | pre-existing rows | 15,319.0 | 166.3 | 92.14× faster |
| cross | 3 elements | 15,351.1 | 166.0 | 92.47× faster |
| coplanar | 4 points | 20,610.0 | 136.0 | 151.58× faster |
| Array protocol: repr | 3 int64 elements | 20,201.3 | 101.1 | 199.81× faster |
| coplanar | 1,024 points | 1,187,332.1 | 1,768.8 | 671.25× faster |
| get vector math | Python setting | — | 66.3 | — |
| set vector math | Python setting | — | 55.9 | — |
| vector math | Python setting | — | 1,198.2 | — |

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

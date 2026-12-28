# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-28 15:44 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4783/5042**
Output reuse at or above 2.0× NumPy: **872/1372**
Median nvarray vs NumPy: **2.91× faster** · Average nvarray vs NumPy: **4.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,733.0 | 57,784.8 | 1.94× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,865.8 | 57,752.0 | 1.93× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 40,467.3 | 73,654.9 | 1.82× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 90,444.8 | 162,033.2 | 1.79× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 148,629.3 | 266,039.7 | 1.79× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 147,720.6 | 264,345.3 | 1.79× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,052.0 | 263,743.0 | 1.78× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 148,858.6 | 265,105.3 | 1.78× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 396.6 | 702.4 | 1.77× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,510.2 | 50,361.6 | 1.77× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,582.2 | 50,351.4 | 1.76× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 390.8 | 677.5 | 1.73× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,866.4 | 266,090.0 | 1.72× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,684.3 | 265,467.3 | 1.72× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,767.1 | 19,844.1 | 1.69× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,168.8 | 35,142.4 | 1.66× slower |
| interp **NumPy wins** | 1,024 elements | 7,568.3 | 12,463.5 | 1.65× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,360.4 | 34,708.8 | 1.62× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 12,286.2 | 19,915.8 | 1.62× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,078.0 | 61,418.0 | 1.61× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,429.4 | 61,662.4 | 1.60× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,376.4 | 37,424.6 | 1.60× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 103,334.0 | 163,818.4 | 1.59× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,299.0 | 36,789.4 | 1.58× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,763.8 | 34,302.8 | 1.58× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,551.0 | 33,705.0 | 1.56× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,330.6 | 34,910.4 | 1.56× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,243.2 | 36,226.6 | 1.56× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,445.4 | 33,300.6 | 1.55× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,386.4 | 33,159.0 | 1.55× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,071.8 | 38,568.4 | 1.54× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,338.6 | 34,292.6 | 1.54× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,691.2 | 36,198.2 | 1.53× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,632.0 | 33,030.8 | 1.53× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,872.6 | 37,469.2 | 1.51× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,542.6 | 32,099.8 | 1.49× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,336.4 | 34,589.8 | 1.48× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,668.4 | 32,114.8 | 1.48× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,305.8 | 34,442.2 | 1.48× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,608.6 | 34,642.0 | 1.47× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,543.0 | 37,449.6 | 1.47× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,831.6 | 37,848.4 | 1.47× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,308.0 | 32,639.6 | 1.46× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,630.6 | 34,428.4 | 1.46× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,583.2 | 36,759.4 | 1.44× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,363.6 | 36,380.4 | 1.43× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,980.6 | 36,581.0 | 1.41× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,938.4 | 25,850.8 | 1.36× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,009.2 | 39,507.8 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,678.0 | 40,317.8 | 1.36× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,444.2 | 35,899.2 | 1.36× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,604.6 | 12,902.7 | 1.34× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,804.6 | 39,425.0 | 1.32× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,992.2 | 24,927.4 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,166.8 | 39,405.2 | 1.31× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,967.5 | 13,010.1 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,274.6 | 36,659.6 | 1.30× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,720.4 | 38,517.4 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,334.8 | 39,016.6 | 1.29× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,207.0 | 36,206.6 | 1.28× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 44,172.0 | 56,170.2 | 1.27× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,178.6 | 24,353.8 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,275.6 | 38,046.2 | 1.26× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 345,093.8 | 433,282.6 | 1.26× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,191.2 | 24,035.0 | 1.25× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,246.4 | 4,047.9 | 1.25× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,303.0 | 23,989.0 | 1.24× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,142.0 | 27,421.8 | 1.24× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,232.8 | 34,895.2 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,213.0 | 34,789.0 | 1.23× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,536.9 | 9,266.4 | 1.23× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,153.0 | 23,510.0 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,182.8 | 23,510.0 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,420.4 | 23,670.6 | 1.22× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 356,689.4 | 433,209.9 | 1.21× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,225.4 | 1,485.4 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,480.2 | 38,031.4 | 1.21× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,796.7 | 9,406.4 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,277.4 | 26,821.4 | 1.20× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,432.4 | 26,852.8 | 1.20× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,289.6 | 26,671.6 | 1.20× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 60.2 | 71.9 | 1.19× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 361,080.8 | 429,238.2 | 1.19× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,076.6 | 23,790.6 | 1.18× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,563.6 | 26,630.0 | 1.18× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 60.6 | 71.0 | 1.17× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,463.2 | 26,296.4 | 1.17× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,347.8 | 23,702.2 | 1.16× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,759.0 | 26,483.4 | 1.16× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,768.4 | 4,361.5 | 1.16× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,630.2 | 26,133.6 | 1.15× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 375,617.8 | 429,420.1 | 1.14× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 667,798.4 | 759,677.0 | 1.14× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,281.8 | 24,200.0 | 1.14× slower |
| squared length **NumPy wins** | 16,384 values, stepped bool | 5,876.1 | 6,681.6 | 1.14× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,292.2 | 24,171.8 | 1.14× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,515.2 | 27,753.2 | 1.13× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 754.7 | 853.0 | 1.13× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,011.0 | 55,142.7 | 1.13× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,070.8 | 25,826.8 | 1.12× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,783.0 | 27,679.0 | 1.12× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,631.1 | 14,092.8 | 1.12× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,210.8 | 25,848.4 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,245.6 | 25,883.8 | 1.11× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,131.8 | 25,751.8 | 1.11× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,354.4 | 22,655.0 | 1.11× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 678.0 | 752.8 | 1.11× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 660,777.8 | 733,500.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 67,704.4 | 75,036.0 | 1.11× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,673.9 | 4,069.2 | 1.11× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 821,878.0 | 907,455.0 | 1.10× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 678.3 | 747.8 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,491.0 | 26,969.6 | 1.10× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,625.2 | 55,563.4 | 1.10× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,041.5 | 16,466.4 | 1.09× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,671.0 | 27,007.6 | 1.09× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,409.8 | 27,809.0 | 1.09× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 708.8 | 774.2 | 1.09× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,017.0 | 6,570.0 | 1.09× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,825.8 | 25,984.6 | 1.09× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 828,496.0 | 901,995.8 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,270.8 | 31,845.8 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,720.4 | 27,944.4 | 1.09× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,772.3 | 4,094.9 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,365.0 | 22,051.0 | 1.08× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 835,917.0 | 904,936.3 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 83.9 | 90.5 | 1.08× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,126.8 | 28,176.2 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 84.2 | 90.8 | 1.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,804.2 | 24,581.8 | 1.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,946.2 | 27,929.6 | 1.08× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,917.2 | 63,312.6 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,877.8 | 27,804.2 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,817.8 | 63,141.8 | 1.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,090.8 | 22,640.0 | 1.07× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 772.2 | 828.3 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,867.8 | 24,517.6 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,854.2 | 35,177.2 | 1.07× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 840,447.4 | 899,634.8 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,150.6 | 31,187.8 | 1.07× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,493.1 | 2,666.4 | 1.07× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,986.8 | 24,583.0 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,748.2 | 27,535.8 | 1.07× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,025.2 | 6,438.6 | 1.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,977.0 | 24,550.4 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,016.2 | 35,241.8 | 1.07× slower |
| unique **NumPy wins** | 1,024 elements | 10,929.3 | 11,665.9 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,176.0 | 25,802.4 | 1.07× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 738,182.4 | 787,469.4 | 1.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,930.0 | 54,316.2 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 57,890.2 | 61,629.6 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,986.6 | 54,266.6 | 1.06× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 738.4 | 785.7 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,023.6 | 30,880.4 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 48,682.8 | 51,775.0 | 1.06× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,440.0 | 26,973.6 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 708.5 | 751.2 | 1.06× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,319.4 | 22,604.0 | 1.06× slower |
| ravel multi index **NumPy wins** | 3 elements | 993.8 | 1,052.3 | 1.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 709.1 | 750.9 | 1.06× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,981.9 | 11,626.2 | 1.06× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,240.6 | 25,606.6 | 1.06× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 70,364.0 | 74,224.9 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,128.2 | 30,722.8 | 1.05× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 51,088.0 | 53,834.0 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,910.0 | 27,289.6 | 1.05× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,977.9 | 11,556.9 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,630.6 | 46,934.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.8 | 1.05× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,509.2 | 25,735.8 | 1.05× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 748.7 | 784.9 | 1.05× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 780,809.8 | 815,039.9 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,700.6 | 46,658.0 | 1.04× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,953.6 | 31,233.6 | 1.04× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 751,375.0 | 783,455.2 | 1.04× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,374.2 | 1,432.2 | 1.04× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 747.6 | 779.0 | 1.04× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,210.8 | 11,665.1 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.2 | 766.8 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,651.2 | 66,092.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.2 | 87.5 | 1.04× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,943.7 | 85,013.0 | 1.04× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,742.0 | 47,451.0 | 1.04× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,117.6 | 60,238.0 | 1.04× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 152,604.2 | 158,166.2 | 1.04× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,660.0 | 32,813.6 | 1.04× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,965.6 | 11,356.2 | 1.04× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,003.6 | 50,717.8 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 529,598.5 | 547,950.3 | 1.03× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,312.6 | 30,326.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,230.0 | 76,775.7 | 1.03× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 232,686.4 | 240,564.8 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,461.4 | 45,955.2 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,071.2 | 34,173.6 | 1.03× slower |
| stack: rank 3, int64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,274.0 | 85,009.7 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,402.2 | 47,910.8 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,339.4 | 45,757.0 | 1.03× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,349.0 | 84,967.4 | 1.03× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,169.3 | 84,776.7 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 758.1 | 781.9 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 736.4 | 759.5 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,490.0 | 65,480.0 | 1.03× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,116.8 | 30,016.2 | 1.03× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,798.2 | 65,702.4 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,032.2 | 69,013.2 | 1.03× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 744.1 | 764.8 | 1.03× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 51,605.6 | 53,028.4 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 764.6 | 785.2 | 1.03× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 746.6 | 766.4 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,595.4 | 69,336.8 | 1.03× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,368.5 | 9,592.5 | 1.02× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,212.2 | 32,968.0 | 1.02× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,393.7 | 11,653.3 | 1.02× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,326.6 | 11,581.6 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 529,494.1 | 541,401.1 | 1.02× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,778.2 | 30,430.4 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 51,758.4 | 52,884.4 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 110,091.4 | 112,330.6 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,422.1 | 74,900.7 | 1.02× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,223.7 | 11,434.0 | 1.02× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,322.1 | 11,513.4 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,237.3 | 75,398.7 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,182.4 | 32,685.4 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,800.0 | 74,951.7 | 1.02× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 732.4 | 743.6 | 1.02× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 699.1 | 709.4 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,050.0 | 75,140.0 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,516.7 | 14,727.7 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,844.2 | 60,695.6 | 1.01× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,416.8 | 6,505.5 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,943.4 | 74,951.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,218.3 | 75,208.3 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 700.8 | 709.9 | 1.01× slower |
| stack: rank 3, float64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 97,398.0 | 98,629.0 | 1.01× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,794.4 | 100,042.7 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 699.8 | 708.4 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,388.4 | 45,927.0 | 1.01× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,224.4 | 11,344.8 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,186.2 | 46,672.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.8 | 52.3 | 1.01× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,501.9 | 6,567.0 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 61,628.8 | 62,236.8 | 1.01× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 729.1 | 736.2 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 535,228.9 | 540,122.1 | 1.01× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 240,561.2 | 242,698.4 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 110,668.0 | 111,560.2 | 1.01× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,358.9 | 11,446.5 | 1.01× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 728.3 | 733.9 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 699.6 | 703.8 | 1.01× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,159.6 | 10,210.6 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 111,084.2 | 111,614.6 | 1.00× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 725.7 | 729.0 | 1.00× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,365.3 | 11,410.1 | 1.00× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 5,041.2 | 5,057.6 | 1.00× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,269.0 | 11,304.6 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 67,042.2 | 67,195.8 | 1.00× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,516.5 | 6,528.3 | 1.00× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 803,453.8 | 803,885.4 | 1.00× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,354.0 | 40,373.7 | 1.00× slower |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 40,490.6 | 40,477.0 | 1.00× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 40,317.3 | 40,294.3 | 1.00× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 40,447.3 | 40,413.0 | 1.00× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 102,901.7 | 102,748.0 | 1.00× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,390.6 | 11,372.1 | 1.00× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 40,529.0 | 40,460.0 | 1.00× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,041.2 | 11,018.9 | 1.00× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,568.6 | 6,555.2 | 1.00× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,651.0 | 11,623.7 | 1.00× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 100,365.0 | 100,065.3 | 1.00× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,769.7 | 14,715.9 | 1.00× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,761.8 | 14,706.9 | 1.00× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,315.0 | 9,279.3 | 1.00× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,218.9 | 40,052.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 57.2 | 56.9 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,911.8 | 8,871.0 | 1.00× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,184.4 | 39,988.7 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 66,494.8 | 66,156.2 | 1.01× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 501.0 | 498.2 | 1.01× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,535.0 | 6,498.3 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,617.5 | 10,544.0 | 1.01× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 62,222.0 | 61,663.0 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,222.2 | 4,183.8 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,948.6 | 21,735.1 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,698.2 | 114,522.2 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,973.5 | 10,857.9 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 11,320.4 | 11,199.3 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,062.0 | 20,836.5 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 62,288.6 | 61,609.4 | 1.01× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 65,560.0 | 64,823.6 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,936.8 | 31,576.8 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,970.1 | 10,846.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,859.6 | 40,378.4 | 1.01× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,408.4 | 3,365.8 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,486.3 | 26,149.0 | 1.01× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,740.3 | 40,188.7 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 66,128.2 | 65,199.0 | 1.01× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 757.8 | 746.8 | 1.01× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 11,367.6 | 11,203.3 | 1.01× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 82,403.4 | 81,205.8 | 1.01× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,010.8 | 14,788.6 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,958.4 | 14,734.6 | 1.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,251.7 | 4,184.8 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,326.0 | 40,664.0 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 10,915.5 | 10,737.5 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 122,726.4 | 120,684.2 | 1.02× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 15,041.9 | 14,784.5 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,705.3 | 10,514.1 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 551,478.7 | 541,516.3 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,695.5 | 10,493.4 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,257.0 | 31,633.2 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 65,964.6 | 64,675.6 | 1.02× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,518.6 | 6,388.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,192.9 | 49,185.6 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 122,822.4 | 120,347.6 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,040.0 | 21,578.4 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 122,817.0 | 120,231.8 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,661.5 | 11,412.6 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,468.5 | 11,221.1 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,144.0 | 19,708.9 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,660.9 | 10,429.5 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,275.6 | 16,894.4 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,644.0 | 14,317.8 | 1.02× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,929.5 | 14,589.5 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,958.1 | 10,706.7 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 123,082.8 | 120,231.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,376.9 | 40,414.4 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,654.0 | 11,372.5 | 1.02× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,268.8 | 1,237.8 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 293,157.2 | 285,962.1 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,771.8 | 12,448.1 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,144.9 | 10,862.4 | 1.03× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,798.6 | 14,417.3 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,796.0 | 19,283.0 | 1.03× faster |
| arcsinh | 1,024 elements | 17,088.0 | 16,634.0 | 1.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,474.6 | 62,724.3 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 123,850.4 | 120,430.2 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,526.6 | 49,116.0 | 1.03× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,596.2 | 11,269.8 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,108.5 | 24,396.2 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,836.1 | 8,584.1 | 1.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,224.7 | 46,837.7 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 88,246.3 | 85,676.7 | 1.03× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,916.4 | 4,773.2 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,917.6 | 10,586.1 | 1.03× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,372,939.2 | 1,330,836.2 | 1.03× faster |
| sinh | 1,024 elements | 13,988.9 | 13,558.8 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 123,991.8 | 120,124.4 | 1.03× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,830.7 | 21,145.0 | 1.03× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 16,641.7 | 16,112.8 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 769.7 | 745.3 | 1.03× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 14,477.4 | 14,013.2 | 1.03× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,765.5 | 4,610.2 | 1.03× faster |
| arctan2 | 1,024 elements | 16,704.0 | 16,159.4 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 124,053.4 | 119,901.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,092.4 | 111,211.0 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 65,014.3 | 62,811.7 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,271.8 | 121,014.8 | 1.04× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 14,831.5 | 14,327.2 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 114,634.4 | 110,730.2 | 1.04× faster |
| pow | 1,024 elements | 16,841.6 | 16,264.4 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,790.6 | 14,279.2 | 1.04× faster |
| power | 1,024 elements | 16,868.0 | 16,277.6 | 1.04× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,360,069.0 | 1,312,309.2 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,964.4 | 14,436.8 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 24,623.7 | 23,748.3 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 65,455.7 | 63,085.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,089.0 | 17,406.9 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 65,467.0 | 62,992.7 | 1.04× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,934.1 | 14,362.6 | 1.04× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 81,769.3 | 78,621.3 | 1.04× faster |
| Contour: read-only buffer | 100 × 2, float64 | 501.0 | 480.7 | 1.04× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,052.8 | 14,442.3 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,655.6 | 14,058.6 | 1.04× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,488.0 | 1,426.8 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,140.2 | 10,671.3 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,768.2 | 20,850.3 | 1.04× faster |
| tan | 1,024 elements | 8,294.5 | 7,943.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 92,032.4 | 88,128.6 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 14,397.7 | 13,782.6 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,011.0 | 23,930.9 | 1.05× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,933.8 | 10,458.3 | 1.05× faster |
| bincount | 1,024 elements | 1,312.7 | 1,254.8 | 1.05× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,066.5 | 79,360.4 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 49,523.0 | 47,308.7 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 78,835.7 | 75,299.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,129.7 | 10,630.1 | 1.05× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,142.0 | 14,458.4 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,820.2 | 14,146.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 24,677.0 | 23,539.7 | 1.05× faster |
| sin | 1,024 elements | 6,869.6 | 6,548.7 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,438.7 | 62,377.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,850.9 | 21,779.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,826.7 | 14,120.1 | 1.05× faster |
| expm1 | 1,024 elements | 7,516.9 | 7,157.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,338.6 | 24,125.4 | 1.05× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,886.4 | 3,699.3 | 1.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,373,085.0 | 1,305,689.0 | 1.05× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 765.0 | 727.3 | 1.05× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 32,099.7 | 30,507.6 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,853.0 | 20,762.0 | 1.05× faster |
| arctan | 1,024 elements | 6,288.3 | 5,969.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,860.7 | 14,095.6 | 1.05× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 49,850.7 | 47,269.0 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,980.0 | 60,613.7 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,855.0 | 16,915.5 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,533.0 | 9,027.5 | 1.06× faster |
| Contour: minimum identical | 10,000 elements | 2,925.3 | 2,768.8 | 1.06× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,977.3 | 9,437.1 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,098.1 | 19,953.9 | 1.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 87,584.4 | 82,821.4 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 771.1 | 728.9 | 1.06× faster |
| Arguments: interp boundaries | 512 elements | 3,251.1 | 3,072.1 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,717.7 | 10,122.4 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,241.0 | 17,224.0 | 1.06× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 65,541.4 | 61,862.3 | 1.06× faster |
| log1p | 1,024 elements | 8,397.1 | 7,917.8 | 1.06× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 31,877.7 | 30,042.7 | 1.06× faster |
| log | 1,024 elements | 6,127.4 | 5,769.7 | 1.06× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,184.7 | 23,713.0 | 1.06× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 65,636.7 | 61,797.7 | 1.06× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 65,668.3 | 61,815.6 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,937.0 | 62,052.7 | 1.06× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 762.5 | 717.2 | 1.06× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,879.7 | 13,995.3 | 1.06× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 46,741.8 | 43,931.8 | 1.06× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,788.6 | 8,258.2 | 1.06× faster |
| Arguments: tobytes order | 512 × 3, float64 | 912.3 | 856.9 | 1.06× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,964.0 | 9,351.9 | 1.07× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 64,763.3 | 60,749.3 | 1.07× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 701.2 | 657.1 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,625.8 | 37,129.5 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,995.4 | 24,341.9 | 1.07× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 14,953.0 | 13,996.7 | 1.07× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 14,962.0 | 13,995.1 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,800.0 | 26,001.5 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 14,867.8 | 13,905.5 | 1.07× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 14,943.2 | 13,975.2 | 1.07× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,213,070.8 | 1,133,427.8 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 772.0 | 720.5 | 1.07× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,488.0 | 1,388.4 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 14,855.1 | 13,858.4 | 1.07× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,153.0 | 61,688.9 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,644.0 | 17,385.6 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,353.0 | 23,624.7 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,106.5 | 14,070.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,349.4 | 18,005.5 | 1.07× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,655.0 | 60,140.6 | 1.08× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,670.2 | 4,343.6 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,902.1 | 8,276.0 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,657.1 | 12,693.6 | 1.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,571.3 | 23,754.7 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,905.3 | 29,614.4 | 1.08× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,048.5 | 972.9 | 1.08× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,308.0 | 60,529.0 | 1.08× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,404,566.8 | 1,301,506.0 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.6 | 1,712.0 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,161.0 | 8,479.1 | 1.08× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,708.0 | 4,357.1 | 1.08× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,548.4 | 1,432.4 | 1.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,344.7 | 23,432.6 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 4,013.7 | 3,710.8 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,280.3 | 29,842.0 | 1.08× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,106,970.4 | 1,023,036.6 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,826.1 | 8,144.4 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,704.9 | 20,012.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 14,284.5 | 13,168.7 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,274.5 | 26,062.0 | 1.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 23,068.0 | 21,250.0 | 1.09× faster |
| Contour: read-only buffer | 12 × 2, float64 | 501.4 | 461.4 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,918.0 | 17,410.5 | 1.09× faster |
| Contour: read-only buffer | 36 × 2, float64 | 500.1 | 460.1 | 1.09× faster |
| arccos | 1,024 elements | 6,350.8 | 5,842.5 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,645.3 | 29,111.7 | 1.09× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 674.3 | 619.6 | 1.09× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 829.4 | 761.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,065.0 | 17,490.5 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,412.4 | 18,707.4 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,631.9 | 1,495.5 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,464.2 | 24,227.3 | 1.09× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 714.3 | 652.8 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,097.6 | 19,255.0 | 1.10× faster |
| log10 | 1,024 elements | 9,394.1 | 8,569.0 | 1.10× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,857.4 | 29,051.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 25,431.7 | 23,180.9 | 1.10× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 155,356.4 | 141,557.4 | 1.10× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,389.3 | 18,575.3 | 1.10× faster |
| log2 | 1,024 elements | 7,451.2 | 6,786.0 | 1.10× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,514.0 | 3,200.0 | 1.10× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,122,194.4 | 1,021,518.0 | 1.10× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,101,979.0 | 1,002,740.6 | 1.10× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 832.9 | 757.9 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,674.9 | 9,696.8 | 1.10× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 687.3 | 623.8 | 1.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,149.3 | 22,814.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,781.6 | 68,727.5 | 1.10× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,535.8 | 3,198.4 | 1.11× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 538.3 | 485.6 | 1.11× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,270.0 | 22,784.0 | 1.11× faster |
| searchsorted | 1,024 elements | 13,698.8 | 12,340.3 | 1.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,176.6 | 22,679.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,514.0 | 67,099.5 | 1.11× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 831.4 | 747.5 | 1.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,513.0 | 22,932.3 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,584.0 | 19,359.9 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 195.6 | 1.12× faster |
| cos | 1,024 elements | 7,634.5 | 6,828.4 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 26,169.5 | 23,353.3 | 1.12× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 20,997.9 | 18,737.2 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 273.1 | 243.4 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.1 | 115.9 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,174,504.8 | 1,046,547.4 | 1.12× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,588.8 | 3,193.7 | 1.12× faster |
| arcsin | 1,024 elements | 6,299.1 | 5,605.0 | 1.12× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,015.4 | 24,915.1 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,373.7 | 24,310.0 | 1.13× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 19,445.7 | 17,268.4 | 1.13× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 832.7 | 739.3 | 1.13× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,626.3 | 3,215.2 | 1.13× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,318.5 | 18,857.4 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,260.3 | 22,343.7 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,560.4 | 22,600.3 | 1.13× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,005.4 | 20,340.4 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,233.2 | 23,179.2 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 23,618.0 | 20,863.6 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,936.2 | 23,721.8 | 1.14× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,754.4 | 27,070.4 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,175,706.0 | 1,034,331.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,772.3 | 2,437.7 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,018.8 | 13,199.4 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.6 | 127.9 | 1.14× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 601,500.6 | 528,018.6 | 1.14× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,134,469.0 | 994,953.8 | 1.14× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 16,200.2 | 14,155.3 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 993.5 | 867.5 | 1.15× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,416.7 | 19,570.8 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 146.9 | 128.1 | 1.15× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 603,070.2 | 525,751.4 | 1.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,036.5 | 13,089.5 | 1.15× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,182,433.2 | 1,027,129.0 | 1.15× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 19,417.3 | 16,826.4 | 1.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,058.4 | 917.0 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,029.0 | 14,749.9 | 1.15× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,237.1 | 13,183.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,391.5 | 20,208.5 | 1.16× faster |
| Array method: tolist | 3 elements | 131.3 | 113.3 | 1.16× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,172.1 | 12,221.4 | 1.16× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,284.5 | 13,171.1 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.2 | 125.8 | 1.16× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 905.5 | 779.1 | 1.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 363.6 | 312.8 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 26,369.0 | 22,654.0 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,529.9 | 11,623.0 | 1.16× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,062.2 | 12,065.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 23,591.0 | 20,241.0 | 1.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,554.1 | 11,616.8 | 1.17× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,491.7 | 2,990.7 | 1.17× faster |
| Array method: transpose | 1,024 elements | 244.6 | 209.5 | 1.17× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,208.4 | 12,153.0 | 1.17× faster |
| Array method: transpose | 3 elements | 245.2 | 209.6 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 281.4 | 240.5 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 953.4 | 814.0 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,929.3 | 7,619.4 | 1.17× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,061.3 | 11,991.9 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,134.0 | 967.1 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,256.0 | 1,069.5 | 1.17× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,748.7 | 7,444.1 | 1.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,152.0 | 6,925.5 | 1.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,427.9 | 19,898.3 | 1.18× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,956.0 | 60,188.8 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 26,153.6 | 22,174.3 | 1.18× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,260.4 | 59,558.2 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,748.5 | 11,654.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 135.7 | 115.0 | 1.18× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,360.5 | 13,863.2 | 1.18× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,124.2 | 29,734.4 | 1.18× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,411.9 | 2,886.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 183.0 | 154.8 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,550.9 | 14,808.1 | 1.19× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,492.0 | 19,816.1 | 1.19× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,020.5 | 860.1 | 1.19× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,737.9 | 6,515.6 | 1.19× faster |
| Array method: reshape | 1,024 elements | 207.4 | 174.6 | 1.19× faster |
| take | 1,024 elements | 2,342.2 | 1,970.2 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,876.1 | 11,656.5 | 1.19× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,014.5 | 8,410.1 | 1.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,650.5 | 19,856.8 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 964.9 | 807.9 | 1.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,104.3 | 61,114.4 | 1.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 26,225.7 | 21,911.0 | 1.20× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,279.3 | 19,444.1 | 1.20× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,189.8 | 16,863.1 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,815.5 | 14,036.4 | 1.20× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,889.3 | 9,065.5 | 1.20× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 549,987.6 | 457,236.6 | 1.20× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,290.7 | 8,554.3 | 1.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,100.9 | 8,380.6 | 1.21× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,881.4 | 6,537.7 | 1.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,916.6 | 14,032.5 | 1.21× faster |
| exp | 1,024 elements | 6,064.7 | 5,024.7 | 1.21× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,101.9 | 14,168.0 | 1.21× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,298.6 | 8,522.8 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,018.9 | 843.0 | 1.21× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,056.8 | 6,665.2 | 1.21× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 19,888.0 | 16,439.3 | 1.21× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,122.2 | 14,141.9 | 1.21× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,626.6 | 19,507.3 | 1.21× faster |
| Array method: tobytes | 3 elements | 108.5 | 89.5 | 1.21× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,225.1 | 8,421.5 | 1.21× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 547,869.4 | 451,031.2 | 1.21× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,362,808.4 | 1,121,553.8 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,352.7 | 60,341.3 | 1.22× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,342.1 | 8,507.3 | 1.22× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,309.2 | 2,720.8 | 1.22× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,912.7 | 6,503.8 | 1.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,054.3 | 9,905.1 | 1.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,061.0 | 9,906.7 | 1.22× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,953.6 | 47,501.3 | 1.22× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,713.5 | 28,386.4 | 1.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,321.6 | 8,426.4 | 1.22× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,347,345.6 | 1,099,862.4 | 1.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 35,506.9 | 28,962.9 | 1.23× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,209.9 | 9,959.5 | 1.23× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 556,286.6 | 453,730.2 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,308.8 | 1,879.1 | 1.23× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,307.3 | 1,876.2 | 1.23× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,679.0 | 20,061.7 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,490.3 | 2,837.2 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,473.9 | 8,505.2 | 1.23× faster |
| Arguments: identity dtype | 512 × 512, int64 | 46,235.7 | 37,415.1 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,713.5 | 3,001.7 | 1.24× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,584.5 | 1,279.8 | 1.24× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,110.2 | 1,704.3 | 1.24× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,479.7 | 11,693.5 | 1.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,051.5 | 849.0 | 1.24× faster |
| mean: empty rows | 10,000 elements | 14,803.9 | 11,944.6 | 1.24× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,969.4 | 46,703.0 | 1.24× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 442.9 | 356.8 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,364.4 | 9,952.6 | 1.24× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 694.4 | 558.8 | 1.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,124.2 | 9,750.9 | 1.24× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 210,865.3 | 169,563.0 | 1.24× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,548.8 | 2,047.2 | 1.25× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,370.0 | 1,902.4 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,178.9 | 2,551.4 | 1.25× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 743.3 | 595.2 | 1.25× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,760.4 | 10,207.5 | 1.25× faster |
| Arguments: bincount minlength | 512 elements | 935.1 | 747.9 | 1.25× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 738.5 | 590.4 | 1.25× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 212,969.0 | 170,203.7 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 905.5 | 721.5 | 1.25× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,767.0 | 11,737.5 | 1.26× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,647.1 | 11,627.0 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,215.0 | 1,758.0 | 1.26× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 755.4 | 599.2 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,022.5 | 810.9 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,263.8 | 2,586.8 | 1.26× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 754.3 | 597.7 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 980.1 | 776.0 | 1.26× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,688.6 | 6,085.7 | 1.26× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,430.4 | 6,671.5 | 1.26× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 213,091.3 | 168,373.3 | 1.27× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,836.6 | 11,714.3 | 1.27× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,287.7 | 2,592.2 | 1.27× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,324.7 | 1,832.8 | 1.27× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,967.4 | 11,799.2 | 1.27× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 573,379.0 | 452,007.0 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 773.0 | 608.8 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,241.8 | 52,164.9 | 1.27× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,666.1 | 6,034.8 | 1.27× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,777.4 | 6,121.9 | 1.27× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 214,007.7 | 168,436.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,529.3 | 8,282.8 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,650.7 | 8,369.5 | 1.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,463.4 | 29,433.0 | 1.27× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,825.3 | 6,146.3 | 1.27× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,339.0 | 1,834.4 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,171.6 | 2,486.6 | 1.28× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,517.9 | 6,671.0 | 1.28× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,356.9 | 1,844.3 | 1.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,510.2 | 8,224.4 | 1.28× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,683.4 | 11,473.9 | 1.28× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,710.1 | 11,487.6 | 1.28× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,677.1 | 8,308.5 | 1.29× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 590.5 | 459.2 | 1.29× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,410.1 | 15,855.9 | 1.29× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,700.5 | 8,308.5 | 1.29× faster |
| Arguments: ravel multi index modes | 8 elements | 999.8 | 774.8 | 1.29× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,891.6 | 44,840.0 | 1.29× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,881.0 | 44,782.3 | 1.29× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,122.0 | 10,117.8 | 1.30× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,876.6 | 11,470.5 | 1.30× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,798.5 | 8,325.9 | 1.30× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,946.0 | 11,517.5 | 1.30× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,711.2 | 8,251.9 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,112.5 | 9,329.5 | 1.30× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,856.4 | 11,410.4 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,983.0 | 6,897.5 | 1.30× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,989.3 | 11,504.5 | 1.30× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,349.1 | 5,639.6 | 1.30× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,795.2 | 8,278.4 | 1.30× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 15,007.6 | 11,482.7 | 1.31× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,672.6 | 8,925.6 | 1.31× faster |
| Contour: minimum identical | 4,096 elements | 1,640.0 | 1,251.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,366.0 | 52,793.3 | 1.31× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 548,076.6 | 416,993.8 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,107.9 | 53,337.0 | 1.31× faster |
| integer pow | 1,024 elements, int64 | 2,404.9 | 1,829.0 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,320.9 | 9,357.6 | 1.32× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,327.6 | 10,865.4 | 1.32× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,896.4 | 52,999.6 | 1.32× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,277.7 | 10,823.5 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,378.4 | 2,560.6 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,969.0 | 53,027.0 | 1.32× faster |
| integer power | 1,024 elements, int64 | 2,417.6 | 1,830.8 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,904.3 | 2,954.5 | 1.32× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,029.9 | 779.3 | 1.32× faster |
| Contour: minimum identical | 2,048 elements | 912.3 | 690.1 | 1.32× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 11,001.5 | 8,320.3 | 1.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,016.0 | 1,524.0 | 1.32× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,277.3 | 2,475.4 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,085.3 | 9,864.4 | 1.33× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,294.5 | 9,263.6 | 1.33× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,950.2 | 8,249.4 | 1.33× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,988.9 | 9,025.3 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 692.5 | 521.2 | 1.33× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,675.7 | 5,024.0 | 1.33× faster |
| in-place power | 1,024 elements | 874.5 | 658.0 | 1.33× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,332.4 | 7,020.2 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,205.2 | 6,163.5 | 1.33× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 547,758.6 | 411,284.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.5 | 124.2 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,053.7 | 6,041.6 | 1.33× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 69,287.2 | 51,922.8 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,484.9 | 2,606.8 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,173.6 | 9,850.1 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,605.2 | 7,924.9 | 1.34× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,624.8 | 7,191.4 | 1.34× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 50,592.5 | 37,738.0 | 1.34× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 554,009.4 | 411,998.2 | 1.34× faster |
| Arguments: empty dtype | 8 × 3, int64 | 271.3 | 201.5 | 1.35× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,592.4 | 7,849.3 | 1.35× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,865.8 | 52,471.2 | 1.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,556.4 | 7,816.2 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,256.7 | 6,844.1 | 1.35× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,198.4 | 9,007.5 | 1.35× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 74,403.4 | 54,827.3 | 1.36× faster |
| hypot | 1,024 elements | 9,214.3 | 6,783.1 | 1.36× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,480.0 | 54,819.7 | 1.36× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,538.8 | 9,222.6 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,468.3 | 6,955.6 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,090.6 | 52,223.7 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,051.5 | 2,241.3 | 1.36× faster |
| integer operator.power | 1,024 elements, int64 | 2,477.7 | 1,817.8 | 1.36× faster |
| Array method: ravel | 3 elements | 140.8 | 103.2 | 1.36× faster |
| Array method: ravel | 1,024 elements | 140.7 | 103.1 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 151.3 | 110.9 | 1.36× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,752.5 | 10,068.9 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,220.1 | 6,746.4 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,164.2 | 1,582.4 | 1.37× faster |
| Array method: reshape | 3 elements | 207.2 | 151.5 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 74,917.3 | 54,750.0 | 1.37× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,055.3 | 10,257.8 | 1.37× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,715.5 | 4,899.9 | 1.37× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,079.0 | 786.2 | 1.37× faster |
| sqrt | 1,024 elements | 1,218.8 | 886.8 | 1.37× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 555,345.4 | 403,978.2 | 1.37× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,624.5 | 7,726.6 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,312.2 | 3,862.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,350.0 | 54,043.3 | 1.38× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,507.8 | 6,906.8 | 1.38× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 278.5 | 202.2 | 1.38× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,116.1 | 1,536.3 | 1.38× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,927.3 | 7,204.0 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,367.9 | 1,718.2 | 1.38× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,356.7 | 982.3 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,168.7 | 2,290.8 | 1.38× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,920.1 | 7,167.7 | 1.38× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 993.3 | 716.9 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,346.4 | 3,842.3 | 1.39× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,649.5 | 7,644.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 72,197.7 | 51,756.3 | 1.39× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,464.7 | 1,766.7 | 1.40× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 71,988.4 | 51,568.7 | 1.40× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,872.6 | 7,783.0 | 1.40× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,658.2 | 4,757.8 | 1.40× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,149.7 | 1,535.5 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,614.3 | 7,572.2 | 1.40× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,146.3 | 25,778.0 | 1.40× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,042.9 | 743.2 | 1.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,169.6 | 2,967.1 | 1.41× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,534.7 | 8,207.4 | 1.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,712.7 | 7,620.8 | 1.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,520.6 | 7,481.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,068.3 | 2,888.9 | 1.41× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 35,822.3 | 25,373.3 | 1.41× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,892.7 | 7,711.5 | 1.41× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 69,681.0 | 49,201.0 | 1.42× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,564.0 | 8,164.3 | 1.42× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 70,405.7 | 49,702.4 | 1.42× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,341.4 | 2,357.2 | 1.42× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 446.7 | 314.8 | 1.42× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,022.6 | 719.9 | 1.42× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 541.2 | 380.7 | 1.42× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 838.5 | 589.6 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,753.8 | 1,229.1 | 1.43× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,544.3 | 2,479.9 | 1.43× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,028.0 | 718.5 | 1.43× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,027.0 | 717.3 | 1.43× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,048.9 | 731.0 | 1.43× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,490.8 | 3,826.0 | 1.44× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,386.6 | 10,701.2 | 1.44× faster |
| float64 | scalar 3 | 132.2 | 91.9 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,124.5 | 6,329.7 | 1.44× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 554.1 | 384.0 | 1.44× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 847.6 | 587.3 | 1.44× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,491.1 | 2,418.6 | 1.44× faster |
| float64 | scalar 1,024 | 133.3 | 92.3 | 1.44× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 874.7 | 604.5 | 1.45× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 673.6 | 465.5 | 1.45× faster |
| Array method: astype | 1,024 elements | 834.6 | 576.7 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 349.4 | 241.3 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,840.0 | 1,955.4 | 1.45× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.2 | 996.7 | 1.46× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,496.6 | 10,638.9 | 1.46× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 859,217.0 | 589,580.4 | 1.46× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,030.5 | 706.6 | 1.46× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 385,537.8 | 264,313.8 | 1.46× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,405.0 | 3,704.5 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 538.4 | 369.0 | 1.46× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,056.0 | 723.5 | 1.46× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,611.4 | 5,899.0 | 1.46× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,028.0 | 703.9 | 1.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 132,962.4 | 90,987.4 | 1.46× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,402.0 | 4,380.0 | 1.46× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 526.5 | 359.9 | 1.46× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,074.0 | 8,936.8 | 1.46× faster |
| fmin | 1,024 elements | 816.1 | 557.3 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,283.9 | 876.7 | 1.46× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 681.2 | 464.4 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,289.1 | 6,330.9 | 1.47× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,627.2 | 5,878.0 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 8,971.6 | 6,110.9 | 1.47× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,012.9 | 4,086.8 | 1.47× faster |
| where(condition): 1d | 8 elements | 376.3 | 255.8 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,538.4 | 1,044.9 | 1.47× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,083.3 | 8,881.3 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,175.1 | 6,226.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,922.5 | 1,981.1 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,229.8 | 6,249.6 | 1.48× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 595.0 | 402.8 | 1.48× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 627.8 | 424.7 | 1.48× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,046.3 | 707.6 | 1.48× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 498.2 | 335.8 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,189.1 | 2,821.8 | 1.48× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,038.0 | 1,371.3 | 1.49× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 15,045.3 | 10,089.7 | 1.49× faster |
| sqrt out **Below 2.0×** | 512 elements | 811.4 | 543.1 | 1.49× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,127.6 | 6,108.0 | 1.49× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,180.4 | 13,496.0 | 1.50× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,214.9 | 5,490.5 | 1.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,615.8 | 104,611.3 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,646.0 | 1,099.4 | 1.50× faster |
| fmin.different | 1,024 elements | 783.8 | 523.4 | 1.50× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,446.6 | 11,643.4 | 1.50× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,493.1 | 70,389.4 | 1.50× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 514.3 | 342.8 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,453.1 | 5,629.1 | 1.50× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 880.7 | 586.3 | 1.50× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 512.1 | 340.8 | 1.50× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 877.5 | 583.7 | 1.50× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,467.0 | 975.4 | 1.50× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,405.3 | 103,951.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,204.5 | 6,114.0 | 1.51× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,508.3 | 5,648.4 | 1.51× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,516.1 | 5,653.0 | 1.51× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,918.7 | 4,592.4 | 1.51× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,976.9 | 12,584.7 | 1.51× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,128.7 | 13,342.0 | 1.51× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,525.6 | 11,614.1 | 1.51× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 823.7 | 545.5 | 1.51× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,956.0 | 12,550.0 | 1.51× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 825.1 | 545.7 | 1.51× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 334.8 | 221.4 | 1.51× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,438.5 | 951.0 | 1.51× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 644.5 | 425.8 | 1.51× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 842.4 | 556.4 | 1.51× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,662.4 | 3,079.4 | 1.51× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 35,838.4 | 23,669.6 | 1.51× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,241.8 | 13,368.5 | 1.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,335.2 | 5,503.7 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,391.5 | 6,196.2 | 1.52× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,609.4 | 70,983.4 | 1.52× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,283,370.0 | 6,782,020.6 | 1.52× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,019.8 | 672.1 | 1.52× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 705.3 | 464.6 | 1.52× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,528.2 | 2,324.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,758.4 | 1,158.2 | 1.52× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 841.8 | 554.1 | 1.52× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 520.5 | 342.5 | 1.52× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,678.8 | 3,077.5 | 1.52× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 504.5 | 331.8 | 1.52× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,952.0 | 2,598.7 | 1.52× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 707.8 | 465.4 | 1.52× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 526.3 | 346.0 | 1.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,684.5 | 3,075.0 | 1.52× faster |
| Contour: bound column add | 1,000 × 2, float64 | 804.3 | 527.7 | 1.52× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,267.1 | 830.9 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 708.5 | 464.3 | 1.53× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,312.8 | 104,372.2 | 1.53× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,225.0 | 23,731.3 | 1.53× faster |
| signbit | 1,024 elements | 575.6 | 376.8 | 1.53× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 845.7 | 553.6 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,770.5 | 1,158.4 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,473.1 | 963.5 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 711.7 | 465.1 | 1.53× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 879.0 | 574.3 | 1.53× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 847.0 | 553.3 | 1.53× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 675.2 | 440.9 | 1.53× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,032.9 | 674.1 | 1.53× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,418.4 | 924.6 | 1.53× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,737.1 | 3,086.6 | 1.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,339.7 | 2,825.2 | 1.54× faster |
| Arguments: unique equal nan | 512 elements | 12,161.5 | 7,915.0 | 1.54× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 682.5 | 444.1 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 714.4 | 464.6 | 1.54× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,108.9 | 7,873.3 | 1.54× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,070.4 | 695.0 | 1.54× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 13,942.2 | 9,050.2 | 1.54× faster |
| arange: bool | 1 elements | 326.0 | 211.5 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 716.4 | 464.9 | 1.54× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 786.5 | 510.4 | 1.54× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 853.1 | 553.4 | 1.54× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 818.0 | 530.6 | 1.54× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,477.9 | 2,903.4 | 1.54× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,424.3 | 923.5 | 1.54× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,287.3 | 9,230.6 | 1.55× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 492.6 | 318.2 | 1.55× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,077.5 | 695.9 | 1.55× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,747.6 | 4,357.3 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,383.8 | 7,994.3 | 1.55× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,391.0 | 897.6 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,416.5 | 913.5 | 1.55× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 685.4 | 441.7 | 1.55× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 690.3 | 444.7 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,218.4 | 7,861.4 | 1.55× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,023.1 | 2,588.1 | 1.55× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,843.1 | 3,111.3 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 672.5 | 431.4 | 1.56× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,071.7 | 12,872.0 | 1.56× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,025.6 | 12,841.9 | 1.56× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 873.5 | 559.7 | 1.56× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,529.2 | 979.6 | 1.56× faster |
| divide | 1,024 elements | 1,002.9 | 642.1 | 1.56× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 661.1 | 423.2 | 1.56× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,518.2 | 971.1 | 1.56× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,477.7 | 7,980.0 | 1.56× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 898.5 | 574.1 | 1.56× faster |
| true divide | 1,024 elements | 1,005.9 | 642.6 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,277.4 | 815.5 | 1.57× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,735.4 | 52,792.9 | 1.57× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 766.3 | 487.9 | 1.57× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 765.4 | 487.0 | 1.57× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,885.7 | 3,107.5 | 1.57× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 732.4 | 465.6 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 845.7 | 537.7 | 1.57× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,896.5 | 3,109.8 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 911.6 | 577.3 | 1.58× faster |
| arange: bool | 2 elements | 335.4 | 212.3 | 1.58× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.0 | 468.3 | 1.58× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,755.8 | 1,110.7 | 1.58× faster |
| iterable | 1,024 elements | 132.8 | 84.0 | 1.58× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,672.3 | 3,587.0 | 1.58× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 931.0 | 588.6 | 1.58× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 861.7 | 544.7 | 1.58× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 698.1 | 441.3 | 1.58× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 360,971.2 | 228,093.2 | 1.58× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 361,122.1 | 228,169.0 | 1.58× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 843.1 | 532.0 | 1.58× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.6 | 465.1 | 1.59× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,193,592.6 | 3,274,302.2 | 1.59× faster |
| integer pow | 3 elements, int64 | 389.9 | 245.8 | 1.59× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 803.3 | 506.2 | 1.59× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 737.7 | 464.8 | 1.59× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 897.0 | 565.0 | 1.59× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 739.7 | 465.7 | 1.59× faster |
| Arguments: empty dtype | 512 × 3, int64 | 332.6 | 209.3 | 1.59× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,902.0 | 3,081.5 | 1.59× faster |
| integer power | 3 elements, int64 | 391.3 | 245.9 | 1.59× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,099.8 | 3,832.6 | 1.59× faster |
| arange: integer step float dtype | 576 elements | 877.6 | 551.1 | 1.59× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 21,504.4 | 13,480.6 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,823.7 | 8,664.9 | 1.60× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,954.3 | 1,225.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,045.7 | 1,909.0 | 1.60× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,194.1 | 4,505.7 | 1.60× faster |
| iterable | 3 elements | 133.5 | 83.6 | 1.60× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 745.5 | 466.2 | 1.60× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 898.4 | 561.0 | 1.60× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,562.4 | 4,097.3 | 1.60× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,309.4 | 7,060.7 | 1.60× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 821.8 | 512.9 | 1.60× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,075.4 | 233,443.9 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,907.4 | 8,678.7 | 1.60× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,735.5 | 3,577.8 | 1.60× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,246.3 | 4,519.3 | 1.60× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,524.2 | 4,066.8 | 1.60× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,646.8 | 5,382.2 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,899,832.0 | 6,779,338.0 | 1.61× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,317.4 | 7,029.7 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,397.1 | 867.2 | 1.61× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 6,220.4 | 3,858.7 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,749.6 | 3,566.2 | 1.61× faster |
| zeros | 1,024 elements | 305.6 | 189.5 | 1.61× faster |
| determinant | 32 × 32 | 9,859.5 | 6,113.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,258.0 | 8,836.4 | 1.61× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 375,692.7 | 232,794.6 | 1.61× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,172.0 | 3,823.5 | 1.61× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 857.8 | 531.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,027.0 | 8,686.7 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,512.2 | 936.3 | 1.62× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 878.0 | 543.5 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,165.5 | 1,957.6 | 1.62× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 646.5 | 399.4 | 1.62× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,803.9 | 3,575.1 | 1.62× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,868.7 | 5,455.9 | 1.63× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,772.2 | 5,396.2 | 1.63× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 837.6 | 515.0 | 1.63× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,767.9 | 5,386.6 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 396.6 | 243.5 | 1.63× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,942.3 | 45,388.7 | 1.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,751.1 | 104,577.8 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,964.4 | 91,828.3 | 1.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,213.7 | 3,802.4 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,903.3 | 8,504.9 | 1.63× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 821.7 | 502.6 | 1.63× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,829.0 | 5,399.5 | 1.64× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,326.8 | 2,034.0 | 1.64× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,666.8 | 5,298.1 | 1.64× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,632.5 | 5,273.2 | 1.64× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,492.4 | 911.6 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,468.5 | 897.0 | 1.64× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,806.7 | 5,379.3 | 1.64× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 766.9 | 468.4 | 1.64× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,645.3 | 5,277.4 | 1.64× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,557.2 | 3,392.0 | 1.64× faster |
| linalg.det | 32 × 32 | 10,018.9 | 6,114.4 | 1.64× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,930.3 | 5,445.9 | 1.64× faster |
| isfinite | 3 elements | 393.6 | 239.8 | 1.64× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 888.5 | 541.2 | 1.64× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,959.7 | 1,193.4 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 148,181.3 | 90,226.0 | 1.64× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 167,313.0 | 101,836.6 | 1.64× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,348.5 | 3,862.2 | 1.64× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,311.1 | 3,229.7 | 1.64× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 611.7 | 371.8 | 1.65× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 533.2 | 324.0 | 1.65× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 686.7 | 417.1 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,020.1 | 8,516.1 | 1.65× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,624.8 | 5,237.0 | 1.65× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 166,083.6 | 100,774.3 | 1.65× faster |
| power | 3 elements | 435.1 | 264.0 | 1.65× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,957.9 | 1,187.3 | 1.65× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,668.3 | 5,254.0 | 1.65× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 689.4 | 417.8 | 1.65× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,416.5 | 858.0 | 1.65× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,667.1 | 5,247.8 | 1.65× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 687.0 | 415.9 | 1.65× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,135.7 | 6,135.0 | 1.65× faster |
| arcsinh | 3 elements | 417.1 | 252.4 | 1.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 373,428.4 | 225,955.1 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,234.3 | 8,612.3 | 1.65× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,424,762.6 | 3,280,991.8 | 1.65× faster |
| pow | 3 elements | 436.2 | 263.7 | 1.65× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,911.4 | 2,967.5 | 1.66× faster |
| empty | 3 elements | 169.7 | 102.5 | 1.66× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,956.5 | 3,595.2 | 1.66× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,756.6 | 2,870.9 | 1.66× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 373,929.0 | 225,677.4 | 1.66× faster |
| Arguments: sort axis | 512 × 3, float64 | 28,901.7 | 17,438.3 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,081.8 | 8,491.4 | 1.66× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 860.6 | 518.4 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 149,493.7 | 89,965.7 | 1.66× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 727.8 | 437.6 | 1.66× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,729.9 | 5,247.3 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,890.0 | 90,087.7 | 1.66× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 722.4 | 434.0 | 1.66× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,084.0 | 5,456.6 | 1.66× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,688.7 | 5,218.5 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,485.5 | 3,894.6 | 1.67× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,431.9 | 3,861.8 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,414.5 | 849.0 | 1.67× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,752.1 | 5,249.5 | 1.67× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,967.3 | 3,578.9 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,116.0 | 6,664.0 | 1.67× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 839.8 | 503.3 | 1.67× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,159.9 | 1,293.8 | 1.67× faster |
| sinh | 3 elements | 412.4 | 246.9 | 1.67× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,052.0 | 5,418.9 | 1.67× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 662.0 | 396.3 | 1.67× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,960.9 | 3,566.7 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,370.3 | 89,330.4 | 1.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,484.8 | 52,914.9 | 1.67× faster |
| Arguments: argsort axis | 512 × 3, float64 | 26,352.9 | 15,758.0 | 1.67× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 817.8 | 488.8 | 1.67× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 719.7 | 430.1 | 1.67× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 782.1 | 467.3 | 1.67× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,072.7 | 6,015.6 | 1.67× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,055.1 | 5,406.2 | 1.67× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,473.5 | 3,265.9 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,600.8 | 3,938.1 | 1.68× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,980.9 | 3,567.7 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 148,604.6 | 88,552.7 | 1.68× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 806.3 | 480.4 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 715.0 | 425.9 | 1.68× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,498.7 | 3,274.8 | 1.68× faster |
| fmax | 1,024 elements | 836.9 | 498.3 | 1.68× faster |
| integer operator.power | 3 elements, int64 | 399.9 | 238.1 | 1.68× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 701.9 | 417.7 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 717.7 | 426.8 | 1.68× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 714.7 | 424.9 | 1.68× faster |
| squared length | 128 values, stepped bool | 281.8 | 167.5 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 598.3 | 355.2 | 1.68× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 717.0 | 425.6 | 1.68× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 671.2 | 398.2 | 1.69× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 703.0 | 417.0 | 1.69× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,107.5 | 5,402.6 | 1.69× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 541.4 | 321.1 | 1.69× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,918.5 | 3,509.8 | 1.69× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 702.2 | 416.4 | 1.69× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,207.7 | 6,642.3 | 1.69× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 337,338.4 | 199,920.8 | 1.69× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 948.9 | 562.0 | 1.69× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,018.6 | 603.2 | 1.69× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,944.5 | 3,519.7 | 1.69× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 529.0 | 313.1 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,043.4 | 1,207.0 | 1.69× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,166.4 | 5,414.3 | 1.69× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 548.3 | 323.7 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,975.6 | 88,520.0 | 1.69× faster |
| equal | 1,024 elements | 579.9 | 342.3 | 1.69× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 670.3 | 395.6 | 1.69× faster |
| less | 1,024 elements | 579.3 | 341.8 | 1.69× faster |
| arange: integer step | 10,000 elements | 3,373.1 | 1,989.7 | 1.70× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 166,897.7 | 98,447.6 | 1.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.7 | 317.7 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 151,951.3 | 89,616.0 | 1.70× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,298.1 | 1,944.2 | 1.70× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 761.8 | 449.0 | 1.70× faster |
| Arguments: bincount minlength | 8 elements | 439.0 | 258.7 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 744.3 | 438.5 | 1.70× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,984.9 | 5,290.3 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,690.3 | 101,084.3 | 1.70× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,348.1 | 1,970.7 | 1.70× faster |
| in-place power | 3 elements | 505.5 | 297.4 | 1.70× faster |
| integer less | 1,024 elements, int64 | 682.1 | 401.2 | 1.70× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,234.2 | 725.2 | 1.70× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,750.4 | 5,728.3 | 1.70× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,480.3 | 3,219.1 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,416.5 | 832.0 | 1.70× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,911.3 | 5,232.6 | 1.70× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 334,755.0 | 196,494.8 | 1.70× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 155,949.3 | 91,491.5 | 1.70× faster |
| Contour: isfinite all | 16,384 elements | 4,762.8 | 2,794.2 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,959,364.4 | 6,429,294.6 | 1.70× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 759.7 | 445.6 | 1.70× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,977.0 | 5,265.2 | 1.70× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 167,806.5 | 98,385.8 | 1.71× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,755.3 | 5,719.3 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,418,888.8 | 3,171,599.2 | 1.71× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 764.9 | 447.7 | 1.71× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 710.3 | 415.6 | 1.71× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 770.0 | 450.5 | 1.71× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,089.0 | 3,560.6 | 1.71× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,155.3 | 3,599.4 | 1.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 53,006.6 | 30,985.8 | 1.71× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 873.8 | 510.6 | 1.71× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,047.3 | 4,699.7 | 1.71× faster |
| expm1 | 3 elements | 390.9 | 228.2 | 1.71× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 759.9 | 443.1 | 1.71× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 759.0 | 442.5 | 1.72× faster |
| integer greater equal | 1,024 elements, int64 | 688.3 | 401.2 | 1.72× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 599.6 | 349.5 | 1.72× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,291.4 | 752.0 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,369.1 | 797.1 | 1.72× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 174,609.2 | 101,660.4 | 1.72× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,109.6 | 3,556.7 | 1.72× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 474.4 | 276.0 | 1.72× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 762.2 | 443.5 | 1.72× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 763.8 | 443.9 | 1.72× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 474.8 | 275.6 | 1.72× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,883.2 | 7,478.0 | 1.72× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,035.0 | 5,824.3 | 1.72× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 156,190.4 | 90,636.5 | 1.72× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 764.2 | 443.4 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 49,881.0 | 28,932.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 49,864.0 | 28,917.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,758.3 | 28,841.7 | 1.73× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,215.4 | 9,971.1 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,746.0 | 28,785.9 | 1.73× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,071.7 | 5,828.1 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,134.3 | 29,005.0 | 1.73× faster |
| Column-major output: add | 15 × 9, int64, transposed | 612.7 | 354.5 | 1.73× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,656.4 | 3,850.8 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,381.4 | 3,691.2 | 1.73× faster |
| arctan | 3 elements | 389.7 | 225.4 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,053.0 | 28,943.3 | 1.73× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 6,083.9 | 3,516.6 | 1.73× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 157,695.6 | 91,096.0 | 1.73× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,970.2 | 7,490.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 49,974.0 | 28,824.4 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 772.6 | 445.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,280.0 | 28,998.4 | 1.73× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,194.4 | 3,568.5 | 1.74× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,509.3 | 3,173.7 | 1.74× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,174.7 | 676.6 | 1.74× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 528.9 | 304.3 | 1.74× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,053.0 | 21,869.5 | 1.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,769.4 | 51,015.1 | 1.74× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 622.5 | 357.7 | 1.74× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,696.9 | 3,272.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,987.3 | 83,831.3 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,557.0 | 83,526.0 | 1.74× faster |
| sin out **Below 2.0×** | 8 elements | 452.8 | 259.8 | 1.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,131.3 | 21,872.4 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,532.0 | 83,461.3 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,635.0 | 83,493.3 | 1.74× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 561.6 | 322.0 | 1.74× faster |
| isclose | 128 × 128, strided int64, broadcast column | 74,575.3 | 42,747.4 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,801.0 | 83,573.7 | 1.74× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 712.0 | 408.1 | 1.74× faster |
| nonzero | 1,024 elements | 2,979.1 | 1,707.5 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,807.3 | 83,537.4 | 1.75× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 356,818.1 | 204,421.0 | 1.75× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,273.8 | 9,892.5 | 1.75× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 956.2 | 547.6 | 1.75× faster |
| maximum | 1,024 elements | 723.1 | 414.0 | 1.75× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,953.7 | 1,691.0 | 1.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 755.8 | 432.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 145,991.3 | 83,531.0 | 1.75× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,177.2 | 3,533.5 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,738.4 | 7,285.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,127.6 | 83,542.7 | 1.75× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,483.4 | 58,009.2 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,132.8 | 1,790.3 | 1.75× faster |
| nvarray | 3 elements | 183.8 | 105.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,759.6 | 28,427.6 | 1.75× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,055.2 | 7,454.1 | 1.75× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 150,191.4 | 85,713.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 49,871.0 | 28,457.6 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,825.0 | 28,397.7 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,250.7 | 28,622.6 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,216.3 | 28,594.6 | 1.76× faster |
| log1p | 3 elements | 397.5 | 226.3 | 1.76× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,661.4 | 7,204.3 | 1.76× faster |
| Column-major output: add | 16 × 8, int64, transposed | 664.1 | 377.8 | 1.76× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 651.3 | 370.2 | 1.76× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 767.4 | 435.9 | 1.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,037.8 | 4,565.0 | 1.76× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,491.3 | 2,550.8 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 49,929.4 | 28,346.4 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,030.0 | 28,371.0 | 1.76× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,712.7 | 7,207.8 | 1.76× faster |
| Column-major output: add | 16 × 8, float64, transposed | 538.9 | 305.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,139.7 | 28,423.3 | 1.76× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 155,403.0 | 88,033.7 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,058.6 | 1,166.0 | 1.77× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 719.2 | 407.3 | 1.77× faster |
| minimum | 1,024 elements | 728.9 | 412.5 | 1.77× faster |
| greater | 1,024 elements | 612.7 | 346.4 | 1.77× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 13,188.9 | 7,455.4 | 1.77× faster |
| arcsin | 3 elements | 388.5 | 219.5 | 1.77× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,355.7 | 765.6 | 1.77× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,489.8 | 2,535.3 | 1.77× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,952.7 | 7,313.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 19,852.3 | 11,195.1 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,195.4 | 11,367.3 | 1.78× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 12,965.3 | 7,295.6 | 1.78× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 13,276.3 | 7,467.1 | 1.78× faster |
| Column-major output: square | 16 × 8, float64, transposed | 604.7 | 340.1 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,786.7 | 11,116.0 | 1.78× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,702.1 | 3,202.8 | 1.78× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 323,384.0 | 181,567.5 | 1.78× faster |
| integer greater | 1,024 elements, int64 | 719.2 | 403.8 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,138.8 | 639.1 | 1.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,917.6 | 11,173.4 | 1.78× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 575.0 | 322.4 | 1.78× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,070.2 | 1,158.5 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,021.7 | 11,201.3 | 1.79× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,105.3 | 9,568.7 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,879.9 | 1,610.9 | 1.79× faster |
| Column-major output: add | 99 × 331, int64, transposed | 12,996.5 | 7,269.7 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,978.7 | 11,171.6 | 1.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,030.7 | 1,693.5 | 1.79× faster |
| not equal | 1,024 elements | 610.5 | 341.0 | 1.79× faster |
| Column-major output: square | 15 × 9, float64, transposed | 633.1 | 353.5 | 1.79× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 551,171.8 | 307,749.8 | 1.79× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 13,194.6 | 7,366.6 | 1.79× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 175,799.7 | 98,146.4 | 1.79× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,259.7 | 11,310.1 | 1.79× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 743.5 | 414.9 | 1.79× faster |
| integer less equal | 1,024 elements, int64 | 719.7 | 401.5 | 1.79× faster |
| less equal | 1,024 elements | 616.1 | 343.7 | 1.79× faster |
| log | 3 elements | 387.2 | 216.0 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,129.3 | 629.9 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,144.6 | 638.4 | 1.79× faster |
| log2 | 3 elements | 390.7 | 217.9 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,247.3 | 1,811.0 | 1.79× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 580.1 | 323.5 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,130.4 | 630.3 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,235.0 | 2,918.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,128.1 | 11,212.4 | 1.80× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 182,305.9 | 101,540.1 | 1.80× faster |
| exp | 3 elements | 387.3 | 215.7 | 1.80× faster |
| log10 | 3 elements | 410.0 | 228.1 | 1.80× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,032.1 | 7,246.2 | 1.80× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,135.0 | 83,998.7 | 1.80× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 565.3 | 314.2 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,388.4 | 3,547.8 | 1.80× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 765.4 | 424.6 | 1.80× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 157,826.9 | 87,553.1 | 1.80× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 556,298.6 | 308,521.0 | 1.80× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 581.3 | 322.1 | 1.80× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,913.8 | 3,830.4 | 1.80× faster |
| zeros | 3 elements | 186.1 | 103.0 | 1.81× faster |
| empty | 1,024 elements | 225.3 | 124.7 | 1.81× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,223.1 | 676.8 | 1.81× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 922.4 | 510.4 | 1.81× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 584.7 | 323.3 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 825.8 | 456.6 | 1.81× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 830.5 | 459.1 | 1.81× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 831.3 | 459.3 | 1.81× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,170.1 | 646.0 | 1.81× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,334.7 | 11,223.0 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 828.6 | 457.2 | 1.81× faster |
| size | 1,024 elements | 230.7 | 127.2 | 1.81× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,288.4 | 7,323.1 | 1.81× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,708.2 | 3,694.9 | 1.82× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 833.5 | 458.7 | 1.82× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,873.0 | 3,781.9 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 829.0 | 456.1 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 265.8 | 146.1 | 1.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,622.7 | 14,635.9 | 1.82× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,063.3 | 22,019.0 | 1.82× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,681.2 | 3,120.0 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 265,878.1 | 145,950.1 | 1.82× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,552.4 | 3,594.5 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,723.5 | 10,818.1 | 1.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,196.4 | 22,041.6 | 1.82× faster |
| integer operator.less equal | 1,024 elements, int64 | 719.5 | 394.2 | 1.83× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 672.9 | 368.6 | 1.83× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,933.7 | 5,440.8 | 1.83× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 180,059.9 | 98,605.3 | 1.83× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,738.4 | 2,594.5 | 1.83× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,300.8 | 11,114.0 | 1.83× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 562,663.6 | 307,982.6 | 1.83× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,863.8 | 7,040.5 | 1.83× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,336.1 | 49,421.1 | 1.83× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,338.4 | 7,293.3 | 1.83× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 13,550.3 | 7,408.4 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 267,529.3 | 146,233.9 | 1.83× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 145,738.7 | 79,659.4 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 499.6 | 272.9 | 1.83× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,422.1 | 3,508.3 | 1.83× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 569,236.2 | 310,940.4 | 1.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,103.4 | 6,606.6 | 1.83× faster |
| Column-major output: add | 99 × 331, float64, transposed | 13,512.2 | 7,373.6 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,190.7 | 7,196.5 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,827.2 | 10,817.1 | 1.83× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,760.9 | 2,597.2 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 835.8 | 455.9 | 1.83× faster |
| greater equal | 1,024 elements | 633.5 | 345.3 | 1.83× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,515.1 | 1,370.8 | 1.83× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 842.8 | 459.3 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 854.6 | 465.5 | 1.84× faster |
| Column-major output: add | 15 × 9, float64, transposed | 749.0 | 407.8 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,899.0 | 10,827.9 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,154.3 | 10,965.9 | 1.84× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,954.9 | 5,415.6 | 1.84× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 732.9 | 398.6 | 1.84× faster |
| where(condition): 2d | 512 × 2 | 5,578.9 | 3,033.0 | 1.84× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,906.1 | 5,383.1 | 1.84× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,038.8 | 7,077.9 | 1.84× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 740.8 | 401.8 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,786.0 | 10,729.2 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 755.3 | 409.6 | 1.84× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 761.5 | 412.7 | 1.85× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.8 | 209.6 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 742.6 | 402.3 | 1.85× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 721.3 | 390.7 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,355.0 | 2,899.5 | 1.85× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 525.8 | 284.6 | 1.85× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 847.3 | 458.5 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,160.0 | 10,903.9 | 1.85× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,925.4 | 5,368.2 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,360.1 | 3,439.6 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,095.3 | 592.2 | 1.85× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,405.1 | 6,705.1 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 738.8 | 399.3 | 1.85× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 737.5 | 398.6 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,957.3 | 9,702.8 | 1.85× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 848.8 | 458.3 | 1.85× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 339.8 | 183.4 | 1.85× faster |
| integer equal | 1,024 elements, int64 | 633.1 | 341.7 | 1.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,225.4 | 2,820.2 | 1.85× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,165.3 | 2,787.3 | 1.85× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,292.1 | 143,692.2 | 1.85× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 335,709.0 | 181,066.7 | 1.85× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,155.6 | 2,780.7 | 1.85× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 522.9 | 282.0 | 1.85× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 577.8 | 311.6 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,946.0 | 10,751.6 | 1.86× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 267,190.8 | 144,012.7 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,946.2 | 10,748.9 | 1.86× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,933.0 | 3,733.3 | 1.86× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 644.8 | 347.1 | 1.86× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,393.1 | 749.9 | 1.86× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 600.1 | 322.9 | 1.86× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 637.0 | 342.7 | 1.86× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 551.5 | 296.5 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,437.5 | 2,922.7 | 1.86× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,018.0 | 5,381.0 | 1.86× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 586.6 | 315.0 | 1.86× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,447.0 | 6,682.9 | 1.86× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 531.5 | 285.3 | 1.86× faster |
| Array method: astype | 3 elements | 348.0 | 186.8 | 1.86× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 334,994.6 | 179,783.1 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 839.9 | 450.7 | 1.86× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,196.0 | 7,081.3 | 1.86× faster |
| squeeze | 1 × 16 × 64 | 315.0 | 169.0 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 643.9 | 345.3 | 1.86× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,659.7 | 4,106.8 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 334,238.9 | 178,991.8 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,385.3 | 3,952.3 | 1.87× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,126.6 | 5,418.4 | 1.87× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 440.9 | 235.8 | 1.87× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,038.0 | 5,365.4 | 1.87× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 592.9 | 316.8 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,367.2 | 3,402.0 | 1.87× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,736.6 | 3,598.7 | 1.87× faster |
| Array protocol: iter | 1,024 int64 elements | 27,001.1 | 14,418.5 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,601.1 | 2,990.9 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 841.7 | 449.2 | 1.87× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,303.9 | 3,363.6 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 344.3 | 183.7 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,215.6 | 7,040.5 | 1.88× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 638.1 | 339.8 | 1.88× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,150.0 | 5,404.5 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,213.7 | 7,035.5 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,346.5 | 716.8 | 1.88× faster |
| arctan2 | 3 elements | 415.5 | 221.2 | 1.88× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 574.1 | 305.5 | 1.88× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,216.8 | 2,776.0 | 1.88× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,996.7 | 2,125.8 | 1.88× faster |
| count nonzero | 3 elements | 273.3 | 145.4 | 1.88× faster |
| size | 3 elements | 226.5 | 120.4 | 1.88× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 554.1 | 294.4 | 1.88× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 754.2 | 400.7 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 342,269.5 | 181,772.9 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 753.4 | 400.0 | 1.88× faster |
| integer multiply | 1,024 elements, int64 | 755.8 | 401.0 | 1.88× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,203.4 | 7,005.1 | 1.88× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 752.1 | 398.9 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 911.9 | 483.6 | 1.89× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 609.3 | 323.1 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,703.0 | 4,084.3 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,348.8 | 3,895.8 | 1.89× faster |
| integer operator.less | 1,024 elements, int64 | 739.0 | 391.7 | 1.89× faster |
| nvarray | 1,024 elements | 331.5 | 175.7 | 1.89× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 335,558.5 | 177,797.8 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 341,538.7 | 180,880.1 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,156.1 | 612.2 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 835.1 | 442.2 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,116.1 | 590.6 | 1.89× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 753.3 | 398.3 | 1.89× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,259.0 | 7,006.4 | 1.89× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,000.1 | 2,112.3 | 1.89× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,021.6 | 1,595.5 | 1.89× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,214.3 | 195,911.5 | 1.89× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,384.5 | 7,059.4 | 1.90× faster |
| integer operator.greater equal | 1,024 elements, int64 | 745.0 | 392.7 | 1.90× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,018.5 | 5,280.5 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 519.3 | 273.6 | 1.90× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,989.3 | 2,100.3 | 1.90× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,226.7 | 1,171.9 | 1.90× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 316,629.2 | 166,615.4 | 1.90× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 185,485.8 | 97,492.4 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,509.8 | 3,946.9 | 1.90× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 315,121.5 | 165,577.4 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 509.7 | 267.7 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,509.0 | 3,944.2 | 1.90× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 184,437.7 | 96,842.8 | 1.90× faster |
| integer operator.greater | 1,024 elements, int64 | 743.0 | 390.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,363.0 | 2,815.1 | 1.91× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,237.8 | 2,749.0 | 1.91× faster |
| arange: integer step | 576 elements | 653.6 | 342.8 | 1.91× faster |
| Contour: isfinite all | 10,000 elements | 3,328.7 | 1,745.6 | 1.91× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 316,353.6 | 165,856.2 | 1.91× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,035.4 | 2,115.5 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,449.5 | 3,904.2 | 1.91× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,842.7 | 2,013.3 | 1.91× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 315,075.7 | 165,016.6 | 1.91× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,070.4 | 1,083.4 | 1.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,401.0 | 2,826.1 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,545.3 | 2,898.1 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,613.7 | 3,977.6 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,453.1 | 3,893.6 | 1.91× faster |
| in-place true divide | 1,024 elements | 1,728.1 | 902.6 | 1.91× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 265,596.4 | 138,698.3 | 1.91× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,654.3 | 3,996.3 | 1.92× faster |
| frombuffer.writable | 3 elements | 266.2 | 139.0 | 1.92× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,909.1 | 136,187.8 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 492.4 | 256.9 | 1.92× faster |
| Column-major output: less | 15 × 9, float64, transposed | 608.3 | 317.3 | 1.92× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 676,336.0 | 352,777.0 | 1.92× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,171.3 | 5,298.6 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 509.1 | 265.0 | 1.92× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,946.0 | 135,786.9 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,610.1 | 3,959.3 | 1.92× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,327.1 | 3,808.7 | 1.92× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,222.9 | 3,751.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,513.1 | 3,898.2 | 1.93× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,057.2 | 12,998.7 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,393.7 | 722.7 | 1.93× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,565.9 | 3,404.3 | 1.93× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,552.1 | 3,396.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,348.4 | 2,772.5 | 1.93× faster |
| Column-major output: less | 16 × 8, float64, transposed | 569.3 | 295.1 | 1.93× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 717.6 | 371.9 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,671.8 | 3,975.0 | 1.93× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,246.6 | 3,234.4 | 1.93× faster |
| unravel index | 3 elements | 786.9 | 407.4 | 1.93× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,156.2 | 13,013.9 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,556.7 | 3,905.1 | 1.94× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,170.5 | 3,704.6 | 1.94× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,857.8 | 4,058.8 | 1.94× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.9 | 2,112.4 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,663.4 | 3,954.6 | 1.94× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 610.5 | 314.8 | 1.94× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,216.1 | 3,204.2 | 1.94× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 501.6 | 258.5 | 1.94× faster |
| integer operator.equal | 1,024 elements, int64 | 642.6 | 331.1 | 1.94× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,068.2 | 2,096.0 | 1.94× faster |
| tan | 3 elements | 354.1 | 182.4 | 1.94× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 723.3 | 372.3 | 1.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 520.5 | 267.6 | 1.95× faster |
| ravel multi index | 1,024 elements | 5,891.3 | 3,028.5 | 1.95× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 520.4 | 267.3 | 1.95× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 642.5 | 330.0 | 1.95× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 450.4 | 231.2 | 1.95× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,613.5 | 9,554.9 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,613.6 | 3,907.7 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,786.5 | 3,996.5 | 1.95× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 632.4 | 324.5 | 1.95× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,042.3 | 65,179.3 | 1.95× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,162.2 | 1,622.3 | 1.95× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 301,420.4 | 154,623.5 | 1.95× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 456.1 | 233.9 | 1.95× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 594.3 | 304.4 | 1.95× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 305,524.6 | 156,449.8 | 1.95× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,292.3 | 10,388.4 | 1.95× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 654.5 | 335.0 | 1.95× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 728.3 | 372.5 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 126,711.7 | 64,812.4 | 1.96× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 622.1 | 318.2 | 1.96× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,241.8 | 634.9 | 1.96× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 490.9 | 250.9 | 1.96× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 623.0 | 318.3 | 1.96× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,217.4 | 3,174.3 | 1.96× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 786.6 | 401.2 | 1.96× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 680,505.0 | 346,956.6 | 1.96× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,822.2 | 155,347.2 | 1.96× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,113,232.0 | 1,076,496.8 | 1.96× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,861.3 | 6,037.1 | 1.96× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,010.5 | 12,727.0 | 1.97× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 655.7 | 333.7 | 1.97× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,164.9 | 1,609.6 | 1.97× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,095.0 | 64,545.7 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,456.9 | 2,770.3 | 1.97× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 761.3 | 386.3 | 1.97× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,740.6 | 155,601.2 | 1.97× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 630.1 | 319.3 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,870.4 | 2,466.8 | 1.97× faster |
| bincount | 3 elements | 383.3 | 194.1 | 1.97× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,570.0 | 154,657.2 | 1.98× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,159.7 | 12,725.1 | 1.98× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,904.0 | 3,491.5 | 1.98× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,243.8 | 10,237.8 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,864.0 | 2,458.8 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 583.9 | 295.1 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 480.3 | 242.7 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 525.0 | 265.2 | 1.98× faster |
| arange: float stop | 576 elements | 889.6 | 449.3 | 1.98× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,725.1 | 3,395.7 | 1.98× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,542.3 | 64,870.0 | 1.98× faster |
| integer not equal | 1,024 elements, int64 | 674.1 | 340.1 | 1.98× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,561.5 | 4,311.6 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,407.1 | 2,718.6 | 1.99× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,925.6 | 967.7 | 1.99× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,729.7 | 3,381.7 | 1.99× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,988.7 | 3,509.2 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,520.6 | 2,771.9 | 1.99× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 645.5 | 324.1 | 1.99× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 470.3 | 235.9 | 1.99× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 640.0 | 320.7 | 2.00× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,079.7 | 1,543.0 | 2.00× faster |
| minimum | 512 × 1, float64 | 642.1 | 321.3 | 2.00× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 608.6 | 304.5 | 2.00× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,924.3 | 959.9 | 2.00× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,929.6 | 962.1 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,139.7 | 568.2 | 2.01× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,418.5 | 707.0 | 2.01× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,234.2 | 10,078.6 | 2.01× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 567.1 | 282.4 | 2.01× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,122,527.0 | 1,055,277.2 | 2.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,724.6 | 2,845.9 | 2.01× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 716.1 | 355.8 | 2.01× faster |
| flatnonzero | 1,024 elements | 3,503.7 | 1,740.7 | 2.01× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 661.5 | 328.6 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 295,963.8 | 146,977.0 | 2.01× faster |
| frombuffer | 1,024 elements | 274.5 | 136.3 | 2.01× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 635.6 | 315.4 | 2.02× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,006.3 | 7,444.2 | 2.02× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 9,999.1 | 4,959.9 | 2.02× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 695.7 | 344.8 | 2.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,945.0 | 4,924.3 | 2.02× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 295,969.7 | 146,439.4 | 2.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,693.7 | 2,816.6 | 2.02× faster |
| square | 3 elements | 388.0 | 191.9 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 530.1 | 262.0 | 2.02× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 486.6 | 240.4 | 2.02× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 484.6 | 239.3 | 2.03× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 640.0 | 315.9 | 2.03× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 708.1 | 349.4 | 2.03× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 147,528.6 | 72,780.1 | 2.03× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,839.5 | 1,400.5 | 2.03× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 148,136.9 | 73,064.0 | 2.03× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,358.9 | 670.1 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 761.9 | 375.6 | 2.03× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,110.6 | 3,010.2 | 2.03× faster |
| concatenate | 1,024 elements | 1,107.1 | 545.4 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 761.1 | 374.9 | 2.03× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,011.1 | 1,482.1 | 2.03× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,109.2 | 3,006.6 | 2.03× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 530.6 | 260.9 | 2.03× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 785,750.3 | 386,090.0 | 2.04× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 403.0 | 198.0 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,529.9 | 2,714.6 | 2.04× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 839.6 | 412.1 | 2.04× faster |
| Array method: copy | 3 elements | 242.9 | 119.2 | 2.04× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 453.1 | 221.9 | 2.04× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,056.7 | 1,496.1 | 2.04× faster |
| interp.periodic | 1,024 elements | 39,555.7 | 19,355.1 | 2.04× faster |
| fromiter | 3 elements | 604.9 | 296.0 | 2.04× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 634.8 | 310.5 | 2.04× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 786,321.3 | 384,534.7 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 659.6 | 322.6 | 2.04× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 578.4 | 282.5 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,308.1 | 2,592.1 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,583.8 | 2,726.2 | 2.05× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 628.8 | 307.0 | 2.05× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 452.0 | 220.4 | 2.05× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,247.2 | 1,095.1 | 2.05× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,033.7 | 4,888.8 | 2.05× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 659.5 | 321.2 | 2.05× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,458.7 | 2,657.5 | 2.05× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,375.2 | 6,024.7 | 2.05× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,962.3 | 954.8 | 2.06× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 626.2 | 304.7 | 2.06× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 9,846.9 | 4,788.7 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,451.0 | 2,162.3 | 2.06× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 582.1 | 282.8 | 2.06× faster |
| cos | 3 elements | 371.2 | 180.2 | 2.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 132,397.4 | 64,241.0 | 2.06× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,362.3 | 1,631.2 | 2.06× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 132,256.0 | 64,121.0 | 2.06× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,574.1 | 1,732.8 | 2.06× faster |
| where | 1,024 elements | 1,681.8 | 815.1 | 2.06× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,139.0 | 4,910.5 | 2.06× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,479.5 | 5,075.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,365.3 | 2,597.9 | 2.07× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,475.5 | 2,651.2 | 2.07× faster |
| Output reuse: assign int to bool | 10,000 elements | 675.8 | 326.6 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,831.8 | 6,200.2 | 2.07× faster |
| Contour: isfinite all | 4,096 elements | 1,926.5 | 930.1 | 2.07× faster |
| Array method: flatten | 3 elements | 247.1 | 119.2 | 2.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 702.2 | 338.7 | 2.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,471.8 | 3,120.8 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 761.0 | 366.7 | 2.08× faster |
| empty like | 3 elements | 290.0 | 139.7 | 2.08× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,488.4 | 6,014.0 | 2.08× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,268.7 | 4,944.8 | 2.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,032.6 | 1,941.8 | 2.08× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,379.7 | 4,997.2 | 2.08× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 586.1 | 282.0 | 2.08× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 555.7 | 267.2 | 2.08× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,083.8 | 1,963.1 | 2.08× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,394.4 | 4,996.4 | 2.08× faster |
| fmin | 3 elements | 452.8 | 217.6 | 2.08× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 552.1 | 265.3 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.4 | 1,980.9 | 2.08× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 491.5 | 236.1 | 2.08× faster |
| sin | 3 elements | 373.1 | 179.2 | 2.08× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 584.2 | 280.5 | 2.08× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 601.9 | 288.9 | 2.08× faster |
| ndim | 3 elements | 184.2 | 88.4 | 2.08× faster |
| around.decimals | 1,024 elements | 3,778.1 | 1,812.2 | 2.08× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,105.8 | 1,968.8 | 2.09× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 556.0 | 266.4 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 765.3 | 366.7 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.1 | 230.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,580.2 | 2,193.1 | 2.09× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,809.1 | 866.0 | 2.09× faster |
| ndim | 1,024 elements | 184.0 | 88.1 | 2.09× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 542.0 | 259.2 | 2.09× faster |
| Output reuse: divmod interleaved | 10,000 elements | 89,849.8 | 42,956.9 | 2.09× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 132,898.0 | 63,526.7 | 2.09× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,879.7 | 27,179.3 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.7 | 1,986.0 | 2.09× faster |
| array | 3 elements | 326.0 | 155.6 | 2.09× faster |
| arccos | 3 elements | 367.2 | 175.3 | 2.10× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 57,001.0 | 27,206.0 | 2.10× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,489.5 | 10,718.3 | 2.10× faster |
| copysign | 3 elements | 422.3 | 201.3 | 2.10× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,906.7 | 27,113.7 | 2.10× faster |
| fabs | 3 elements | 382.4 | 182.1 | 2.10× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,942.0 | 27,096.0 | 2.10× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,032.0 | 10,958.3 | 2.10× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,628.2 | 1,724.6 | 2.10× faster |
| round.decimals | 1,024 elements | 3,774.0 | 1,793.8 | 2.10× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 601.3 | 285.7 | 2.10× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,432.5 | 10,652.0 | 2.11× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,291.6 | 2,035.8 | 2.11× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,614.0 | 3,135.1 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.3 | 492.6 | 2.11× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 578.6 | 273.9 | 2.11× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 9,835.1 | 4,654.7 | 2.11× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,070.6 | 4,765.7 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,107.2 | 523.2 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,234.1 | 2,000.0 | 2.12× faster |
| Output reuse: square | 8 × 3, float64 | 375.1 | 177.1 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,323.4 | 2,513.9 | 2.12× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,109.3 | 218,287.8 | 2.12× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,375.2 | 1,590.4 | 2.12× faster |
| arange: integer step float dtype | 10,000 elements | 5,546.5 | 2,612.9 | 2.12× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 605.1 | 285.0 | 2.12× faster |
| integer remainder | 3 elements, int64 | 417.0 | 196.3 | 2.12× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,954.3 | 2,331.6 | 2.12× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,372.5 | 1,586.6 | 2.13× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,257.7 | 2,001.9 | 2.13× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 577.0 | 271.2 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,238.3 | 1,990.1 | 2.13× faster |
| integer mod | 3 elements, int64 | 416.3 | 195.4 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 715.1 | 335.6 | 2.13× faster |
| Output reuse: isfinite | 512 × 3, float64 | 678.1 | 318.2 | 2.13× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 136,340.0 | 63,961.7 | 2.13× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 233,805,951.9 | 109,673,782.3 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,211.6 | 1,975.3 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 397.9 | 186.5 | 2.13× faster |
| Contour: same column | 10,000 × 2, float64 | 246.7 | 115.6 | 2.13× faster |
| Output reuse: assign bool to float | 576 elements | 650.7 | 305.0 | 2.13× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 643.6 | 301.5 | 2.13× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,137.6 | 1,938.6 | 2.13× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 626.5 | 293.5 | 2.14× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,614.1 | 3,565.1 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,235.5 | 1,982.8 | 2.14× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 760.1 | 355.6 | 2.14× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,394.5 | 2,522.7 | 2.14× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,064.6 | 1,900.6 | 2.14× faster |
| Output reuse: assign int to float | 576 elements | 650.9 | 304.2 | 2.14× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,745.5 | 3,617.0 | 2.14× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 486.9 | 227.3 | 2.14× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 125,401.2 | 58,529.0 | 2.14× faster |
| Output reuse: assign float to bool | 576 elements | 531.8 | 248.2 | 2.14× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,058.6 | 1,893.9 | 2.14× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,107.2 | 10,778.0 | 2.14× faster |
| isclose | 128 × 128, strided float64, broadcast column | 68,306.0 | 31,831.3 | 2.15× faster |
| Output reuse: assign bool to int | 576 elements | 644.7 | 300.3 | 2.15× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,039.5 | 949.5 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.7 | 207.9 | 2.15× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,196.1 | 4,746.2 | 2.15× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,511.4 | 1,634.3 | 2.15× faster |
| nonzero | 3 elements | 520.2 | 242.1 | 2.15× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,919.6 | 2,288.9 | 2.15× faster |
| rint | 3 elements | 374.1 | 174.0 | 2.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 351,627.4 | 163,526.1 | 2.15× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 209,265.8 | 97,304.8 | 2.15× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 983.9 | 457.5 | 2.15× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 473.6 | 220.1 | 2.15× faster |
| Output reuse: sqrt | 8 × 3, float64 | 363.7 | 168.8 | 2.15× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,065.2 | 3,279.4 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.3 | 218.7 | 2.15× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,184.2 | 4,723.0 | 2.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,653.2 | 3,548.5 | 2.16× faster |
| remainder | 3 elements | 403.2 | 186.9 | 2.16× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,579.9 | 1,657.3 | 2.16× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 10,491.7 | 4,856.5 | 2.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,941.4 | 1,824.3 | 2.16× faster |
| arange: fractional step | 576 elements | 868.5 | 401.9 | 2.16× faster |
| column stack | 1,024 elements | 2,674.6 | 1,237.3 | 2.16× faster |
| cumprod | 1,024 elements | 5,424.2 | 2,509.3 | 2.16× faster |
| Output reuse: negative | 512 × 3, float64 | 734.7 | 339.7 | 2.16× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,901.4 | 4,575.5 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,508.3 | 2,083.0 | 2.16× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,010.1 | 3,238.2 | 2.16× faster |
| frombuffer | 3 elements | 273.8 | 126.5 | 2.16× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 566.4 | 261.6 | 2.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,952.8 | 1,825.6 | 2.17× faster |
| Output reuse: assign float to int | 576 elements | 652.3 | 300.4 | 2.17× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,586.9 | 1,650.8 | 2.17× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,433.6 | 1,580.2 | 2.17× faster |
| isnan | 1,024 elements | 600.7 | 276.3 | 2.17× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,814.2 | 4,509.2 | 2.18× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 122,244.4 | 56,144.7 | 2.18× faster |
| signbit | 3 elements | 379.2 | 173.9 | 2.18× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,188.1 | 1,919.2 | 2.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 122,430.0 | 56,098.1 | 2.18× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,990.1 | 2,286.1 | 2.18× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,593.6 | 55,706.1 | 2.18× faster |
| Output reuse: assign int to int | 576 elements | 641.4 | 293.6 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 482.6 | 220.6 | 2.19× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,738.0 | 55,654.4 | 2.19× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 211,868.8 | 96,770.1 | 2.19× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 676.7 | 308.9 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,530.4 | 698.5 | 2.19× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 590.3 | 269.4 | 2.19× faster |
| Contour: readonly view | 100 × 2, float64 | 259.7 | 118.4 | 2.19× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 126,474.4 | 57,618.0 | 2.20× faster |
| allclose | 128 × 128, strided float64, broadcast column | 70,369.8 | 32,041.3 | 2.20× faster |
| Output reuse: assign bool to bool | 576 elements | 540.2 | 245.8 | 2.20× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,058.7 | 4,574.7 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 384.8 | 174.9 | 2.20× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,732.3 | 2,149.8 | 2.20× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,052.0 | 3,203.2 | 2.20× faster |
| Output reuse: signbit | 8 × 3, float64 | 369.7 | 167.9 | 2.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,054.0 | 1,840.5 | 2.20× faster |
| Contour: readonly view | 1,000 × 2, float64 | 261.7 | 118.8 | 2.20× faster |
| Output reuse: assign int to bool | 576 elements | 548.5 | 248.9 | 2.20× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,339.3 | 607.7 | 2.20× faster |
| Array method: copy | 1,024 elements | 417.4 | 189.3 | 2.20× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,328.8 | 1,508.6 | 2.21× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,020.9 | 1,821.8 | 2.21× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 416.8 | 188.8 | 2.21× faster |
| arange: float stop | 10,000 elements | 5,535.4 | 2,507.8 | 2.21× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,328.3 | 10,109.7 | 2.21× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,097.8 | 166,605.8 | 2.21× faster |
| divmod | 1,024 elements | 10,248.9 | 4,637.5 | 2.21× faster |
| mod | 3 elements | 414.2 | 187.4 | 2.21× faster |
| arange: descending float | 576 elements | 845.7 | 382.3 | 2.21× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,249.7 | 1,921.1 | 2.21× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,051.2 | 26,691.1 | 2.21× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,346.7 | 1,962.9 | 2.21× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,079.6 | 1,840.5 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 585.4 | 263.9 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 586.2 | 264.1 | 2.22× faster |
| isinf | 3 elements | 391.1 | 176.2 | 2.22× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 178,653.9 | 80,472.3 | 2.22× faster |
| Output reuse: assign float to float | 576 elements | 649.0 | 292.3 | 2.22× faster |
| Contour: readonly view | 12 × 2, float64 | 263.1 | 118.5 | 2.22× faster |
| Contour: readonly view | 36 × 2, float64 | 263.2 | 118.5 | 2.22× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 575.2 | 258.9 | 2.22× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,714.2 | 165,436.9 | 2.22× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,241.1 | 1,907.1 | 2.22× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,001.8 | 2,248.3 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,333.6 | 1,947.4 | 2.23× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,228.9 | 164,456.2 | 2.23× faster |
| arange: descending float | 10,000 elements | 5,547.1 | 2,490.7 | 2.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,279.1 | 164,908.2 | 2.23× faster |
| Array method: readonly_view | 1,024 elements | 256.5 | 115.2 | 2.23× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,432.5 | 1,091.4 | 2.23× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,392.2 | 2,418.8 | 2.23× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,905.1 | 1,751.6 | 2.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,119.7 | 164,173.5 | 2.23× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 561.6 | 251.8 | 2.23× faster |
| squared length | 16,384 values, packed bool | 1,028.5 | 461.0 | 2.23× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,788.5 | 1,697.6 | 2.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,941.0 | 164,324.2 | 2.23× faster |
| arange: fractional step | 10,000 elements | 5,565.3 | 2,490.4 | 2.23× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,053.1 | 6,734.0 | 2.24× faster |
| squared length | 128 values, packed bool | 248.9 | 111.3 | 2.24× faster |
| Arguments: interp boundaries | 8 elements | 1,501.2 | 671.2 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,632.2 | 1,176.8 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,320.5 | 1,931.5 | 2.24× faster |
| arange | 1,024 elements | 670.5 | 299.7 | 2.24× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,319.0 | 1,035.9 | 2.24× faster |
| fmax | 3 elements | 464.1 | 207.2 | 2.24× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,112.2 | 496.6 | 2.24× faster |
| Output reuse: isnan | 8 × 3, float64 | 383.2 | 171.1 | 2.24× faster |
| Output reuse: trunc | 512 × 3, float64 | 763.7 | 340.9 | 2.24× faster |
| Array method: readonly_view | 3 elements | 255.9 | 114.2 | 2.24× faster |
| isnan | 3 elements | 388.5 | 173.2 | 2.24× faster |
| Output reuse: rint | 512 × 3, float64 | 762.5 | 339.8 | 2.24× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,837.3 | 1,709.8 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,720.8 | 1,211.8 | 2.25× faster |
| isinf | 1,024 elements | 626.3 | 278.9 | 2.25× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 571.9 | 254.7 | 2.25× faster |
| integer add | 1,024 elements, int64 | 658.2 | 292.9 | 2.25× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,598.4 | 2,044.5 | 2.25× faster |
| reshape | 1,024 elements | 708.2 | 314.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,853.4 | 2,602.5 | 2.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,191.0 | 6,749.6 | 2.25× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,107.4 | 1,822.4 | 2.25× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,467.9 | 2,423.8 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 379.0 | 168.0 | 2.26× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,981.7 | 3,093.7 | 2.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,152.0 | 1,839.5 | 2.26× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,307.4 | 1,464.4 | 2.26× faster |
| Output reuse: isfinite | 8 × 3, float64 | 383.9 | 169.9 | 2.26× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,132.8 | 3,598.7 | 2.26× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 218,868.3 | 96,832.9 | 2.26× faster |
| trunc | 3 elements | 388.3 | 171.7 | 2.26× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,780.3 | 3,438.7 | 2.26× faster |
| Contour: same column | 1,000 × 2, float64 | 239.0 | 105.6 | 2.26× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 132,922.0 | 58,700.9 | 2.26× faster |
| Output reuse: sign | 512 × 3, float64 | 1,617.0 | 713.5 | 2.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,961.4 | 1,746.9 | 2.27× faster |
| vecdot | 1,024 elements | 910.0 | 400.9 | 2.27× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,170.6 | 1,836.3 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,895.9 | 1,275.1 | 2.27× faster |
| prod | 1,024 elements | 2,587.2 | 1,138.3 | 2.27× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 219,024.5 | 96,361.2 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 377.0 | 165.8 | 2.27× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 132,422.7 | 58,208.0 | 2.27× faster |
| count nonzero | 16,384 values, packed bool | 1,033.8 | 454.3 | 2.28× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 685.9 | 301.4 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,152.1 | 3,581.9 | 2.28× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,149.7 | 1,823.2 | 2.28× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,655.5 | 1,605.8 | 2.28× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,672.7 | 1,612.8 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,962.4 | 2,617.6 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 393.4 | 172.6 | 2.28× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 181,287.7 | 79,517.2 | 2.28× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 132,835.4 | 58,264.9 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,046.3 | 458.6 | 2.28× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,987.1 | 1,746.5 | 2.28× faster |
| Contour: fill rows | 40 × 2, float64 | 714.6 | 312.9 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 391.4 | 171.3 | 2.28× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,171.8 | 3,138.4 | 2.29× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 584.8 | 255.7 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,878.0 | 2,132.5 | 2.29× faster |
| Contour: same column | 40 × 2, float64 | 236.2 | 103.3 | 2.29× faster |
| concatenate | 3 elements | 618.4 | 270.2 | 2.29× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,080.9 | 1,346.0 | 2.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 365,923.7 | 159,850.7 | 2.29× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,078.4 | 1,780.0 | 2.29× faster |
| Output reuse: invert | 8 × 3, int64 | 365.1 | 159.3 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 365.4 | 159.4 | 2.29× faster |
| arange: float dtype | 10,000 elements | 5,543.0 | 2,418.4 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 389.3 | 169.7 | 2.29× faster |
| Array method: flatten | 1,024 elements | 433.4 | 188.9 | 2.29× faster |
| isfinite | 1,024 elements | 653.7 | 285.0 | 2.29× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,563.1 | 4,599.2 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,486.3 | 8,913.9 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,300.7 | 67,107.7 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,533.0 | 8,928.3 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 579.5 | 251.9 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,022.4 | 2,183.0 | 2.30× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 127,318.8 | 55,332.0 | 2.30× faster |
| Arguments: fromiter count | 8 Python integers | 758.3 | 329.5 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,743.0 | 67,234.0 | 2.30× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,168.1 | 507.2 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,633.3 | 67,121.7 | 2.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,434.4 | 8,869.2 | 2.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,453.0 | 22,747.9 | 2.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,761.6 | 67,059.0 | 2.31× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 132,626.5 | 57,458.8 | 2.31× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 183,832.4 | 79,629.3 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,571.0 | 3,279.2 | 2.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,037.2 | 1,748.4 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,612.7 | 22,781.6 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,651.7 | 22,785.0 | 2.31× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,145.1 | 3,091.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,470.9 | 1,933.4 | 2.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,528.3 | 22,710.0 | 2.31× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 128,187.1 | 55,384.4 | 2.31× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,141.3 | 1,788.8 | 2.32× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,583.3 | 8,888.0 | 2.32× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,065.4 | 1,755.3 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,347.2 | 1,873.3 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,378.6 | 1,886.6 | 2.32× faster |
| Output reuse: ceil | 512 × 3, float64 | 772.8 | 332.9 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,657.4 | 713.8 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,475.7 | 1,927.4 | 2.32× faster |
| fmin.different | 3 elements | 434.0 | 186.7 | 2.32× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,883.2 | 4,680.4 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 636.6 | 273.5 | 2.33× faster |
| Output reuse: divide: rank 2, same shape, separate | 100,000 × 3, float64 | 225,970.7 | 97,015.6 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,485.6 | 1,925.3 | 2.33× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,397.0 | 9,612.3 | 2.33× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,349.9 | 9,587.6 | 2.33× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,196.6 | 1,799.2 | 2.33× faster |
| Output reuse: floor | 8 × 3, float64 | 377.1 | 161.6 | 2.33× faster |
| integer subtract | 1,024 elements, int64 | 676.3 | 289.4 | 2.34× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,912.2 | 3,385.9 | 2.34× faster |
| sqrt out | 8 elements | 401.2 | 171.7 | 2.34× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 132,215.5 | 56,574.1 | 2.34× faster |
| floor divide | 3 elements | 426.9 | 182.6 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,989.5 | 2,133.8 | 2.34× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,363.0 | 1,438.1 | 2.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,436.6 | 9,590.0 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,864.1 | 2,078.9 | 2.34× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,766.9 | 2,891.9 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,041.7 | 1,299.2 | 2.34× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 183,932.1 | 78,507.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,507.5 | 1,923.8 | 2.34× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,697.8 | 3,283.0 | 2.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,068.5 | 1,734.8 | 2.35× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,903,519.0 | 4,219,087.0 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 392.9 | 167.2 | 2.35× faster |
| invert | 1,024 elements | 542.1 | 230.6 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,544.3 | 1,933.5 | 2.35× faster |
| reshape | 3 elements | 684.9 | 291.3 | 2.35× faster |
| Output reuse: abs | 512 × 3, float64 | 778.0 | 330.7 | 2.35× faster |
| Output reuse: floor | 512 × 3, float64 | 764.8 | 325.0 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 642.9 | 273.1 | 2.35× faster |
| hypot | 3 elements | 391.3 | 166.2 | 2.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,718.8 | 3,276.7 | 2.36× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,147.3 | 1,759.3 | 2.36× faster |
| arange: float dtype | 576 elements | 914.1 | 387.7 | 2.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 846.2 | 358.9 | 2.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,731.8 | 3,278.8 | 2.36× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,780.0 | 2,874.8 | 2.36× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,093.5 | 56,830.1 | 2.36× faster |
| square | 1,024 elements | 711.5 | 301.4 | 2.36× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,732.0 | 733.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.7 | 1,929.4 | 2.36× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 688.6 | 291.4 | 2.36× faster |
| integer maximum | 1,024 elements, int64 | 817.6 | 346.0 | 2.36× faster |
| degrees | 3 elements | 342.2 | 144.6 | 2.37× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,906.5 | 6,714.5 | 2.37× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,306.1 | 551.2 | 2.37× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 135,025.4 | 56,959.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,624.9 | 685.3 | 2.37× faster |
| count nonzero | 128 values, packed bool | 249.0 | 105.0 | 2.37× faster |
| radians | 3 elements | 341.8 | 144.0 | 2.37× faster |
| Output reuse: abs | 8 × 3, float64 | 380.0 | 160.1 | 2.37× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,702.6 | 716.9 | 2.37× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,782.4 | 6,632.9 | 2.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,921.3 | 61,307.3 | 2.38× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 634.7 | 266.5 | 2.38× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 642.3 | 269.6 | 2.38× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 645.3 | 270.8 | 2.38× faster |
| where(condition): 1d | 512 elements | 1,465.5 | 614.9 | 2.38× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 189,892.2 | 79,635.4 | 2.38× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 736.4 | 308.5 | 2.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 146,199.3 | 61,228.3 | 2.39× faster |
| Output reuse: ceil | 8 × 3, float64 | 376.6 | 157.6 | 2.39× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.6 | 590.7 | 2.39× faster |
| random.rand | 1,024 elements | 6,274.9 | 2,623.7 | 2.39× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,351.0 | 1,399.6 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 394.3 | 164.2 | 2.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,378.5 | 64,269.6 | 2.40× faster |
| right shift | 1,024 elements | 824.3 | 343.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 652.8 | 271.7 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 653.0 | 271.4 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,708.2 | 709.5 | 2.41× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,402.4 | 3,487.8 | 2.41× faster |
| Output reuse: trunc | 8 × 3, float64 | 376.9 | 156.4 | 2.41× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,098.9 | 2,943.7 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 427.8 | 177.1 | 2.42× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,221.9 | 9,586.7 | 2.42× faster |
| integer positive | 3 elements, int64 | 339.9 | 140.1 | 2.43× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,388.8 | 3,455.6 | 2.43× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,600.2 | 5,599.0 | 2.43× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,228.0 | 8,326.6 | 2.43× faster |
| atleast 1d | 1,024 elements | 248.9 | 102.4 | 2.43× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,723.4 | 709.1 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,634.4 | 672.0 | 2.43× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,747.5 | 5,651.8 | 2.43× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 544,727.5 | 223,824.2 | 2.43× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 133,684.2 | 54,892.5 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 543,793.2 | 223,226.8 | 2.44× faster |
| Output reuse: add | 1,024 elements, packed float64 | 666.3 | 273.4 | 2.44× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,622.0 | 5,587.4 | 2.44× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,079,680.0 | 442,790.4 | 2.44× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,692.8 | 5,613.7 | 2.44× faster |
| empty like | 1,024 elements | 347.0 | 142.2 | 2.44× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,628.5 | 5,582.7 | 2.44× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 627.6 | 256.7 | 2.44× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 149,984.0 | 61,307.3 | 2.45× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 636.6 | 260.1 | 2.45× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 5,078.8 | 2,074.5 | 2.45× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,768.8 | 5,623.2 | 2.45× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,730.6 | 706.5 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,202.6 | 491.0 | 2.45× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,848.8 | 5,644.5 | 2.45× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,209.4 | 1,715.6 | 2.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,837.7 | 32,525.4 | 2.45× faster |
| atleast 1d | 3 elements | 250.0 | 101.8 | 2.46× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,816.8 | 5,624.5 | 2.46× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 285,309.0 | 116,084.3 | 2.46× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,407.6 | 9,509.4 | 2.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,366,638.0 | 961,195.0 | 2.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,404.6 | 8,276.6 | 2.47× faster |
| shape | 3 elements | 207.1 | 84.0 | 2.47× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,384.3 | 966.2 | 2.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,007,114.2 | 2,027,330.0 | 2.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,114.6 | 8,140.1 | 2.47× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 57,465.3 | 23,252.5 | 2.47× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,441.7 | 583.3 | 2.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 541,106.2 | 218,787.4 | 2.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 540,754.5 | 218,573.5 | 2.47× faster |
| positive | 3 elements | 345.4 | 139.6 | 2.47× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 622,377.3 | 251,492.7 | 2.47× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,323.9 | 938.5 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 936.0 | 377.8 | 2.48× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 284,331.3 | 114,746.7 | 2.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,110.0 | 8,106.8 | 2.48× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,194,342.3 | 1,287,606.6 | 2.48× faster |
| transpose | 16 × 64 | 395.7 | 159.4 | 2.48× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 624,624.7 | 251,657.9 | 2.48× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 730.4 | 294.2 | 2.48× faster |
| rad2deg | 3 elements | 360.0 | 144.9 | 2.49× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,244.6 | 902.4 | 2.49× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,357.6 | 2,957.9 | 2.49× faster |
| ceil | 3 elements | 351.3 | 141.2 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,572.1 | 631.8 | 2.49× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,337.6 | 938.0 | 2.49× faster |
| deg2rad | 3 elements | 358.7 | 143.9 | 2.49× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,328.4 | 1,735.1 | 2.49× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,352.5 | 542.0 | 2.50× faster |
| isscalar | 3 elements | 700.8 | 280.7 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 320.4 | 128.3 | 2.50× faster |
| arange | 3 elements | 362.1 | 145.0 | 2.50× faster |
| isscalar | 1,024 elements | 701.0 | 280.7 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,320.1 | 2,126.6 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,317.6 | 2,124.5 | 2.50× faster |
| atleast 2d | 1,024 elements | 502.1 | 200.5 | 2.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,451,061.2 | 579,243.4 | 2.51× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,226,560.7 | 1,286,250.3 | 2.51× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 625,629.2 | 249,200.4 | 2.51× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 969.3 | 386.0 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,509.2 | 1,795.4 | 2.51× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,521.7 | 605.9 | 2.51× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,356.0 | 937.5 | 2.51× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 625,826.4 | 248,938.2 | 2.51× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,765.1 | 702.1 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,108.7 | 3,621.5 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 322.0 | 128.0 | 2.52× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,447.1 | 972.0 | 2.52× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,545.5 | 1,010.8 | 2.52× faster |
| sqrt | 3 elements | 338.7 | 134.5 | 2.52× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 320.7 | 127.3 | 2.52× faster |
| integer minimum | 1,024 elements, int64 | 869.9 | 345.2 | 2.52× faster |
| transpose | 1 × 3 | 396.3 | 157.2 | 2.52× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,468.2 | 978.8 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 779.8 | 309.1 | 2.52× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 125,122.6 | 49,553.7 | 2.52× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,925.0 | 15,415.6 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,445.6 | 967.6 | 2.53× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,992.8 | 3,557.8 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.7 | 1,807.7 | 2.53× faster |
| negative | 1,024 elements | 586.6 | 232.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 576.7 | 228.1 | 2.53× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,533.3 | 42,486.7 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,528.6 | 1,789.0 | 2.53× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 745,554.6 | 294,472.6 | 2.53× faster |
| result type | 1,024 elements | 191.1 | 75.5 | 2.53× faster |
| invert | 3 elements | 341.9 | 134.9 | 2.53× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,694.3 | 1,062.9 | 2.53× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 323.4 | 127.5 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,544.0 | 1,791.6 | 2.54× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,937.1 | 1,945.7 | 2.54× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,377.7 | 937.0 | 2.54× faster |
| result type | 3 elements | 191.0 | 75.2 | 2.54× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,378.8 | 936.5 | 2.54× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,914.3 | 1,934.2 | 2.54× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 241,759.3 | 95,092.1 | 2.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,961.6 | 15,306.4 | 2.55× faster |
| bitwise not | 3 elements | 342.2 | 134.4 | 2.55× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,137.6 | 3,587.4 | 2.55× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,620.0 | 42,248.0 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 314.4 | 123.4 | 2.55× faster |
| shape | 1,024 elements | 214.7 | 84.3 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,360.6 | 2,100.4 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,453.7 | 961.2 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,727.4 | 1,851.5 | 2.55× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,351.6 | 193,996.6 | 2.55× faster |
| integer absolute | 3 elements, int64 | 342.2 | 133.9 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 241,869.4 | 94,630.4 | 2.56× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 242,921.2 | 94,902.5 | 2.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,818.5 | 1,100.9 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 683.2 | 266.8 | 2.56× faster |
| Arguments: full array fill | 8 × 3, float64 | 755.9 | 295.0 | 2.56× faster |
| bitwise not | 1,024 elements | 591.1 | 230.7 | 2.56× faster |
| operator.floordiv | 3 elements | 448.5 | 174.9 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 683.4 | 266.4 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,527.1 | 1,764.6 | 2.57× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 127,153.3 | 49,514.3 | 2.57× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 879.0 | 342.3 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 667.8 | 259.9 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,770.9 | 1,855.7 | 2.57× faster |
| rint | 1,024 elements | 704.0 | 273.6 | 2.57× faster |
| divide | 3 elements | 376.2 | 146.0 | 2.58× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,064.9 | 3,514.6 | 2.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,074.8 | 3,516.8 | 2.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,701.5 | 659.2 | 2.58× faster |
| true divide | 3 elements | 376.3 | 145.7 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,880.0 | 1,887.9 | 2.58× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,598.6 | 1,004.0 | 2.59× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,424.8 | 935.9 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,304.1 | 503.0 | 2.59× faster |
| Array protocol: pickle | 3 int64 elements | 4,313.1 | 1,662.9 | 2.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,414.3 | 19,047.7 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 648.5 | 249.9 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,724.2 | 1,049.3 | 2.60× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,596.9 | 999.4 | 2.60× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 128,324.4 | 49,368.3 | 2.60× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,582.6 | 993.3 | 2.60× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,440.9 | 938.1 | 2.60× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 320.2 | 123.0 | 2.60× faster |
| atleast 2d | 3 elements | 504.5 | 193.8 | 2.60× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,401.5 | 538.4 | 2.60× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,449.5 | 940.2 | 2.61× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 573,984.6 | 220,138.9 | 2.61× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 577,593.6 | 221,333.6 | 2.61× faster |
| logical not | 3 elements | 355.9 | 136.4 | 2.61× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,436.6 | 550.3 | 2.61× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 574,463.8 | 220,057.7 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,879.1 | 1,868.3 | 2.61× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 128,678.7 | 49,269.3 | 2.61× faster |
| integer maximum | 3 elements, int64 | 384.8 | 147.2 | 2.61× faster |
| bitwise invert | 1,024 elements | 603.5 | 230.9 | 2.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 565.1 | 216.0 | 2.62× faster |
| Contour: isfinite all | 2,048 elements | 1,497.5 | 572.4 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,310.9 | 500.8 | 2.62× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,894.2 | 4,924.6 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,383.5 | 2,054.0 | 2.62× faster |
| dot | 1,024 elements | 650.0 | 247.7 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,012.1 | 385.7 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,305.0 | 2,021.4 | 2.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,204.0 | 10,745.1 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,596.6 | 1,750.0 | 2.63× faster |
| integer subtract | 3 elements, int64 | 374.2 | 142.5 | 2.63× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 576,035.5 | 219,175.3 | 2.63× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,578.8 | 981.2 | 2.63× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,682.4 | 1,780.0 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,552.5 | 969.5 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,308.8 | 496.8 | 2.63× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,460.3 | 78,327.4 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,056.6 | 181,901.6 | 2.64× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 476,853.0 | 180,597.4 | 2.64× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,760.6 | 182,012.6 | 2.64× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,615.6 | 24,077.3 | 2.64× faster |
| integer negative | 1,024 elements, int64 | 606.6 | 229.6 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 476,724.5 | 180,388.5 | 2.64× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,236.0 | 24,306.0 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,549.6 | 964.7 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,019.7 | 385.8 | 2.64× faster |
| integer add | 3 elements, int64 | 376.4 | 142.4 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,313.4 | 496.6 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,532.6 | 1,714.0 | 2.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,241.5 | 2,359.5 | 2.65× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,191.6 | 24,266.0 | 2.65× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,808.2 | 8,243.7 | 2.65× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,709.4 | 24,077.9 | 2.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 772,072.2 | 291,702.4 | 2.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,750.9 | 1,039.1 | 2.65× faster |
| floor | 3 elements | 367.6 | 138.7 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,759.0 | 77,984.9 | 2.65× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,746.9 | 77,966.9 | 2.65× faster |
| abs | 3 elements | 354.3 | 133.6 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,732.7 | 1,783.8 | 2.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,292.7 | 487.2 | 2.65× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,138.3 | 78,064.2 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,741.9 | 77,888.3 | 2.65× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,478.1 | 4,323.7 | 2.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,799.9 | 77,892.6 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 756.7 | 284.9 | 2.66× faster |
| integer negative | 3 elements, int64 | 353.2 | 133.0 | 2.66× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,183.8 | 445.8 | 2.66× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,837.8 | 77,865.6 | 2.66× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,318.0 | 1,248.5 | 2.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,568.9 | 8,115.6 | 2.66× faster |
| maximum | 3 elements | 393.9 | 148.2 | 2.66× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,075.2 | 780.7 | 2.66× faster |
| absolute | 3 elements | 354.3 | 133.3 | 2.66× faster |
| operator.right shift | 1,024 elements | 882.2 | 331.8 | 2.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,575.4 | 968.3 | 2.66× faster |
| ceil | 1,024 elements | 633.8 | 238.1 | 2.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,222.0 | 10,224.3 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,653.8 | 1,747.6 | 2.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,281.9 | 481.3 | 2.66× faster |
| 2D vector absolute value | pre-existing rows | 354.1 | 132.9 | 2.66× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 631,650.2 | 236,919.1 | 2.67× faster |
| minimum | 3 elements | 393.5 | 147.6 | 2.67× faster |
| bitwise invert | 3 elements | 358.5 | 134.4 | 2.67× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,730.4 | 12,643.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,252.1 | 469.2 | 2.67× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,053.1 | 3,016.3 | 2.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,124.9 | 795.4 | 2.67× faster |
| logical and | 3 elements | 395.8 | 148.0 | 2.67× faster |
| count nonzero | 1,024 elements | 797.1 | 297.9 | 2.68× faster |
| negative | 3 elements | 355.4 | 132.8 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,540.6 | 2,070.6 | 2.68× faster |
| integer minimum | 3 elements, int64 | 391.6 | 146.3 | 2.68× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,280.1 | 478.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,578.0 | 1,708.5 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 887,952.6 | 331,333.6 | 2.68× faster |
| logical or | 3 elements | 399.0 | 148.8 | 2.68× faster |
| integer operator.negative | 1,024 elements, int64 | 583.8 | 217.7 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.3 | 443.4 | 2.68× faster |
| integer abs | 3 elements, int64 | 359.1 | 133.9 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,544.0 | 2,066.5 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,730.6 | 1,761.2 | 2.69× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,931.1 | 8,162.7 | 2.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,594.2 | 965.0 | 2.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,204.0 | 819.8 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,019.7 | 379.2 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 528.2 | 196.4 | 2.69× faster |
| bitwise and | 1,024 elements | 723.1 | 268.8 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,133.0 | 3,019.8 | 2.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.2 | 394.7 | 2.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,173.4 | 1,176.7 | 2.70× faster |
| round.decimals | 3 elements | 2,331.6 | 864.3 | 2.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,778.8 | 659.4 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,259.6 | 466.7 | 2.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,746.3 | 1,017.4 | 2.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,472.4 | 10,177.2 | 2.70× faster |
| sign | 1,024 elements | 1,241.3 | 459.6 | 2.70× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,780.7 | 8,058.9 | 2.70× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,281.8 | 843.4 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,281.6 | 473.7 | 2.71× faster |
| multiply | 3 elements | 396.4 | 146.5 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,243.6 | 459.3 | 2.71× faster |
| add | 3 elements | 396.7 | 146.5 | 2.71× faster |
| Arguments: diag offset | 8 × 3, float64 | 893.9 | 330.1 | 2.71× faster |
| sign | 3 elements | 367.6 | 135.7 | 2.71× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,255.4 | 3,047.5 | 2.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,252.0 | 462.1 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,003.8 | 370.3 | 2.71× faster |
| trunc | 1,024 elements | 732.5 | 269.7 | 2.72× faster |
| squeeze | 1 × 3 | 308.5 | 113.3 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,004.7 | 369.0 | 2.72× faster |
| left shift | 1,024 elements | 784.5 | 287.9 | 2.72× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,126.1 | 780.1 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,207.5 | 442.6 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,341.9 | 1,957.4 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,038.1 | 1,113.0 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,288.4 | 472.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.1 | 389.8 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,741.8 | 1,736.9 | 2.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,947.7 | 4,742.4 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,198.5 | 438.8 | 2.73× faster |
| bitwise or | 3 elements | 391.4 | 143.3 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,754.1 | 1,738.6 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,337.8 | 489.2 | 2.73× faster |
| subtract | 3 elements | 401.7 | 146.8 | 2.74× faster |
| Arguments: repeat counts | 8 × 3, float64 | 847.3 | 309.6 | 2.74× faster |
| Arguments: diag offset | 512 × 3, float64 | 941.9 | 344.0 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,071.6 | 391.3 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,271.8 | 464.3 | 2.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,210,813.2 | 1,171,781.8 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,291.5 | 471.3 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,205.3 | 439.6 | 2.74× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,534.2 | 154,791.2 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,330.3 | 485.0 | 2.74× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,052.6 | 383.5 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,123.8 | 1,502.5 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,213.0 | 441.7 | 2.75× faster |
| abs | 1,024 elements | 641.3 | 233.4 | 2.75× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 19,088.2 | 6,947.3 | 2.75× faster |
| integer multiply | 3 elements, int64 | 390.2 | 142.0 | 2.75× faster |
| bitwise or | 1,024 elements | 741.0 | 269.6 | 2.75× faster |
| around.decimals | 3 elements | 2,419.2 | 879.6 | 2.75× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,907.2 | 154,826.2 | 2.75× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,291.5 | 469.1 | 2.75× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,473.8 | 15,055.6 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,403.1 | 508.9 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,268.5 | 1,911.0 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,008.3 | 365.6 | 2.76× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,065.9 | 4,735.8 | 2.76× faster |
| operator.divmod | 3 elements | 987.9 | 358.0 | 2.76× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,247.1 | 814.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,142.4 | 1,860.5 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.6 | 434.3 | 2.76× faster |
| bitwise and | 3 elements | 392.9 | 142.1 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.5 | 1,969.7 | 2.77× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,951,190.6 | 705,344.0 | 2.77× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 19,041.4 | 6,881.6 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,021.2 | 368.8 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,252.2 | 452.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,351.9 | 487.8 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,284.4 | 463.5 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,078.6 | 1,471.3 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,295.2 | 467.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,179.0 | 1,867.4 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,025.6 | 369.7 | 2.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,341.6 | 1,925.1 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,206.7 | 434.8 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,322.2 | 476.4 | 2.78× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,274.3 | 3,340.6 | 2.78× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,059.7 | 381.6 | 2.78× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 838.6 | 301.8 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,023.4 | 368.3 | 2.78× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 420.1 | 151.1 | 2.78× faster |
| left shift | 3 elements | 394.9 | 142.1 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,290.3 | 464.2 | 2.78× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,344.5 | 3,001.6 | 2.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,917.0 | 689.5 | 2.78× faster |
| integer positive | 1,024 elements, int64 | 605.4 | 217.8 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,017.4 | 365.9 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.4 | 1,998.3 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,313.2 | 1,909.3 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,477.0 | 1,968.0 | 2.78× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 875.2 | 314.2 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,219.6 | 437.4 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,222.6 | 438.4 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,344.1 | 1,916.2 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 46,020.5 | 16,496.8 | 2.79× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 18,934.5 | 6,787.3 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.5 | 1,992.2 | 2.79× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,667.4 | 955.0 | 2.79× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,342.0 | 2,984.6 | 2.80× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,011.3 | 1,791.6 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,281.3 | 457.8 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 372.3 | 133.0 | 2.80× faster |
| logical xor | 3 elements | 405.6 | 144.8 | 2.80× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 19,296.1 | 6,889.1 | 2.80× faster |
| integer greater equal | 3 elements, int64 | 373.5 | 133.3 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,544.3 | 1,978.9 | 2.80× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,126.2 | 401.7 | 2.80× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,688.5 | 958.3 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,961.7 | 1,055.6 | 2.81× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,464.6 | 3,015.8 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,546.6 | 1,974.4 | 2.81× faster |
| absolute | 1,024 elements | 656.0 | 233.4 | 2.81× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,463.4 | 520.1 | 2.81× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,468.1 | 3,009.7 | 2.81× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,715.5 | 965.1 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,038.0 | 368.8 | 2.81× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 66,413.2 | 23,595.3 | 2.81× faster |
| fliplr | 1,024 elements | 396.8 | 140.8 | 2.82× faster |
| Array method: prod | 3 elements | 679.1 | 241.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,303.5 | 462.6 | 2.82× faster |
| right shift | 3 elements | 403.9 | 143.3 | 2.82× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,343.7 | 4,732.8 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,181.0 | 418.8 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,351.5 | 479.1 | 2.82× faster |
| integer less equal | 3 elements, int64 | 378.0 | 134.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,249.7 | 442.9 | 2.82× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,590.8 | 43,068.5 | 2.82× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,711.7 | 960.4 | 2.82× faster |
| fromiter | 1,024 elements | 26,245.8 | 9,294.7 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 695.3 | 246.2 | 2.82× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,504.8 | 532.5 | 2.83× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,282.0 | 1,161.4 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,391.0 | 1,906.5 | 2.83× faster |
| frombuffer.offset | 3 elements | 520.4 | 183.9 | 2.83× faster |
| bitwise xor | 3 elements | 404.9 | 143.1 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,310.1 | 462.8 | 2.83× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,206.0 | 6,425.3 | 2.83× faster |
| bitwise xor | 1,024 elements | 760.5 | 268.2 | 2.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,012.2 | 6,351.6 | 2.84× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,734.8 | 964.0 | 2.84× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,485.6 | 876.1 | 2.84× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,257.6 | 14,175.7 | 2.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 452.4 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,311.2 | 461.5 | 2.84× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,460.5 | 513.6 | 2.84× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,162.4 | 408.7 | 2.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.7 | 608.1 | 2.85× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,271.9 | 14,147.6 | 2.85× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 689.7 | 242.2 | 2.85× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,485.0 | 3,330.2 | 2.85× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,366.8 | 479.9 | 2.85× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,121.7 | 1,446.9 | 2.85× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,695.7 | 945.9 | 2.85× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,572.2 | 551.4 | 2.85× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 19,488.8 | 6,833.6 | 2.85× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,193.1 | 2,170.5 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,346.2 | 471.4 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.9 | 448.6 | 2.86× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,026.6 | 14,014.6 | 2.86× faster |
| integer less | 3 elements, int64 | 380.8 | 133.2 | 2.86× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,105.5 | 14,030.9 | 2.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,333.7 | 466.0 | 2.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.3 | 410.3 | 2.86× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,143.0 | 1,445.9 | 2.87× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,407.3 | 490.9 | 2.87× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,719.0 | 948.5 | 2.87× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,210.7 | 2,165.6 | 2.87× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,718.8 | 947.9 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.9 | 1,970.1 | 2.87× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,586.0 | 2,991.4 | 2.87× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,864.1 | 1,694.5 | 2.87× faster |
| Output reuse: round | 512 × 3, float64 | 1,414.8 | 492.8 | 2.87× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,580.2 | 2,987.7 | 2.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,209.0 | 2,161.4 | 2.87× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,620.4 | 564.0 | 2.87× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 848.0 | 294.7 | 2.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,528.4 | 531.0 | 2.88× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 274,703.0 | 95,373.3 | 2.88× faster |
| add | 1,024 elements | 766.7 | 266.2 | 2.88× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,279.5 | 444.2 | 2.88× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,400.9 | 486.3 | 2.88× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 871.0 | 302.4 | 2.88× faster |
| interp.unordered | 3 elements | 959.1 | 332.7 | 2.88× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 20,149.0 | 6,987.8 | 2.88× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,877.7 | 71,380.4 | 2.88× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,241.8 | 2,163.4 | 2.89× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,634.6 | 566.5 | 2.89× faster |
| diagonal | 32 × 32 | 670.2 | 232.2 | 2.89× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,950.8 | 9,682.8 | 2.89× faster |
| not equal | 3 elements | 390.7 | 135.2 | 2.89× faster |
| floor | 1,024 elements | 678.2 | 234.6 | 2.89× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,658.4 | 2,995.1 | 2.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.4 | 142.3 | 2.89× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,650.9 | 2,991.6 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,200.3 | 415.0 | 2.89× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,516.1 | 70,976.1 | 2.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,524.0 | 871.2 | 2.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 410.9 | 141.8 | 2.90× faster |
| interp | 3 elements | 980.7 | 338.3 | 2.90× faster |
| diagonal | 1 × 3 | 664.3 | 229.0 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.5 | 373.7 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,287.5 | 443.5 | 2.90× faster |
| divmod | 3 elements | 968.0 | 333.4 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,019.9 | 351.3 | 2.90× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,907.2 | 4,789.2 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,317.8 | 453.4 | 2.91× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,699.0 | 2,992.6 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,506.1 | 1,893.7 | 2.91× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,695.2 | 2,984.7 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,083.5 | 371.9 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.3 | 351.2 | 2.91× faster |
| less | 3 elements | 391.4 | 134.3 | 2.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 701.9 | 240.6 | 2.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,008.3 | 345.5 | 2.92× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,065.5 | 1,049.4 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,291.0 | 441.6 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,028.0 | 351.6 | 2.92× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,437.1 | 491.4 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,030.9 | 352.4 | 2.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,024.3 | 349.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,305.0 | 445.8 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,222.9 | 417.2 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 989.7 | 337.5 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,051.0 | 358.2 | 2.93× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,991.5 | 6,466.4 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,056.0 | 359.3 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.7 | 352.4 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,541.8 | 1,885.2 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,369.7 | 465.9 | 2.94× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,066.5 | 362.5 | 2.94× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,297.3 | 1,120.5 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,222.0 | 2,114.5 | 2.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,197.5 | 406.8 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,035.1 | 351.4 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,249.5 | 424.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,034.6 | 351.0 | 2.95× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.3 | 406.8 | 2.95× faster |
| integer equal | 3 elements, int64 | 392.8 | 133.1 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,060.8 | 359.1 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,048.4 | 354.8 | 2.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,319.3 | 2,477.0 | 2.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,074.8 | 363.4 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,075.4 | 363.6 | 2.96× faster |
| equal | 3 elements | 401.0 | 135.6 | 2.96× faster |
| random.uniform | 1,024 elements | 8,033.0 | 2,714.3 | 2.96× faster |
| less equal | 3 elements | 399.2 | 134.8 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,837.2 | 5,686.2 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,102.8 | 1,385.4 | 2.96× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,436.9 | 485.1 | 2.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,202.1 | 405.8 | 2.96× faster |
| integer operator.invert | 1,024 elements, int64 | 645.7 | 217.9 | 2.96× faster |
| integer greater | 3 elements, int64 | 393.4 | 132.7 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,093.6 | 369.0 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,054.7 | 355.8 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,885.5 | 5,694.2 | 2.97× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,123.1 | 1,053.0 | 2.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,040.0 | 350.6 | 2.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,335.4 | 2,134.6 | 2.97× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,106.0 | 1,383.4 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 991.9 | 334.1 | 2.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,542.8 | 1,866.6 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 992.3 | 334.1 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,059.3 | 356.4 | 2.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,557.7 | 1,869.7 | 2.97× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 273,208.0 | 91,867.4 | 2.97× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,587.3 | 533.7 | 2.97× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,338.9 | 1,122.2 | 2.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,066.0 | 358.1 | 2.98× faster |
| flip | 3 elements | 459.4 | 154.3 | 2.98× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,874.7 | 1,970.2 | 2.98× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,045.6 | 1,356.4 | 2.98× faster |
| greater | 3 elements | 397.9 | 133.2 | 2.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,756.8 | 4,604.1 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.5 | 356.3 | 2.99× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,147.3 | 1,387.2 | 2.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,375.5 | 459.9 | 2.99× faster |
| flip | 1,024 elements | 460.2 | 153.8 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,118.9 | 373.9 | 2.99× faster |
| integer divmod | 3 elements, int64 | 1,009.3 | 337.2 | 2.99× faster |
| Output reuse: add | 512 × 3, float64 | 1,027.4 | 343.1 | 2.99× faster |
| integer not equal | 3 elements, int64 | 398.1 | 133.0 | 2.99× faster |
| 3D vector component-wise division | pre-existing rows | 398.7 | 133.1 | 2.99× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,066.1 | 1,690.2 | 3.00× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,384.4 | 1,127.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.5 | 372.7 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,074.1 | 357.5 | 3.00× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,084.3 | 1,025.2 | 3.01× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.3 | 464.6 | 3.01× faster |
| diag | 3 elements | 1,075.1 | 357.0 | 3.01× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.8 | 456.1 | 3.01× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,839.5 | 1,605.0 | 3.02× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,009.4 | 334.7 | 3.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,953.9 | 1,640.5 | 3.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,061.8 | 351.6 | 3.02× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,003.3 | 62,236.9 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 1,051.6 | 348.1 | 3.02× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,036.2 | 62,198.7 | 3.02× faster |
| array equal | 1,024 elements | 1,722.0 | 568.8 | 3.03× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,509.0 | 828.6 | 3.03× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,118.8 | 62,079.7 | 3.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.7 | 351.3 | 3.03× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,754.7 | 2,888.4 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 1,000.4 | 330.0 | 3.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,082.0 | 1,676.0 | 3.03× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,014.1 | 334.4 | 3.03× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,008.0 | 332.2 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,130.8 | 1,031.6 | 3.03× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,325.5 | 62,055.5 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,916.5 | 1,617.5 | 3.04× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,440.2 | 802.4 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,135.1 | 1,030.8 | 3.04× faster |
| integer operator.absolute | 3 elements, int64 | 365.0 | 119.9 | 3.04× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 34,003.1 | 11,171.9 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,015.1 | 333.1 | 3.05× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,047.2 | 999.4 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,114.7 | 365.5 | 3.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 735.2 | 241.0 | 3.05× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,131.3 | 2,664.6 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,159.0 | 1,035.2 | 3.05× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 466,757.9 | 152,886.4 | 3.05× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,413,732.8 | 463,028.6 | 3.05× faster |
| ix | 1,024 elements | 1,915.8 | 627.2 | 3.05× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,131.1 | 9,210.1 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,120.8 | 366.7 | 3.06× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,651.7 | 1,848.5 | 3.06× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,567.3 | 1,820.7 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,107.0 | 362.0 | 3.06× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,572.7 | 1,822.3 | 3.06× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,440.6 | 2,431.7 | 3.06× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,104.8 | 1,013.9 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,016.6 | 331.9 | 3.06× faster |
| sort | 3 elements, non-monotonic | 827.4 | 270.2 | 3.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 468,878.1 | 153,087.6 | 3.06× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,774.6 | 21,786.7 | 3.06× faster |
| fliplr | 3 elements | 395.7 | 129.0 | 3.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,010.7 | 2,610.9 | 3.07× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 471,019.1 | 153,509.9 | 3.07× faster |
| diag | 32 elements | 1,425.0 | 464.0 | 3.07× faster |
| multiply | 1,024 elements | 822.5 | 267.8 | 3.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,063.9 | 346.1 | 3.07× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,981.9 | 24,717.0 | 3.07× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,437.5 | 792.9 | 3.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,212.1 | 2,018.9 | 3.08× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,641.3 | 1,832.0 | 3.08× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,091.8 | 354.5 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,120.0 | 363.0 | 3.09× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,636.0 | 854.2 | 3.09× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,265.8 | 2,026.3 | 3.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,322.4 | 2,366.9 | 3.09× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,629.1 | 1,819.4 | 3.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,231.9 | 153,224.8 | 3.10× faster |
| integer operator.add | 3 elements, int64 | 405.6 | 130.9 | 3.10× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,126.0 | 7,136.8 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,028.0 | 331.5 | 3.10× faster |
| integer operator.multiply | 3 elements, int64 | 404.7 | 130.4 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,166.6 | 1,019.9 | 3.10× faster |
| 3D vector unary plus | pre-existing rows | 367.0 | 118.2 | 3.11× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,018.5 | 2,579.9 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,112.3 | 1,001.2 | 3.11× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,378.2 | 443.3 | 3.11× faster |
| trace | 32 × 32 | 1,109.5 | 356.8 | 3.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,619.6 | 520.8 | 3.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,386.1 | 24,557.7 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,174.0 | 1,984.9 | 3.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,257.2 | 2,332.8 | 3.11× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,739.9 | 1,845.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,930.1 | 1,584.5 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,130.0 | 363.1 | 3.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 812,834.6 | 260,943.4 | 3.11× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,712.3 | 1,833.3 | 3.12× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,763.8 | 136,936.1 | 3.12× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,244.6 | 2,003.3 | 3.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,094.1 | 2,595.5 | 3.12× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 431,888.2 | 138,353.4 | 3.12× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,461.8 | 788.4 | 3.12× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,019.9 | 967.0 | 3.12× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,397.6 | 447.2 | 3.13× faster |
| integer operator.negative | 3 elements, int64 | 376.9 | 120.5 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 433,866.3 | 138,714.5 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,129.0 | 360.9 | 3.13× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 433,625.9 | 138,472.4 | 3.13× faster |
| integer operator.add | 1,024 elements, int64 | 758.3 | 242.1 | 3.13× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,180.5 | 696.0 | 3.13× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 433,219.9 | 138,267.1 | 3.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,255.0 | 400.0 | 3.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.8 | 372.1 | 3.14× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,684.7 | 1,810.8 | 3.14× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.6 | 416.8 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,058.6 | 1,611.0 | 3.14× faster |
| squared length | 1,024 elements | 721.3 | 229.7 | 3.14× faster |
| integer operator.subtract | 1,024 elements, int64 | 757.1 | 240.9 | 3.14× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 988.1 | 314.4 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,147.3 | 1,001.2 | 3.14× faster |
| 2D vector component-wise division | pre-existing rows | 416.8 | 132.6 | 3.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 415,549.0 | 132,156.0 | 3.14× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,547.4 | 2,399.2 | 3.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 777.0 | 246.9 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 382.3 | 121.5 | 3.15× faster |
| Arguments: fromiter count | 512 Python integers | 12,623.3 | 4,009.6 | 3.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,030.3 | 132,440.6 | 3.15× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,570.5 | 2,403.3 | 3.15× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,412.0 | 447.7 | 3.15× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,074.2 | 2,559.9 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,173.5 | 372.1 | 3.15× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.3 | 432.8 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,010.7 | 320.1 | 3.16× faster |
| bool | scalar 3 | 266.5 | 84.2 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,294.6 | 1,988.5 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.9 | 373.9 | 3.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.4 | 416.9 | 3.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,342.3 | 5,791.3 | 3.17× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,126.4 | 2,565.6 | 3.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,802.7 | 46,020.7 | 3.17× faster |
| 2D vector negation | pre-existing rows | 377.4 | 119.1 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,741.6 | 1,179.1 | 3.17× faster |
| copy | 3 elements | 447.2 | 140.9 | 3.17× faster |
| operator.xor | 3 elements | 419.7 | 132.2 | 3.18× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,281.7 | 718.4 | 3.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,190.9 | 46,022.6 | 3.18× faster |
| trace | 1 × 3 | 1,085.0 | 341.4 | 3.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,809.0 | 45,877.0 | 3.18× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 459,985.4 | 144,672.9 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,016.0 | 319.5 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,022.7 | 321.5 | 3.18× faster |
| greater equal | 3 elements | 428.9 | 134.8 | 3.18× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,281.8 | 402.8 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 425.7 | 133.7 | 3.18× faster |
| bool | scalar 1,024 | 268.4 | 84.3 | 3.18× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,167.5 | 1,935.8 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,981.3 | 45,807.3 | 3.19× faster |
| 2D vector subtraction | pre-existing rows | 424.3 | 133.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,405.1 | 2,945.4 | 3.19× faster |
| integer operator.subtract | 3 elements, int64 | 418.5 | 131.0 | 3.19× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,748.3 | 42,790.3 | 3.20× faster |
| integer operator.positive | 3 elements, int64 | 380.7 | 119.1 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,840.7 | 1,513.7 | 3.20× faster |
| 3D vector addition | pre-existing rows | 427.9 | 133.7 | 3.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,763.9 | 2,426.4 | 3.20× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,699.3 | 2,405.6 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,187.0 | 370.6 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,949.7 | 1,544.9 | 3.20× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,800.1 | 15,542.7 | 3.20× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,548.3 | 483.1 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,019.6 | 318.0 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,014.1 | 316.3 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,304.2 | 6,954.0 | 3.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,251.1 | 15,665.7 | 3.21× faster |
| 2D vector addition | pre-existing rows | 426.9 | 133.1 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,785.7 | 1,180.1 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,101.0 | 15,615.3 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,040.1 | 324.1 | 3.21× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 49,999.4 | 15,564.0 | 3.21× faster |
| inner | 1,024 elements | 906.6 | 282.1 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,557.5 | 2,973.6 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,033.1 | 321.4 | 3.21× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,640.3 | 42,504.7 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,173.3 | 5,652.4 | 3.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.5 | 372.7 | 3.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,643.3 | 42,467.7 | 3.22× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,300.4 | 6,926.2 | 3.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.3 | 376.1 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,770.5 | 1,480.3 | 3.22× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,806.8 | 870.0 | 3.23× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,542.9 | 2,337.3 | 3.23× faster |
| unique: return index | 512 elements | 14,458.6 | 4,479.7 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,223.6 | 1,618.4 | 3.23× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,320.2 | 1,028.5 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,267.0 | 5,657.6 | 3.23× faster |
| random.rand | 3 elements | 604.4 | 187.1 | 3.23× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,651.8 | 2,368.0 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,666.7 | 7,012.7 | 3.23× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,518.8 | 6,964.5 | 3.23× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,566.7 | 42,193.0 | 3.24× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,144.6 | 58,099.5 | 3.24× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,932.4 | 1,521.8 | 3.24× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,773.0 | 2,397.6 | 3.24× faster |
| integer operator.positive | 1,024 elements, int64 | 641.4 | 197.8 | 3.24× faster |
| logical not | 1,024 elements | 1,110.9 | 342.5 | 3.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,101.8 | 339.6 | 3.24× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,180.7 | 57,980.8 | 3.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,367.9 | 421.4 | 3.25× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,229.1 | 2,227.1 | 3.25× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,872.9 | 58,174.2 | 3.25× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,577.9 | 2,333.9 | 3.25× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,190.4 | 53,646.4 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.5 | 318.1 | 3.25× faster |
| operator.left shift | 1,024 elements | 875.8 | 269.3 | 3.25× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,024.2 | 622.3 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,030.4 | 316.7 | 3.25× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,398.8 | 53,536.3 | 3.26× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,799.1 | 2,392.8 | 3.26× faster |
| subtract | 1,024 elements | 850.7 | 260.8 | 3.26× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,501.8 | 459.8 | 3.27× faster |
| argwhere | 1,024 elements | 5,431.8 | 1,662.7 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 384.8 | 117.7 | 3.27× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,225.2 | 1,599.0 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,044.3 | 319.5 | 3.27× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,957.2 | 904.6 | 3.27× faster |
| normalize | 1,024 elements | 2,901.5 | 887.5 | 3.27× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,484.4 | 454.0 | 3.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,237.1 | 378.4 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,410.0 | 1,348.6 | 3.27× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,717.8 | 2,358.6 | 3.27× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,962.8 | 905.3 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.1 | 364.9 | 3.27× faster |
| integer operator.less | 3 elements, int64 | 405.6 | 123.9 | 3.27× faster |
| operator.xor | 1,024 elements | 795.6 | 243.0 | 3.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.2 | 431.0 | 3.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.9 | 338.9 | 3.28× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,561.5 | 1,696.1 | 3.28× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 416,376.1 | 126,898.7 | 3.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.2 | 337.9 | 3.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.4 | 415.7 | 3.28× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,074.9 | 1,545.9 | 3.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,568.2 | 782.1 | 3.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,830.4 | 861.9 | 3.28× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,265.2 | 19,261.9 | 3.28× faster |
| operator.right shift | 3 elements | 433.6 | 131.9 | 3.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,481.4 | 2,275.7 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,053.2 | 320.1 | 3.29× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,794.1 | 1,152.6 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.1 | 365.1 | 3.29× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,726.8 | 11,762.9 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,049.7 | 318.7 | 3.29× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,573.8 | 7,155.8 | 3.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,288.6 | 1,605.0 | 3.30× faster |
| where | 3 elements | 816.4 | 247.7 | 3.30× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,597.1 | 1,697.9 | 3.30× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 173,112.4 | 52,508.6 | 3.30× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,504.3 | 11,670.1 | 3.30× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,885.6 | 12,087.6 | 3.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,089.1 | 52,747.3 | 3.30× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.4 | 110.4 | 3.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 927.2 | 280.6 | 3.30× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,961.0 | 896.0 | 3.30× faster |
| hstack | 1,024 elements | 1,914.1 | 578.9 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 415,089.0 | 125,522.0 | 3.31× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,057.0 | 1,528.8 | 3.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.4 | 388.9 | 3.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.5 | 336.0 | 3.31× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,898.9 | 12,059.4 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,107.3 | 1,542.4 | 3.31× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,852.1 | 559.1 | 3.31× faster |
| 3D vector negation | pre-existing rows | 395.4 | 119.3 | 3.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.6 | 337.5 | 3.31× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,619.6 | 790.3 | 3.31× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,615.8 | 487.3 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,198.7 | 361.3 | 3.32× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,867.2 | 2,973.9 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,015.2 | 306.0 | 3.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.4 | 365.5 | 3.32× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,110.0 | 11,772.2 | 3.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,833.1 | 2,357.0 | 3.32× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,738.3 | 6,840.8 | 3.32× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,583.3 | 777.2 | 3.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,124.3 | 338.1 | 3.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,940.6 | 2,386.4 | 3.33× faster |
| integer operator.greater | 3 elements, int64 | 410.6 | 123.4 | 3.33× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,588.2 | 477.1 | 3.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,942.5 | 2,385.5 | 3.33× faster |
| ix | 3 elements | 1,960.7 | 587.9 | 3.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,580.6 | 2,272.4 | 3.34× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,228.0 | 11,755.3 | 3.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 160,823.7 | 48,175.4 | 3.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,254.3 | 166,603.8 | 3.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,841.0 | 4,142.6 | 3.34× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,561.8 | 1,066.0 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,089.2 | 1,523.1 | 3.34× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,044.8 | 611.6 | 3.34× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,760.3 | 165,925.5 | 3.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,986.6 | 166,279.1 | 3.34× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,624.5 | 485.8 | 3.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,413.1 | 1,618.5 | 3.34× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,961.0 | 165,809.0 | 3.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,710.3 | 1,108.5 | 3.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 438.0 | 130.8 | 3.35× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,111.5 | 630.6 | 3.35× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,874.0 | 1,156.5 | 3.35× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,844.7 | 550.6 | 3.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.3 | 363.3 | 3.35× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,539.0 | 1,354.6 | 3.35× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,209.5 | 166,289.4 | 3.35× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,876.9 | 560.0 | 3.35× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,628.0 | 2,275.5 | 3.35× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.7 | 388.8 | 3.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.6 | 387.5 | 3.35× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,569.0 | 1,063.9 | 3.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.2 | 361.3 | 3.36× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,886.1 | 2,052.3 | 3.36× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,803.1 | 165,631.0 | 3.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,878.5 | 4,133.0 | 3.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 439.0 | 130.7 | 3.36× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,350.0 | 7,541.9 | 3.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,607.0 | 773.2 | 3.37× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,673.5 | 2,275.1 | 3.37× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,436.1 | 425.4 | 3.38× faster |
| broadcast arrays | 3 elements | 1,206.5 | 357.1 | 3.38× faster |
| integer operator.less equal | 3 elements, int64 | 420.0 | 124.3 | 3.38× faster |
| cumsum | 1,024 elements | 3,954.9 | 1,170.3 | 3.38× faster |
| Arguments: full like array fill | 8 × 3, float64 | 906.2 | 268.0 | 3.38× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,932,563.9 | 18,891,703.2 | 3.38× faster |
| Output reuse: floor divide | 8 × 3, float64 | 831.3 | 245.5 | 3.39× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,278,277.0 | 967,800.8 | 3.39× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 44,804.0 | 13,221.0 | 3.39× faster |
| array equiv | 1,024 elements | 2,041.4 | 602.4 | 3.39× faster |
| integer operator.equal | 3 elements, int64 | 418.9 | 123.5 | 3.39× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,572.1 | 463.5 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,012.4 | 298.5 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,388.4 | 5,125.1 | 3.39× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,442.5 | 8,375.5 | 3.40× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 44,854.4 | 13,200.0 | 3.40× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,034.1 | 598.6 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,126.0 | 331.2 | 3.40× faster |
| integer operator.not equal | 3 elements, int64 | 421.2 | 123.9 | 3.40× faster |
| integer operator.greater equal | 3 elements, int64 | 421.0 | 123.8 | 3.40× faster |
| rollaxis | 16 × 64 | 637.3 | 187.4 | 3.40× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,700.6 | 13,135.7 | 3.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,822.9 | 6,406.3 | 3.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,119.9 | 328.7 | 3.41× faster |
| rollaxis | 1 × 3 | 636.5 | 186.8 | 3.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,264.1 | 4,478.7 | 3.41× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,129.7 | 331.4 | 3.41× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,728.9 | 800.4 | 3.41× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 22,192.2 | 6,506.9 | 3.41× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,979.1 | 6,443.7 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,017.2 | 298.1 | 3.41× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,904.3 | 13,152.7 | 3.41× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,742.4 | 13,097.3 | 3.42× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,741.4 | 13,096.3 | 3.42× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,794.4 | 13,111.0 | 3.42× faster |
| operator.left shift | 3 elements | 450.0 | 131.6 | 3.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,155.5 | 338.0 | 3.42× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,705.0 | 790.3 | 3.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,520.9 | 1,028.6 | 3.42× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 374,558.0 | 109,327.0 | 3.43× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,872.5 | 546.5 | 3.43× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,458.5 | 717.3 | 3.43× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,832.7 | 826.3 | 3.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.9 | 388.8 | 3.43× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,735.6 | 797.2 | 3.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,726.7 | 5,738.8 | 3.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.6 | 339.6 | 3.44× faster |
| clip | 1,024 elements | 2,674.8 | 778.0 | 3.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,793.4 | 6,331.4 | 3.44× faster |
| copy | 1,024 elements | 724.9 | 210.5 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 386,847.7 | 112,323.8 | 3.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,122.5 | 325.8 | 3.45× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,471.8 | 1,007.4 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,408.0 | 1,569.0 | 3.45× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,248.3 | 1,522.6 | 3.45× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,118.3 | 614.4 | 3.45× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,732.4 | 792.4 | 3.45× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 386,495.9 | 111,908.8 | 3.45× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,866.0 | 540.1 | 3.45× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,953.3 | 2,009.7 | 3.46× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,185.6 | 2,653.6 | 3.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,161.3 | 335.4 | 3.46× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,598.2 | 461.5 | 3.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,429.5 | 1,567.4 | 3.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.1 | 337.8 | 3.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.3 | 388.8 | 3.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,211.2 | 2,658.0 | 3.47× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,892.3 | 545.8 | 3.47× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,206.0 | 2,654.8 | 3.47× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,103.5 | 1,182.8 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,139.4 | 328.0 | 3.47× faster |
| interp.unordered | 1,024 elements | 61,320.1 | 17,652.0 | 3.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,019.5 | 11,520.3 | 3.47× faster |
| Array protocol: contains | 1,024 int64 elements | 1,937.7 | 557.6 | 3.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,502.5 | 1,582.9 | 3.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,734.3 | 5,098.6 | 3.48× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,166.2 | 1,485.1 | 3.48× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,249.1 | 11,562.7 | 3.48× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,249.9 | 11,557.8 | 3.48× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,144.0 | 328.4 | 3.48× faster |
| eye | 2 × 2 | 1,128.5 | 323.9 | 3.48× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,800.2 | 1,089.6 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.0 | 385.9 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,504.0 | 1,577.4 | 3.49× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 372,975.2 | 106,868.8 | 3.49× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,886.6 | 827.1 | 3.49× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,448.6 | 4,711.6 | 3.49× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,418.4 | 9,285.5 | 3.49× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,202.3 | 1,489.7 | 3.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,712.9 | 2,207.4 | 3.49× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,515.4 | 9,305.9 | 3.49× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,802.5 | 1,087.8 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,574.7 | 4,455.1 | 3.50× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,300.8 | 1,516.2 | 3.50× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 46,114.0 | 13,187.0 | 3.50× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,067.1 | 11,450.3 | 3.50× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,775.3 | 792.6 | 3.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,067.9 | 57,388.7 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,145.6 | 326.6 | 3.51× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,780.6 | 792.8 | 3.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,747.4 | 2,493.6 | 3.51× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,118.6 | 57,288.5 | 3.51× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,570.2 | 1,586.3 | 3.51× faster |
| vstack | 1,024 elements | 2,473.4 | 704.3 | 3.51× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 46,163.0 | 13,140.0 | 3.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,594.0 | 41,440.3 | 3.51× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,101.1 | 7,143.2 | 3.51× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,750.1 | 497.9 | 3.51× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,929,415.0 | 548,862.6 | 3.52× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,005.4 | 570.4 | 3.52× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,147.4 | 326.4 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,150.2 | 1,180.1 | 3.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,761.1 | 2,206.4 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,048.7 | 1,151.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 918.1 | 261.0 | 3.52× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,690.6 | 57,321.2 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,140.1 | 1,176.5 | 3.52× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,211.1 | 1,478.7 | 3.52× faster |
| broadcast arrays | 1,024 elements | 1,258.6 | 357.1 | 3.52× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,200.0 | 2,608.4 | 3.53× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 383,174.2 | 108,623.6 | 3.53× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,045.8 | 579.7 | 3.53× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,074.8 | 587.5 | 3.53× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,441.3 | 3,238.9 | 3.53× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,962.6 | 1,121.1 | 3.53× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,937.6 | 56,812.8 | 3.54× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,233.7 | 2,610.3 | 3.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 662.5 | 187.2 | 3.54× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,944.8 | 832.0 | 3.54× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 657.5 | 185.7 | 3.54× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 45,069.2 | 12,726.3 | 3.54× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,979.2 | 840.8 | 3.54× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,955.2 | 56,714.0 | 3.54× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,603.5 | 1,016.8 | 3.54× faster |
| remainder | 1,024 elements | 8,104.8 | 2,285.2 | 3.55× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,258.6 | 2,610.2 | 3.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,033.8 | 56,609.8 | 3.55× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,275.0 | 1,203.7 | 3.55× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,070.5 | 583.0 | 3.55× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,541.5 | 57,007.5 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.1 | 354.7 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,227.4 | 1,186.5 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 920.9 | 258.4 | 3.56× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,042.9 | 56,411.3 | 3.56× faster |
| Array method: max | 1,024 elements | 803.8 | 225.4 | 3.57× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,116.9 | 593.1 | 3.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,038.5 | 2,531.6 | 3.57× faster |
| Output reuse: divide | 8 × 3, float64 | 631.2 | 176.6 | 3.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,264.5 | 1,192.9 | 3.57× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,187.9 | 1,450.2 | 3.58× faster |
| full | 1,024 elements | 1,061.5 | 296.6 | 3.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 585,942.2 | 163,658.8 | 3.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,226.8 | 342.5 | 3.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,178.5 | 328.8 | 3.58× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.0 | 375.1 | 3.59× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 623,115.8 | 173,709.8 | 3.59× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,600.0 | 1,002.4 | 3.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,843.3 | 6,354.7 | 3.59× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,173.8 | 326.4 | 3.60× faster |
| Output reuse: subtract | 8 × 3, float64 | 637.4 | 177.1 | 3.60× faster |
| mod | 1,024 elements | 8,120.3 | 2,255.1 | 3.60× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,273.4 | 1,464.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,189.8 | 330.2 | 3.60× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,015.8 | 1,946.9 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,185.6 | 329.0 | 3.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,825.9 | 506.3 | 3.61× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,181.5 | 327.6 | 3.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,843.4 | 3,281.5 | 3.61× faster |
| Contour: multiply row | 32 × 3, float64 | 1,109.3 | 306.9 | 3.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 661.6 | 182.9 | 3.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,963,621.8 | 542,474.0 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,217.4 | 1,165.0 | 3.62× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,282.5 | 1,457.7 | 3.62× faster |
| flatnonzero | 3 elements | 989.4 | 272.9 | 3.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,234.8 | 1,443.7 | 3.63× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 296,835.8 | 81,839.6 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,859.0 | 5,199.5 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,891.0 | 1,348.4 | 3.63× faster |
| operator.matmul | 1,024 elements | 926.0 | 255.0 | 3.63× faster |
| intp | scalar 1,024 | 301.9 | 83.1 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,940.0 | 1,359.9 | 3.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,301.7 | 1,183.2 | 3.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,431.1 | 1,218.7 | 3.64× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,935.1 | 6,307.8 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,283.3 | 352.9 | 3.64× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,937.0 | 1,907.3 | 3.64× faster |
| Contour: multiply row | 31 × 3, float64 | 1,111.9 | 305.5 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 386,254.5 | 106,107.5 | 3.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.4 | 329.8 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,518.5 | 1,515.8 | 3.64× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,358.9 | 373.2 | 3.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 636.8 | 174.9 | 3.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 661.7 | 181.7 | 3.64× faster |
| eye | 32 × 32 | 1,547.1 | 424.5 | 3.64× faster |
| array equal | 3 elements | 1,264.5 | 347.0 | 3.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 385,697.6 | 105,792.7 | 3.65× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,653.1 | 1,001.1 | 3.65× faster |
| Output reuse: add | 8 × 3, float64 | 641.5 | 175.7 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,520.2 | 1,510.0 | 3.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,539.4 | 7,524.5 | 3.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,253.8 | 342.6 | 3.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,210.1 | 1,423.3 | 3.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.7 | 353.4 | 3.66× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,795.7 | 763.7 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,506.9 | 1,503.7 | 3.66× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 611,479.8 | 166,914.4 | 3.66× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 299,973.8 | 81,870.2 | 3.66× faster |
| Contour: column slice add | 40 × 2, float64 | 956.2 | 260.9 | 3.67× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 878.8 | 239.7 | 3.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,628.2 | 54,425.8 | 3.67× faster |
| Output reuse: multiply | 8 × 3, float64 | 641.6 | 174.9 | 3.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,082.0 | 3,291.3 | 3.67× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,810.8 | 765.5 | 3.67× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,623.9 | 54,633.8 | 3.67× faster |
| matmul | 1,024 elements | 913.0 | 248.5 | 3.67× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,797.3 | 761.1 | 3.68× faster |
| integer divide | 1,024 elements, int64 | 2,401.4 | 653.3 | 3.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,992.5 | 1,358.2 | 3.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,013.0 | 1,363.7 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.0 | 351.7 | 3.68× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,816.4 | 765.8 | 3.68× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,641.0 | 10,217.6 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,545.2 | 1,504.7 | 3.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 573,205.0 | 155,525.4 | 3.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 663.5 | 180.0 | 3.69× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,869.2 | 778.2 | 3.69× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,645.7 | 10,207.4 | 3.69× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,439.2 | 661.3 | 3.69× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,858.2 | 774.5 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,565.0 | 4,217.2 | 3.69× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 377,122.0 | 102,160.4 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,068.3 | 288.9 | 3.70× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,815.2 | 761.4 | 3.70× faster |
| integer true divide | 1,024 elements, int64 | 2,419.1 | 653.9 | 3.70× faster |
| intp | scalar 3 | 300.5 | 81.2 | 3.70× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,902.4 | 784.1 | 3.70× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,862.8 | 773.4 | 3.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,735.0 | 1,819.1 | 3.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,013.8 | 1,354.0 | 3.70× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,120.3 | 16,212.7 | 3.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 639,447.2 | 172,412.2 | 3.71× faster |
| Output reuse: add | 32,768 elements, packed float64 | 20,449.9 | 5,509.4 | 3.71× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,523.8 | 6,335.6 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 719.6 | 193.7 | 3.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,763.0 | 1,819.9 | 3.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,216.6 | 327.3 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 720.9 | 193.7 | 3.72× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,532.8 | 3,096.5 | 3.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,967.5 | 2,407.5 | 3.72× faster |
| Contour: multiply row | 40 × 2, float64 | 1,126.5 | 302.3 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,089.8 | 1,365.8 | 3.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,554.4 | 417.1 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.7 | 1,059.5 | 3.73× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,817.1 | 755.3 | 3.73× faster |
| Output reuse: all | 512 × 3, float64 | 8,706.5 | 2,333.2 | 3.73× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 299,749.0 | 80,300.0 | 3.73× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,892.5 | 774.4 | 3.74× faster |
| Contour: multiply row | 36 × 2, float64 | 1,119.7 | 299.8 | 3.74× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,609.9 | 8,997.8 | 3.74× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,513.9 | 3,079.0 | 3.74× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 302,750.8 | 80,821.8 | 3.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,632.5 | 1,767.4 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,518.2 | 1,203.6 | 3.75× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,025,766.8 | 273,206.0 | 3.75× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,900.8 | 772.6 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 725.1 | 192.9 | 3.76× faster |
| full like | 1,024 elements | 1,264.4 | 336.2 | 3.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,494.0 | 24,052.3 | 3.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,327.8 | 352.9 | 3.76× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,738.6 | 1,525.2 | 3.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,100.0 | 2,417.9 | 3.76× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,302.7 | 611.4 | 3.77× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,939.5 | 779.6 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,268.3 | 1,131.2 | 3.77× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,604.1 | 425.0 | 3.77× faster |
| Output reuse: less equal | 8 × 3, float64 | 628.4 | 166.4 | 3.78× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,399,143.4 | 370,342.7 | 3.78× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,741.7 | 6,548.3 | 3.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,262.0 | 23,882.0 | 3.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,056.0 | 23,821.4 | 3.78× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 593,225.2 | 156,835.0 | 3.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 736.2 | 194.5 | 3.79× faster |
| Contour: multiply row | 47 × 2, float64 | 1,165.8 | 307.7 | 3.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,724.0 | 1,510.1 | 3.79× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,612.7 | 425.4 | 3.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 574,982.0 | 151,517.6 | 3.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,310.7 | 23,797.1 | 3.80× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,761.3 | 3,887.7 | 3.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,134.7 | 2,405.6 | 3.80× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,553.3 | 9,886.0 | 3.80× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,554.3 | 9,885.6 | 3.80× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,174.1 | 309.1 | 3.80× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 183,161.5 | 48,213.1 | 3.80× faster |
| Contour: multiply row | 48 × 2, float64 | 1,172.1 | 308.5 | 3.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,766.6 | 16,243.5 | 3.80× faster |
| copysign | 1,024 elements | 1,358.3 | 357.1 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,695.4 | 1,760.1 | 3.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,802.4 | 1,525.0 | 3.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,278.3 | 1,124.0 | 3.81× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 557,860.0 | 146,557.0 | 3.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,107.1 | 1,078.6 | 3.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,584.8 | 416.0 | 3.81× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,946.5 | 773.1 | 3.81× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,036.8 | 796.4 | 3.81× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,235.3 | 1,635.0 | 3.81× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,660.2 | 3,315.7 | 3.82× faster |
| positive | 1,024 elements | 842.4 | 220.6 | 3.82× faster |
| ptp | 1,024 elements | 2,655.3 | 693.4 | 3.83× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,448.0 | 37,981.3 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,017.8 | 265.7 | 3.83× faster |
| Array method: min | 1,024 elements | 865.6 | 225.9 | 3.83× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 519,646.5 | 135,591.7 | 3.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,117.4 | 38,094.4 | 3.84× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,706.4 | 965.7 | 3.84× faster |
| squared distance | 1,024 elements | 1,829.2 | 476.5 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.6 | 350.0 | 3.84× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,161.4 | 38,070.4 | 3.84× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 612,965.0 | 159,459.6 | 3.84× faster |
| Output reuse: minimum | 8 × 3, float64 | 693.3 | 180.3 | 3.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,861.4 | 1,003.6 | 3.85× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,597.3 | 2,493.0 | 3.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,021.3 | 23,381.0 | 3.85× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,845.4 | 12,670.5 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 521,897.9 | 135,375.6 | 3.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 746.6 | 193.6 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,070.1 | 277.5 | 3.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,128.6 | 5,218.3 | 3.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,457.3 | 23,424.0 | 3.86× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,419.2 | 367.5 | 3.86× faster |
| Arguments: searchsorted right | 512 elements | 1,050.4 | 271.9 | 3.86× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,394.2 | 360.8 | 3.86× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,417.9 | 366.7 | 3.87× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,758.9 | 16,224.4 | 3.87× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,105.6 | 7,523.9 | 3.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,636.5 | 4,296.7 | 3.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,861,527.0 | 480,239.0 | 3.88× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,839.4 | 990.5 | 3.88× faster |
| floor divide | 1,024 elements | 9,096.6 | 2,342.1 | 3.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,207.4 | 23,212.4 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,025.4 | 263.5 | 3.89× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,170.7 | 300.4 | 3.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 659.9 | 169.3 | 3.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,345.4 | 23,180.0 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,197.5 | 1,076.5 | 3.90× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,415.8 | 363.0 | 3.90× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 762,852.6 | 195,439.2 | 3.90× faster |
| array equiv | 3 elements | 1,507.8 | 386.1 | 3.90× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,834.3 | 5,078.0 | 3.91× faster |
| Output reuse: less | 8 × 3, float64 | 646.5 | 165.5 | 3.91× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,234.2 | 16,181.8 | 3.91× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,501.6 | 9,596.7 | 3.91× faster |
| in-place multiply | 1,024 elements | 1,430.4 | 366.0 | 3.91× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,868,591.8 | 478,089.8 | 3.91× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,442.6 | 9,571.9 | 3.91× faster |
| Output reuse: round | 8 × 3, float64 | 980.6 | 250.5 | 3.91× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,513.8 | 9,584.0 | 3.91× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,493.6 | 9,576.0 | 3.92× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,544.9 | 2,948.2 | 3.92× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 5,139,864.0 | 1,311,962.3 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,021.7 | 260.7 | 3.92× faster |
| vecdot | 3 elements | 824.1 | 210.3 | 3.92× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,691.9 | 9,615.7 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,164.1 | 1,062.0 | 3.92× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 183,936.8 | 46,908.8 | 3.92× faster |
| int64 | scalar 1,024 | 324.3 | 82.7 | 3.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 702.6 | 179.1 | 3.92× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,519.9 | 9,562.0 | 3.92× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,710.0 | 8,077.7 | 3.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,610.1 | 7,541.5 | 3.93× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 19,887.2 | 5,064.6 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 652.3 | 166.1 | 3.93× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,688.4 | 938.9 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,343.5 | 1,105.5 | 3.93× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,275.7 | 9,484.3 | 3.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,984.1 | 1,522.5 | 3.93× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,719.3 | 9,593.6 | 3.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 757.9 | 192.8 | 3.93× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,302.8 | 839.8 | 3.93× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,433,274.4 | 364,316.9 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,012.6 | 257.3 | 3.93× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,326.5 | 9,486.0 | 3.93× faster |
| Array method: sum | 1,024 elements | 892.2 | 226.7 | 3.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,846.7 | 15,455.1 | 3.94× faster |
| int64 | scalar 3 | 322.2 | 81.8 | 3.94× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 37,277.8 | 9,465.0 | 3.94× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 37,266.3 | 9,461.8 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,045.1 | 265.3 | 3.94× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 5,174,539.0 | 1,312,652.6 | 3.94× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,304.0 | 9,460.4 | 3.94× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,323.7 | 9,464.6 | 3.94× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,921.4 | 15,446.4 | 3.94× faster |
| argmax | 1,024 elements | 1,179.9 | 299.1 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,037.1 | 262.9 | 3.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 702.0 | 177.9 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,040.8 | 263.5 | 3.95× faster |
| Output reuse: not equal | 8 × 3, float64 | 662.0 | 167.6 | 3.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,395.1 | 7,946.4 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 375,090.5 | 94,885.5 | 3.95× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,451.2 | 78,504.4 | 3.95× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,279.7 | 7,905.4 | 3.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,773.5 | 953.6 | 3.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,902.6 | 4,270.8 | 3.96× faster |
| Output reuse: equal | 8 × 3, float64 | 662.8 | 167.5 | 3.96× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,047.3 | 769.8 | 3.96× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,829.7 | 1,724.1 | 3.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 701.6 | 176.9 | 3.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,131.9 | 537.5 | 3.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,537.3 | 639.6 | 3.97× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,812.0 | 1,716.3 | 3.97× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,124.8 | 1,540.9 | 3.97× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,327.5 | 9,387.9 | 3.98× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,704.0 | 7,968.0 | 3.98× faster |
| Array method: all | 1,024 elements | 1,434.0 | 360.2 | 3.98× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,016.5 | 1,008.8 | 3.98× faster |
| Contour: assign row | 40 × 2, float64 | 282.8 | 71.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,032.1 | 259.1 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,031.2 | 258.8 | 3.98× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,557.9 | 7,916.4 | 3.99× faster |
| diff | 3 elements | 1,930.3 | 483.9 | 3.99× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,243.2 | 94,812.2 | 3.99× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,002.7 | 1,003.3 | 3.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,580.2 | 3,152.3 | 3.99× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,377.6 | 9,364.1 | 3.99× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 382,194.4 | 95,743.6 | 3.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,374.9 | 7,856.8 | 3.99× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,752,731.4 | 1,189,775.2 | 3.99× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,842.8 | 8,220.4 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,043.8 | 260.9 | 4.00× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,485.8 | 9,364.1 | 4.00× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,045.6 | 1,010.6 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 708.2 | 176.8 | 4.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 712.9 | 177.9 | 4.01× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,015.2 | 1,001.9 | 4.01× faster |
| 2D vector cross product | pre-existing rows | 450.0 | 112.2 | 4.01× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,265.2 | 5,549.9 | 4.01× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 384,309.0 | 95,717.1 | 4.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,582.3 | 22,548.3 | 4.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,453.2 | 7,826.9 | 4.02× faster |
| Arguments: full dtype | 8 × 3, int64 | 974.8 | 242.6 | 4.02× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,796.8 | 944.7 | 4.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,999.3 | 3,233.6 | 4.02× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 558,997.3 | 138,964.0 | 4.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,831.2 | 3,189.4 | 4.02× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,568.0 | 389.5 | 4.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,442.0 | 1,351.5 | 4.03× faster |
| ones | 1,024 elements | 1,151.5 | 286.0 | 4.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,172.7 | 22,361.4 | 4.03× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,005.1 | 1,240.9 | 4.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,625.0 | 3,376.2 | 4.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,511.8 | 3,100.3 | 4.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,092.7 | 22,321.6 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,113.5 | 275.6 | 4.04× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,005.6 | 1,238.4 | 4.04× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,252.2 | 8,217.5 | 4.05× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,333.2 | 76,444.4 | 4.05× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,779.5 | 686.7 | 4.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,472.4 | 22,350.7 | 4.05× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,013.5 | 1,238.5 | 4.05× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,038.6 | 503.3 | 4.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,633.5 | 3,118.9 | 4.05× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,626.2 | 648.3 | 4.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,791.3 | 935.8 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,970.0 | 978.9 | 4.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,188.7 | 12,373.7 | 4.06× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,682.3 | 3,124.0 | 4.06× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,763,298.8 | 1,172,992.8 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 889.3 | 218.8 | 4.06× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,733.0 | 76,458.0 | 4.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,842.5 | 945.0 | 4.07× faster |
| Arguments: index range | 512 × 3, float64 | 29,674.1 | 7,296.7 | 4.07× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,769.2 | 926.7 | 4.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 49,971.4 | 12,282.7 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,121.2 | 275.5 | 4.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,783.8 | 3,384.7 | 4.07× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,699.1 | 7,291.8 | 4.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,242.4 | 1,040.8 | 4.08× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 517,288.3 | 126,778.2 | 4.08× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,094.0 | 12,272.7 | 4.08× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,939.3 | 12,234.3 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,398.5 | 832.6 | 4.08× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 511,184.6 | 125,132.0 | 4.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,264.8 | 1,043.9 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 889.0 | 217.6 | 4.09× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 514,635.1 | 125,928.9 | 4.09× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,695,975.8 | 1,148,889.4 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.9 | 928.6 | 4.09× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 511,535.7 | 124,895.7 | 4.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,569.6 | 22,096.3 | 4.10× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,288.5 | 314.1 | 4.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 513,489.6 | 125,147.7 | 4.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,843.6 | 1,179.8 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 930.9 | 226.7 | 4.11× faster |
| Arguments: ones dtype | 8 × 3, int64 | 948.2 | 230.8 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,734.7 | 908.9 | 4.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,071.0 | 21,920.0 | 4.11× faster |
| Arguments: interp period | 512 elements | 17,966.8 | 4,369.2 | 4.11× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,312.5 | 4,695.1 | 4.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,959.6 | 6,307.5 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,297.6 | 21,938.9 | 4.12× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,977,053.6 | 966,261.2 | 4.12× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,243.4 | 7,589.9 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,157.4 | 281.0 | 4.12× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,350.6 | 7,846.9 | 4.12× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,818.6 | 6,253.0 | 4.13× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,145.2 | 3,182.8 | 4.13× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,258.3 | 1,515.3 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,595.0 | 1,354.5 | 4.13× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,890.9 | 941.8 | 4.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,339.0 | 21,867.0 | 4.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,298.6 | 1,040.4 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 949.4 | 229.7 | 4.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,783.9 | 3,093.0 | 4.13× faster |
| repeat | 3 elements | 882.7 | 213.5 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,944.3 | 3,130.4 | 4.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,061.7 | 125,513.6 | 4.14× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,994,347.8 | 965,518.4 | 4.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 559,377.8 | 134,958.6 | 4.14× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,878,858.4 | 453,119.8 | 4.15× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,531.8 | 74,866.4 | 4.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,339,716.0 | 564,068.6 | 4.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,704.8 | 1,133.4 | 4.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,281.5 | 789.8 | 4.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,349.3 | 324.6 | 4.16× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,292.9 | 1,032.2 | 4.16× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,102.3 | 1,466.1 | 4.16× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,488.0 | 838.0 | 4.16× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,705.1 | 409.6 | 4.16× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,365.2 | 1,529.0 | 4.16× faster |
| in-place right shift | 1,024 elements | 1,409.4 | 338.5 | 4.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,220.7 | 4,854.2 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 1,004.9 | 241.1 | 4.17× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,850,147.4 | 443,752.4 | 4.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,921.1 | 1,180.0 | 4.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,798.3 | 3,066.3 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,836.2 | 4,272.9 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 929.0 | 222.5 | 4.18× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,666.0 | 638.5 | 4.18× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,564.0 | 374.5 | 4.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.4 | 1,052.8 | 4.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,773.1 | 1,142.2 | 4.18× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,340,868.4 | 559,951.0 | 4.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,274.8 | 6,284.4 | 4.18× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,466.9 | 2,980.1 | 4.18× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,770.4 | 4,725.9 | 4.18× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 926.1 | 221.4 | 4.18× faster |
| operator.divmod | 1,024 elements | 10,191.1 | 2,434.9 | 4.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,789.2 | 1,144.2 | 4.19× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,424.9 | 817.5 | 4.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,096.0 | 6,226.9 | 4.19× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,442.7 | 344.1 | 4.19× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,909.8 | 932.1 | 4.19× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,461.4 | 825.2 | 4.19× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 160,406.3 | 38,238.2 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,079.4 | 971.6 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,933.7 | 4,269.6 | 4.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,918.4 | 4,740.9 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,279.6 | 304.5 | 4.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,069.7 | 4,772.4 | 4.21× faster |
| Array protocol: iter | 3 int64 elements | 571.3 | 135.8 | 4.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 578,394.0 | 137,475.6 | 4.21× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,631.4 | 9,894.0 | 4.21× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,926.9 | 933.1 | 4.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.5 | 902.8 | 4.21× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,437.8 | 340.9 | 4.22× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,366,849.7 | 323,807.7 | 4.22× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,367,792.6 | 323,974.0 | 4.22× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,092.7 | 7,837.5 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,173.9 | 277.9 | 4.22× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 13,009.7 | 3,079.9 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,659.2 | 2,996.4 | 4.22× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,477.1 | 822.9 | 4.23× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 610,985.6 | 144,455.8 | 4.23× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,682.6 | 633.8 | 4.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,606.6 | 2,976.7 | 4.24× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,658.0 | 9,830.3 | 4.24× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,653.1 | 4,399.1 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 921.2 | 217.1 | 4.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,819.0 | 2,312.8 | 4.25× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,704.8 | 4,405.7 | 4.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,639.2 | 2,976.7 | 4.25× faster |
| integer divmod | 1,024 elements, int64 | 10,181.9 | 2,396.9 | 4.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,313.6 | 779.5 | 4.25× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,785.4 | 3,005.1 | 4.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 928.6 | 218.1 | 4.26× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,750.8 | 4,402.9 | 4.26× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,847.2 | 3,009.1 | 4.27× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,177.0 | 509.5 | 4.27× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,147.2 | 736.4 | 4.27× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,748.2 | 4,383.0 | 4.28× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 571,098.2 | 133,479.4 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 944.4 | 220.6 | 4.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,222.4 | 6,353.0 | 4.28× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,703.7 | 864.1 | 4.29× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,840.7 | 1,829.1 | 4.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,312.4 | 539.4 | 4.29× faster |
| diff | 1,024 elements | 2,612.3 | 609.2 | 4.29× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 555,037.2 | 129,263.8 | 4.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,599.2 | 836.5 | 4.30× faster |
| logical or | 1,024 elements | 1,615.8 | 375.5 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,289.6 | 299.6 | 4.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,388.4 | 1,019.5 | 4.30× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,804.9 | 1,810.1 | 4.31× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,050.4 | 1,634.7 | 4.31× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,871.8 | 1,823.6 | 4.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,864.5 | 2,979.5 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,964.0 | 4,391.6 | 4.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,269.4 | 525.5 | 4.32× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,297.9 | 1,921.2 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,288.8 | 298.4 | 4.32× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,202,644.7 | 278,397.3 | 4.32× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 811.9 | 187.9 | 4.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,509.0 | 811.9 | 4.32× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,062.8 | 1,632.6 | 4.33× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,078.7 | 1,173.8 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,292.5 | 298.7 | 4.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,719.2 | 397.3 | 4.33× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,082.0 | 1,173.9 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,556.5 | 5,209.9 | 4.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,975.9 | 2,072.5 | 4.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 959.3 | 221.5 | 4.33× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,755.3 | 866.8 | 4.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,535.1 | 816.0 | 4.33× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 939.3 | 216.8 | 4.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,296.8 | 1,452.6 | 4.33× faster |
| ones like | 1,024 elements | 1,375.2 | 317.2 | 4.34× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,245.9 | 1,901.6 | 4.34× faster |
| logical xor | 1,024 elements | 1,621.8 | 374.0 | 4.34× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,343.8 | 1,462.6 | 4.34× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 101,533.6 | 23,406.4 | 4.34× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,259.7 | 520.9 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,531.2 | 813.8 | 4.34× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 102,188.3 | 23,544.3 | 4.34× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,103.1 | 1,175.4 | 4.34× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,300.9 | 62,459.1 | 4.34× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 821.5 | 189.1 | 4.35× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,921.6 | 1,822.1 | 4.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,684.4 | 1,307.0 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,187.4 | 62,341.1 | 4.35× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,023,268.6 | 1,154,575.8 | 4.35× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,549.5 | 585.8 | 4.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 946.8 | 217.5 | 4.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,950.7 | 906.8 | 4.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 943.8 | 216.4 | 4.36× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,397.2 | 62,217.7 | 4.36× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,603.7 | 62,254.3 | 4.36× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 975.7 | 223.6 | 4.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,145.0 | 5,759.4 | 4.37× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,550.8 | 584.0 | 4.37× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 102,329.0 | 23,429.0 | 4.37× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,393.8 | 62,106.3 | 4.37× faster |
| Array method: max | 3 elements | 607.8 | 139.0 | 4.37× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,779.1 | 62,166.0 | 4.37× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,217,855.0 | 278,348.0 | 4.38× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 866.5 | 198.0 | 4.38× faster |
| ptp | 3 elements | 2,209.6 | 504.7 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 968.0 | 221.1 | 4.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,402.4 | 1,918.4 | 4.38× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 103,564.0 | 23,642.6 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 964.8 | 220.1 | 4.38× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,228.0 | 4,382.8 | 4.39× faster |
| identity | 2 × 2 | 1,561.2 | 355.7 | 4.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,973.9 | 1,133.0 | 4.39× faster |
| column stack | 3 elements | 1,677.7 | 382.1 | 4.39× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,990.5 | 1,819.8 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,281.6 | 291.7 | 4.39× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 71,298.3 | 16,230.1 | 4.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,098.3 | 7,074.9 | 4.40× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,733.4 | 1,303.7 | 4.40× faster |
| Output reuse: stack | 512 × 3, float64 | 7,097.2 | 1,613.1 | 4.40× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,601.2 | 818.4 | 4.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,482.5 | 336.9 | 4.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,475.1 | 789.5 | 4.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,647.4 | 828.4 | 4.40× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,297.7 | 4,382.3 | 4.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,667.9 | 7,189.4 | 4.40× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 830.0 | 188.4 | 4.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,025.5 | 913.3 | 4.41× faster |
| Output reuse: any | 512 × 3, float64 | 7,853.0 | 1,780.6 | 4.41× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,484.0 | 789.9 | 4.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,190.1 | 7,066.2 | 4.41× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,034.9 | 1,818.7 | 4.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,654.2 | 826.9 | 4.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,054.0 | 5,215.9 | 4.42× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,004.3 | 2,035.1 | 4.42× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,105.4 | 475.8 | 4.43× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,225.1 | 276.6 | 4.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,010.5 | 904.6 | 4.43× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,868.7 | 871.7 | 4.44× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 828.1 | 186.5 | 4.44× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 101,539.4 | 22,843.0 | 4.45× faster |
| logical and | 1,024 elements | 1,681.2 | 378.2 | 4.45× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 55,778.3 | 12,540.8 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,913.4 | 1,104.5 | 4.45× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,524.4 | 2,815.2 | 4.45× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,302.7 | 4,337.7 | 4.45× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,770.2 | 1,746.1 | 4.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,401.5 | 7,041.6 | 4.46× faster |
| integer mod | 1,024 elements, int64 | 8,515.8 | 1,909.3 | 4.46× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,086.6 | 1,812.7 | 4.46× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,756.0 | 71,448.8 | 4.46× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,631.6 | 78,790.4 | 4.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,427.0 | 7,041.9 | 4.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,026.3 | 454.0 | 4.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,041.9 | 681.5 | 4.46× faster |
| integer remainder | 1,024 elements, int64 | 8,503.3 | 1,902.2 | 4.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,236.0 | 1,394.7 | 4.47× faster |
| around | 1,024 elements | 1,439.6 | 321.9 | 4.47× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,754.8 | 78,644.8 | 4.47× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,303.5 | 291.4 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,735.5 | 1,951.6 | 4.48× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 103,959.0 | 23,217.9 | 4.48× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 41,678.6 | 9,301.4 | 4.48× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 104,053.3 | 23,209.3 | 4.48× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,209.6 | 1,831.1 | 4.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,208.5 | 269.5 | 4.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,509.8 | 1,227.9 | 4.49× faster |
| stack | 1,024 elements | 2,801.0 | 624.0 | 4.49× faster |
| moveaxis | 16 × 64 | 2,208.2 | 491.8 | 4.49× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,167.6 | 12,506.1 | 4.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,070.0 | 683.4 | 4.49× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 103,624.0 | 23,062.3 | 4.49× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,913.8 | 71,196.2 | 4.49× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,382.8 | 4,310.8 | 4.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,505.7 | 7,005.7 | 4.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,532.8 | 785.4 | 4.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,133.7 | 1,363.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,823.6 | 1,516.1 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,731.5 | 5,270.9 | 4.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,520.0 | 4,331.8 | 4.51× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,641.2 | 6,129.9 | 4.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 73,164.2 | 16,216.0 | 4.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,923.9 | 1,090.9 | 4.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,220.3 | 6,916.4 | 4.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,709.1 | 821.2 | 4.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,851.0 | 1,516.5 | 4.52× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,149.3 | 9,545.0 | 4.52× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,602.5 | 77,521.3 | 4.52× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,854.4 | 1,515.5 | 4.52× faster |
| 3D vector addition | indexed row, tuple as right operand | 995.2 | 220.0 | 4.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,752.5 | 829.3 | 4.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,493.0 | 1,876.3 | 4.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,326.2 | 6,919.4 | 4.53× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,466,636.2 | 544,612.2 | 4.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,858.8 | 77,462.5 | 4.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,881.9 | 1,959.8 | 4.53× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,857.4 | 1,733.5 | 4.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,531.3 | 778.7 | 4.53× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 42,139.3 | 9,291.7 | 4.54× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,575.5 | 788.3 | 4.54× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 855.0 | 188.5 | 4.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,353.5 | 518.8 | 4.54× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,078.4 | 3,762.3 | 4.54× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 843.5 | 185.6 | 4.55× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,712.1 | 816.6 | 4.55× faster |
| identity | 32 × 32 | 2,056.5 | 452.3 | 4.55× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,873.7 | 1,731.6 | 4.55× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,194.4 | 482.0 | 4.55× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,916.2 | 1,737.5 | 4.56× faster |
| Array method: min | 3 elements | 631.2 | 138.5 | 4.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,029.1 | 6,369.0 | 4.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,829.2 | 1,933.2 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,279.6 | 936.6 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,541.0 | 1,212.0 | 4.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,975.3 | 3,711.6 | 4.57× faster |
| coplanar: integer points | 10,000 elements | 124,443.9 | 27,194.8 | 4.58× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,342.7 | 9,251.3 | 4.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,855.1 | 1,934.5 | 4.58× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 858.0 | 187.4 | 4.58× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,276.0 | 9,215.0 | 4.59× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,428.3 | 2,272.8 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,131.0 | 1,117.5 | 4.59× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,361.7 | 9,000.6 | 4.60× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,584.9 | 779.9 | 4.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,003.6 | 870.7 | 4.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,881.0 | 1,493.9 | 4.61× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,252.9 | 271.9 | 4.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,014.5 | 1,521.0 | 4.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,199.4 | 1,126.4 | 4.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,039.4 | 1,524.9 | 4.62× faster |
| unravel index | 1,024 elements | 15,447.9 | 3,345.0 | 4.62× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,439.0 | 8,967.3 | 4.62× faster |
| meshgrid | two 32-element vectors | 11,898.1 | 2,574.3 | 4.62× faster |
| Array method: sum | 3 elements | 630.3 | 136.4 | 4.62× faster |
| full like | 3 elements | 924.2 | 199.9 | 4.62× faster |
| in-place bitwise or | 1,024 elements | 1,260.4 | 272.4 | 4.63× faster |
| moveaxis | 1 × 3 | 2,220.5 | 479.4 | 4.63× faster |
| argsort | 3 elements, non-monotonic | 1,249.6 | 269.7 | 4.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,863.2 | 1,911.5 | 4.64× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,081.6 | 1,311.3 | 4.64× faster |
| Contour: add row in-place | 31 × 3, float64 | 995.4 | 214.5 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,352.0 | 5,246.5 | 4.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,707.2 | 4,237.9 | 4.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.1 | 1,106.5 | 4.65× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 731,421.2 | 157,119.0 | 4.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,876.1 | 2,979.6 | 4.66× faster |
| around | 3 elements | 1,029.6 | 221.0 | 4.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,292.7 | 1,349.2 | 4.66× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,799.8 | 1,457.0 | 4.67× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,291.4 | 705.1 | 4.67× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 14,459.3 | 3,096.3 | 4.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,726.2 | 3,793.8 | 4.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,557.0 | 2,471.6 | 4.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,989.9 | 425.3 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,285.3 | 3,691.5 | 4.68× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,035.9 | 1,929.6 | 4.68× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,857.3 | 1,250.7 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,207.3 | 1,111.8 | 4.68× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,107,567.4 | 236,457.6 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,905.6 | 3,181.8 | 4.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,254.8 | 267.7 | 4.69× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,478.6 | 38,665.4 | 4.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.4 | 421.6 | 4.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,596.3 | 8,205.0 | 4.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,642.5 | 2,474.3 | 4.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,928.4 | 1,047.1 | 4.71× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,614.0 | 2,467.3 | 4.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,759.2 | 797.7 | 4.71× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,630.9 | 2,467.0 | 4.71× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,468,793.4 | 947,549.8 | 4.72× faster |
| unique: return counts | 512 elements | 13,422.7 | 2,845.5 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,936.4 | 3,161.7 | 4.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,546.4 | 750.3 | 4.73× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,224.8 | 1,315.2 | 4.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,281.0 | 1,960.1 | 4.73× faster |
| in-place bitwise xor | 1,024 elements | 1,311.0 | 276.5 | 4.74× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,945.9 | 8,211.5 | 4.74× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 14,057.5 | 2,960.1 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,267.5 | 4,687.9 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,978.5 | 1,048.0 | 4.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,767.5 | 1,634.9 | 4.75× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,849.8 | 16,172.7 | 4.75× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,268.2 | 16,240.0 | 4.76× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,022.5 | 214.8 | 4.76× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,286.8 | 7,412.0 | 4.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,185.0 | 1,089.1 | 4.76× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,099.3 | 1,909.5 | 4.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,599.7 | 2,853.2 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,961.2 | 1,250.6 | 4.77× faster |
| take | 3 elements | 943.5 | 197.9 | 4.77× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,531,219.6 | 949,902.2 | 4.77× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 206,944.0 | 43,350.1 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,680.4 | 1,608.0 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 741.6 | 155.2 | 4.78× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,204.1 | 1,717.2 | 4.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,852.6 | 387.8 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,347.6 | 491.3 | 4.78× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,499.5 | 38,173.4 | 4.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,660.5 | 1,183.5 | 4.78× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 25,027.0 | 5,226.0 | 4.79× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,306.4 | 3,194.5 | 4.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,023.3 | 1,047.9 | 4.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,964.9 | 1,241.3 | 4.81× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,601.6 | 541.4 | 4.81× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,823.9 | 6,413.9 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,947.5 | 1,235.8 | 4.81× faster |
| integer floor divide | 1,024 elements, int64 | 8,341.0 | 1,732.5 | 4.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,339,036.2 | 485,737.2 | 4.82× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 14,204.7 | 2,949.5 | 4.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 14,150.3 | 2,937.7 | 4.82× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 34,149.1 | 7,088.8 | 4.82× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,342,337.6 | 485,916.0 | 4.82× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,524.4 | 730.9 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,199.6 | 4,603.5 | 4.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,853.7 | 1,213.6 | 4.82× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 209,586.5 | 43,406.3 | 4.83× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,052.4 | 6,425.6 | 4.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,379.5 | 1,319.8 | 4.83× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 76,614.2 | 15,841.4 | 4.84× faster |
| full | 3 elements | 743.5 | 153.4 | 4.85× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,813.3 | 786.7 | 4.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 14,131.5 | 2,915.0 | 4.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,084.8 | 1,048.6 | 4.85× faster |
| argmin | 1,024 elements | 1,182.8 | 243.9 | 4.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,695.3 | 1,586.0 | 4.85× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 165,877.2 | 34,161.0 | 4.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,541.0 | 1,758.9 | 4.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,638.9 | 749.1 | 4.86× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 34,274.4 | 7,055.0 | 4.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,188.3 | 1,066.5 | 4.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,362.4 | 896.6 | 4.87× faster |
| operator.floordiv | 1,024 elements | 8,403.4 | 1,725.7 | 4.87× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 76,776.4 | 15,741.8 | 4.88× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,015.5 | 207.9 | 4.88× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,043.6 | 213.7 | 4.88× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,889.3 | 1,204.2 | 4.89× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,267.7 | 6,390.5 | 4.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,776.4 | 4,654.1 | 4.89× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,048.4 | 214.2 | 4.89× faster |
| array | 1,024 elements | 30,717.5 | 6,273.4 | 4.90× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,883.9 | 996.2 | 4.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,779.0 | 1,992.9 | 4.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,829.0 | 1,187.6 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,922.5 | 1,409.2 | 4.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 207,399.7 | 42,183.7 | 4.92× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,114,633.0 | 428,996.8 | 4.93× faster |
| searchsorted | 3 elements | 933.5 | 189.3 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,723.8 | 3,795.9 | 4.93× faster |
| in-place subtract | 1,024 elements | 1,264.0 | 256.0 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,331.4 | 142,901.8 | 4.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,273.0 | 864.2 | 4.94× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,718.4 | 751.0 | 4.95× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,537.5 | 512.1 | 4.96× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,884.8 | 1,792.5 | 4.96× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,575.4 | 8,786.4 | 4.96× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,530,119.6 | 308,435.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 785.3 | 158.3 | 4.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,723.4 | 750.1 | 4.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,497.0 | 4,733.4 | 4.96× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,383.2 | 479.3 | 4.97× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,039.5 | 209.1 | 4.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,533.1 | 8,749.5 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,803.0 | 1,769.0 | 4.98× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,695.0 | 8,378.8 | 4.98× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,994.2 | 1,204.5 | 4.98× faster |
| repeat | 1,024 elements | 3,015.7 | 605.4 | 4.98× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,444.4 | 1,694.6 | 4.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,385.6 | 879.9 | 4.98× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,443.3 | 8,693.4 | 5.00× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 210,806.7 | 42,183.9 | 5.00× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,277.0 | 8,659.9 | 5.00× faster |
| Array method: any | 3 elements | 1,181.2 | 236.2 | 5.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,263.2 | 852.6 | 5.00× faster |
| 2D vector addition | existing row, tuple as left operand | 743.0 | 148.6 | 5.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,545.6 | 2,907.8 | 5.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,992.1 | 997.8 | 5.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 743.1 | 148.4 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 741.0 | 147.7 | 5.02× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,545,259.3 | 307,980.0 | 5.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 744.6 | 148.3 | 5.02× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,830.4 | 11,902.2 | 5.03× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,984.3 | 1,189.2 | 5.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,411.5 | 876.5 | 5.03× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,638.0 | 2,907.8 | 5.03× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,786.7 | 35,891.1 | 5.04× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,450.2 | 35,805.0 | 5.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,021.9 | 1,591.1 | 5.04× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,821.3 | 1,153.7 | 5.05× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 556,247.6 | 110,023.7 | 5.06× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,147.2 | 1,018.0 | 5.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 344,766.4 | 68,186.5 | 5.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 8,126.6 | 1,606.3 | 5.06× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 165,686.2 | 32,747.9 | 5.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.2 | 751.1 | 5.06× faster |
| round | 1,024 elements | 1,437.8 | 284.1 | 5.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 460,130.1 | 90,841.9 | 5.07× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,731.5 | 1,131.5 | 5.07× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 460,145.8 | 90,829.6 | 5.07× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,337.4 | 7,962.3 | 5.07× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,682.8 | 1,516.5 | 5.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,465.5 | 881.0 | 5.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 738.3 | 145.5 | 5.07× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,701.5 | 1,122.5 | 5.08× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 460,564.0 | 90,668.0 | 5.08× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,288.1 | 1,631.0 | 5.08× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,620.1 | 1,696.0 | 5.08× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 28,808.3 | 5,667.1 | 5.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 345,745.8 | 67,997.6 | 5.08× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 28,874.8 | 5,677.3 | 5.09× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,836.5 | 1,147.4 | 5.09× faster |
| indices | 32 × 32 | 3,438.4 | 675.2 | 5.09× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,294.4 | 1,627.6 | 5.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,666.5 | 914.4 | 5.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,635.9 | 712.0 | 5.11× faster |
| in-place add | 1,024 elements | 1,317.6 | 258.0 | 5.11× faster |
| Contour: bound column add | 40 × 2, float64 | 541.8 | 106.1 | 5.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,094.6 | 1,583.7 | 5.11× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,742.2 | 1,514.4 | 5.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,100.6 | 997.7 | 5.11× faster |
| distance | 1,024 elements | 2,797.2 | 547.1 | 5.11× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,044.9 | 1,181.9 | 5.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 28,866.1 | 5,634.0 | 5.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,399.5 | 4,760.9 | 5.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,177.3 | 1,595.1 | 5.13× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 14,845.0 | 2,894.2 | 5.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 777.4 | 151.6 | 5.13× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,297.2 | 1,617.2 | 5.13× faster |
| 2D vector addition | existing row, tuple as right operand | 747.3 | 145.6 | 5.13× faster |
| in-place bitwise and | 1,024 elements | 1,283.5 | 250.1 | 5.13× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 559,927.4 | 109,031.0 | 5.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 744.3 | 144.9 | 5.14× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,613.5 | 3,036.9 | 5.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,829.4 | 2,689.8 | 5.14× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,554.5 | 6,524.9 | 5.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,566.0 | 692.6 | 5.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,242.5 | 823.7 | 5.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,949.8 | 960.6 | 5.15× faster |
| 3D vector addition | existing row, tuple as left operand | 782.9 | 151.9 | 5.15× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,045,286.4 | 977,195.6 | 5.16× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,425.4 | 469.7 | 5.16× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,104.9 | 2,343.8 | 5.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 41,021.9 | 7,942.1 | 5.17× faster |
| inner | 3 elements | 793.5 | 153.6 | 5.17× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,102.6 | 1,180.5 | 5.17× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,993.9 | 1,545.2 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,353.6 | 8,376.6 | 5.18× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,995.8 | 1,158.2 | 5.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 14,413.5 | 2,784.1 | 5.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,435.0 | 469.8 | 5.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,690.5 | 712.0 | 5.18× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,235.9 | 430.9 | 5.19× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,038.6 | 71,495.2 | 5.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 772.8 | 148.9 | 5.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,415.9 | 1,235.6 | 5.19× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 371,476.6 | 71,488.8 | 5.20× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 784.4 | 150.8 | 5.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 475,290.6 | 91,379.5 | 5.20× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,247.7 | 2,931.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 5,021.4 | 965.1 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,311.0 | 2,941.0 | 5.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,100,856.4 | 979,370.6 | 5.21× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,413.0 | 463.3 | 5.21× faster |
| vstack | 3 elements | 1,873.4 | 359.4 | 5.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 930,093.4 | 178,415.2 | 5.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,703.5 | 902.0 | 5.21× faster |
| 3D vector addition | existing row, tuple as right operand | 778.1 | 149.2 | 5.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 83,830.3 | 16,062.0 | 5.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 788.8 | 151.1 | 5.22× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,567.2 | 71,345.4 | 5.22× faster |
| in-place mod | 3 elements | 969.0 | 185.6 | 5.22× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,744.9 | 1,674.5 | 5.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,889.0 | 936.0 | 5.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 83,818.0 | 16,035.0 | 5.23× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,882,969.6 | 742,057.0 | 5.23× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,453.2 | 468.7 | 5.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,984.6 | 952.3 | 5.23× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,911.2 | 71,199.2 | 5.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,855.0 | 926.9 | 5.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,228.6 | 91,099.1 | 5.24× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,522.4 | 1,626.2 | 5.24× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,074.5 | 1,158.4 | 5.24× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,058.4 | 773.3 | 5.25× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,841.8 | 8,729.6 | 5.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 478,829.4 | 91,158.6 | 5.25× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,426.2 | 8,644.9 | 5.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,265.8 | 431.1 | 5.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,777.9 | 91,241.3 | 5.26× faster |
| Output reuse: clip | 8 × 3, float64 | 2,056.1 | 390.5 | 5.27× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 544,801.7 | 103,441.7 | 5.27× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,587.8 | 680.9 | 5.27× faster |
| linalg.norm | 1,024 elements | 1,296.1 | 245.5 | 5.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 347,589.7 | 65,789.8 | 5.28× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 407,233.1 | 76,859.3 | 5.30× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 977,338.9 | 184,353.8 | 5.30× faster |
| Output reuse: std | 512 × 3, float64 | 30,058.1 | 5,664.8 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,163.9 | 1,538.5 | 5.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,014.4 | 5,655.0 | 5.31× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 485,926.8 | 91,461.6 | 5.31× faster |
| Arguments: index range | 8 × 3, float64 | 2,233.1 | 420.0 | 5.32× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,968.0 | 3,190.5 | 5.32× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 345,615.3 | 64,979.0 | 5.32× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,550.6 | 667.5 | 5.32× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,226.2 | 1,545.3 | 5.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,333.0 | 2,689.4 | 5.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,573.3 | 670.4 | 5.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,651.1 | 2,748.4 | 5.33× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,134.4 | 1,148.7 | 5.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,536.6 | 849.2 | 5.34× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,983.7 | 2,430.0 | 5.34× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,299.4 | 1,553.1 | 5.34× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 552,155.0 | 103,285.0 | 5.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,660.4 | 1,058.2 | 5.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,408.8 | 823.9 | 5.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 793.0 | 148.1 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 31,422.6 | 5,854.7 | 5.37× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,851.6 | 1,276.5 | 5.37× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,753.6 | 1,071.8 | 5.37× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,918.7 | 357.4 | 5.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,729.5 | 1,065.2 | 5.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,980.9 | 368.0 | 5.38× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,328.4 | 1,547.2 | 5.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 930,870.0 | 172,785.2 | 5.39× faster |
| round | 3 elements | 994.1 | 184.1 | 5.40× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,632.0 | 2,331.9 | 5.42× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 928,234.2 | 170,949.4 | 5.43× faster |
| Output reuse: sum | 512 × 3, float64 | 9,172.0 | 1,688.7 | 5.43× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 555,618.0 | 102,246.3 | 5.43× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 553,395.4 | 101,722.3 | 5.44× faster |
| mean: empty rows | 576 elements | 7,719.9 | 1,417.8 | 5.44× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,487.0 | 1,189.3 | 5.45× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,773.8 | 2,338.6 | 5.46× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,877,512.4 | 343,558.0 | 5.46× faster |
| in-place left shift | 1,024 elements | 1,394.1 | 254.9 | 5.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,802.6 | 2,339.4 | 5.47× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,503.5 | 274.5 | 5.48× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,487.0 | 271.5 | 5.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 944,458.8 | 172,372.0 | 5.48× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,805.4 | 1,059.5 | 5.48× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,981.7 | 726.6 | 5.48× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,884.5 | 708.9 | 5.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,504.0 | 3,556.6 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,241.6 | 771.6 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 771.4 | 140.2 | 5.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,264.7 | 16,033.7 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,968.7 | 719.6 | 5.52× faster |
| in-place floor divide | 3 elements | 1,026.1 | 185.9 | 5.52× faster |
| Output reuse: var | 512 × 3, float64 | 29,062.2 | 5,257.7 | 5.53× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,691.2 | 486.6 | 5.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 88,837.6 | 16,046.4 | 5.54× faster |
| zeros like: dtype=bool | 8 elements | 1,139.4 | 205.7 | 5.54× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,715.5 | 489.2 | 5.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,625.3 | 292.4 | 5.56× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,023.6 | 722.8 | 5.57× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,840.6 | 689.1 | 5.57× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,171.4 | 209.9 | 5.58× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,947.7 | 1,782.4 | 5.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,472.1 | 800.6 | 5.59× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,701.4 | 483.6 | 5.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,234.6 | 4,338.1 | 5.59× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,690.0 | 481.3 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 1,163.8 | 208.2 | 5.59× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,707.2 | 484.3 | 5.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,779.6 | 2,281.2 | 5.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,323.9 | 771.8 | 5.60× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,810.6 | 29,932.5 | 5.61× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,432.7 | 611.7 | 5.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,067.7 | 367.8 | 5.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,106.0 | 729.9 | 5.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 4,103.7 | 727.8 | 5.64× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,988.2 | 706.8 | 5.64× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,723.4 | 1,014.2 | 5.64× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,506.3 | 1,152.2 | 5.65× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,503.6 | 266.0 | 5.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,351.8 | 415.8 | 5.66× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,494.1 | 264.0 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,356.4 | 416.1 | 5.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,168.5 | 734.9 | 5.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,562.5 | 58,582.7 | 5.68× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,510.5 | 266.0 | 5.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,100.8 | 1,778.7 | 5.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,717.0 | 3,469.5 | 5.68× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,946.1 | 58,410.3 | 5.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,451.1 | 2,190.4 | 5.68× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 16,294.1 | 2,863.7 | 5.69× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,544.2 | 447.1 | 5.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,870.5 | 4,364.5 | 5.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,023.7 | 706.0 | 5.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,116.9 | 721.5 | 5.71× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,485.1 | 785.7 | 5.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,153.2 | 4,231.1 | 5.71× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,417.5 | 58,033.6 | 5.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,839.8 | 496.9 | 5.72× faster |
| tile | 1,024 elements | 3,067.5 | 536.6 | 5.72× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,309.4 | 57,941.8 | 5.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,336.3 | 1,282.1 | 5.72× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,761.3 | 1,006.1 | 5.73× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,635.6 | 2,206.5 | 5.73× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,245.2 | 566.7 | 5.73× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,445.5 | 2,346.3 | 5.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,774.0 | 483.6 | 5.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,574.4 | 3,583.6 | 5.74× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,790.3 | 1,181.8 | 5.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,463.1 | 776.5 | 5.75× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,539.1 | 441.7 | 5.75× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,518.4 | 264.0 | 5.75× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,516.5 | 263.6 | 5.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,647.0 | 2,196.4 | 5.76× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 902,449.4 | 155,881.4 | 5.79× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,561.5 | 442.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,967.6 | 1,201.5 | 5.80× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 194,652.1 | 33,563.3 | 5.80× faster |
| zeros like: dtype=float | 8 elements | 1,126.5 | 194.2 | 5.80× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,572.7 | 33,477.6 | 5.81× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,582.6 | 960.4 | 5.81× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,126.5 | 5,349.8 | 5.82× faster |
| integer divide | 3 elements, int64 | 871.4 | 149.8 | 5.82× faster |
| Arguments: std correction | 512 × 3, float64 | 31,073.8 | 5,327.3 | 5.83× faster |
| meshgrid | two 3-element vectors | 10,725.2 | 1,838.7 | 5.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,793.0 | 478.8 | 5.83× faster |
| integer true divide | 3 elements, int64 | 873.8 | 149.8 | 5.83× faster |
| zeros like: dtype=int | 8 elements | 1,128.6 | 193.4 | 5.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,419.1 | 757.4 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,059.1 | 1,207.9 | 5.84× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,555.7 | 436.4 | 5.86× faster |
| ones like | 3 elements | 1,042.7 | 178.0 | 5.86× faster |
| Output reuse: stack | 8 × 3, float64 | 2,279.9 | 388.8 | 5.86× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,574.2 | 950.4 | 5.86× faster |
| in-place multiply | 3 elements | 897.6 | 153.0 | 5.87× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,816.0 | 1,161.2 | 5.87× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,760.1 | 640.6 | 5.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,877,133.4 | 490,031.0 | 5.87× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 125,498.0 | 21,366.3 | 5.87× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 125,528.6 | 21,360.0 | 5.88× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,713.4 | 631.9 | 5.88× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,686,848.6 | 967,537.4 | 5.88× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,867.4 | 657.6 | 5.88× faster |
| in-place left shift | 3 elements | 985.5 | 167.5 | 5.88× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,508.4 | 5,347.3 | 5.89× faster |
| Output reuse: prod | 512 × 3, float64 | 8,866.3 | 1,504.2 | 5.89× faster |
| random.randint | 1,024 elements | 11,688.4 | 1,980.8 | 5.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,587.1 | 3,487.5 | 5.90× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,541.9 | 430.2 | 5.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,137.9 | 1,038.1 | 5.91× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 176,567.0 | 29,854.3 | 5.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,132.9 | 698.0 | 5.92× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 646.6 | 109.1 | 5.93× faster |
| in-place add | 3 elements | 989.6 | 166.9 | 5.93× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,778.7 | 55,277.1 | 5.93× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,166.3 | 55,159.6 | 5.93× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,567.1 | 55,171.1 | 5.94× faster |
| in-place bitwise or | 3 elements | 924.5 | 155.5 | 5.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,902.3 | 55,326.5 | 5.94× faster |
| hstack | 3 elements | 1,321.1 | 222.0 | 5.95× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,681.3 | 56,192.3 | 5.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,550.6 | 15,171.6 | 5.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,665.0 | 56,055.0 | 5.97× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,397.7 | 3,915.0 | 5.98× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,110.5 | 1,021.6 | 5.98× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,032.8 | 32,594.4 | 5.98× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 334,921.0 | 55,968.6 | 5.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,164.0 | 1,029.1 | 5.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,249.2 | 542.4 | 5.99× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,420.4 | 737.5 | 5.99× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,698,786.6 | 950,394.6 | 6.00× faster |
| in-place subtract | 3 elements | 968.0 | 161.4 | 6.00× faster |
| Arguments: var correction | 512 × 3, float64 | 30,059.4 | 5,003.1 | 6.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,050.8 | 4,996.1 | 6.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,764.7 | 625.5 | 6.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,211.8 | 533.5 | 6.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,265.3 | 14,957.0 | 6.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,382.4 | 4,204.5 | 6.04× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 647.9 | 107.3 | 6.04× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 337,349.0 | 55,836.8 | 6.04× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,161.0 | 32,291.3 | 6.04× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,223.9 | 1,029.1 | 6.05× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,324.8 | 32,451.2 | 6.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,244.9 | 4,998.6 | 6.05× faster |
| zeros like: dtype=int | 512 elements | 1,376.8 | 227.5 | 6.05× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,340.3 | 14,922.0 | 6.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,270.4 | 539.4 | 6.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,247.7 | 14,886.0 | 6.06× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,084.0 | 508.4 | 6.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,564.1 | 1,078.6 | 6.09× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,518.5 | 577.0 | 6.10× faster |
| in-place bitwise xor | 3 elements | 909.1 | 149.0 | 6.10× faster |
| zeros like: dtype=float | 512 elements | 1,379.3 | 226.0 | 6.10× faster |
| broadcast shapes | 1,024 elements | 1,240.6 | 202.9 | 6.11× faster |
| cross | 1,024 × 3 | 24,566.5 | 4,014.3 | 6.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,913.5 | 4,708.9 | 6.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,911.8 | 311.1 | 6.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,528.0 | 1,062.1 | 6.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,612.0 | 1,075.6 | 6.15× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,536.8 | 1,059.2 | 6.17× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,678.7 | 1,079.4 | 6.19× faster |
| operator.matmul | 3 elements | 802.4 | 129.6 | 6.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,703.7 | 1,081.9 | 6.20× faster |
| in-place true divide | 3 elements | 973.0 | 156.9 | 6.20× faster |
| linspace: dtype=int64 | 512 samples | 7,737.3 | 1,247.4 | 6.20× faster |
| in-place bitwise and | 3 elements | 926.1 | 149.0 | 6.21× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,608.8 | 5,082.9 | 6.22× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 124,731.3 | 20,024.3 | 6.23× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 124,316.7 | 19,954.0 | 6.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,432.6 | 390.4 | 6.23× faster |
| in-place right shift | 3 elements | 934.5 | 149.9 | 6.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,418.3 | 50,448.8 | 6.25× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 316,015.7 | 50,500.6 | 6.26× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,647.6 | 902.2 | 6.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,817,315.4 | 449,662.4 | 6.27× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,749.5 | 50,330.6 | 6.27× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 316,145.5 | 50,370.5 | 6.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,367.5 | 4,193.6 | 6.29× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,619.6 | 893.6 | 6.29× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,834.4 | 1,086.6 | 6.29× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 13,910.5 | 2,211.5 | 6.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,184.1 | 4,953.4 | 6.30× faster |
| Array method: any | 1,024 elements | 1,475.8 | 234.2 | 6.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,740.5 | 4,243.0 | 6.30× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,968.6 | 2,216.4 | 6.30× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,477.2 | 393.0 | 6.30× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,579.5 | 1,041.9 | 6.31× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 14,032.0 | 2,221.5 | 6.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,349.9 | 4,960.4 | 6.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,162.8 | 499.7 | 6.33× faster |
| expand dims | 1,024 elements | 1,378.8 | 217.8 | 6.33× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,487.1 | 234.1 | 6.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,421.5 | 4,944.9 | 6.35× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,805.5 | 284.1 | 6.36× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,998.9 | 2,198.1 | 6.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,727.7 | 9,533.0 | 6.37× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,928.2 | 2,183.5 | 6.38× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,879.5 | 9,542.0 | 6.38× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,693.1 | 4,182.2 | 6.38× faster |
| isneginf | 1,024 elements | 1,800.7 | 282.1 | 6.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,771.0 | 902.9 | 6.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,773.5 | 433.5 | 6.40× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,130.3 | 2,205.8 | 6.41× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,065.5 | 2,192.6 | 6.41× faster |
| logical and: int64 / float scalar | 576 elements | 1,803.0 | 281.0 | 6.42× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,466.6 | 1,474.2 | 6.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,205.7 | 499.2 | 6.42× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 122,378.3 | 19,043.7 | 6.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,725.2 | 1,045.7 | 6.43× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,761.9 | 895.5 | 6.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,052.1 | 318.9 | 6.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,719.7 | 1,976.0 | 6.44× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 122,456.7 | 19,012.7 | 6.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,734.4 | 888.8 | 6.45× faster |
| broadcast to | 1,024 elements | 2,185.9 | 338.3 | 6.46× faster |
| clip | 3 elements | 1,962.2 | 303.6 | 6.46× faster |
| logical and: int64 / int scalar first | 10,000 elements | 14,078.8 | 2,177.9 | 6.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,602.1 | 4,267.6 | 6.47× faster |
| integer operator.true divide | 3 elements, int64 | 892.4 | 137.8 | 6.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,778.8 | 1,973.3 | 6.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,796.9 | 894.9 | 6.48× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,298.5 | 199.9 | 6.49× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,435.8 | 529.0 | 6.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,633.5 | 1,020.4 | 6.50× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,570.8 | 1,009.6 | 6.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,722.4 | 4,255.4 | 6.51× faster |
| fabs | 1,024 elements | 1,862.3 | 285.0 | 6.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,950.5 | 3,817.5 | 6.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,048.9 | 619.4 | 6.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,143.1 | 3,846.0 | 6.54× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,182.1 | 945.1 | 6.54× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,778.3 | 1,036.1 | 6.54× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,630.9 | 1,011.9 | 6.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,995.5 | 608.5 | 6.57× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,440.4 | 219.2 | 6.57× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,180.4 | 940.2 | 6.57× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,143.0 | 1,084.8 | 6.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,523.5 | 3,873.5 | 6.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 13,071.1 | 1,983.3 | 6.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,589.1 | 9,493.1 | 6.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,909.3 | 440.6 | 6.60× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,456.9 | 522.3 | 6.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,042.0 | 4,687.9 | 6.62× faster |
| ones | 3 elements | 861.3 | 130.0 | 6.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,367.6 | 3,827.0 | 6.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,731.7 | 9,460.2 | 6.63× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,422.9 | 968.2 | 6.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,523.2 | 4,750.4 | 6.64× faster |
| broadcast to | 3 elements | 2,180.4 | 328.4 | 6.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,917.6 | 439.4 | 6.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,180.0 | 1,078.9 | 6.65× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,729.2 | 1,009.9 | 6.66× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,276.3 | 941.5 | 6.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,727.8 | 9,548.0 | 6.67× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,255.8 | 25,357.5 | 6.67× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 361,078.0 | 54,091.6 | 6.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,183.2 | 1,075.3 | 6.68× faster |
| broadcast shapes | 3 elements | 1,245.2 | 186.4 | 6.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,734.1 | 1,007.5 | 6.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,791.9 | 416.4 | 6.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,006.5 | 9,542.6 | 6.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,467.0 | 13,480.7 | 6.71× faster |
| logical and: int64 / float scalar first | 576 elements | 1,797.6 | 267.6 | 6.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,642.7 | 690.5 | 6.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,205.6 | 625.5 | 6.72× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,017.0 | 299.7 | 6.73× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,235.6 | 4,615.4 | 6.77× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,954.1 | 288.6 | 6.77× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,214.5 | 1,951.7 | 6.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,659.2 | 688.1 | 6.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,023.3 | 4,581.5 | 6.77× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 126,113.6 | 18,581.0 | 6.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,211.4 | 472.5 | 6.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,080.3 | 13,253.0 | 6.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,023.7 | 13,243.0 | 6.80× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,465.4 | 509.6 | 6.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,157.7 | 4,578.9 | 6.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,416.3 | 13,286.0 | 6.81× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,940.6 | 285.0 | 6.81× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 126,311.4 | 18,510.3 | 6.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,303.6 | 630.5 | 6.83× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,673.0 | 537.5 | 6.83× faster |
| matmul | 3 elements | 825.0 | 120.7 | 6.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,263.1 | 623.1 | 6.84× faster |
| Output reuse: radians | 512 × 3, float64 | 2,401.5 | 350.7 | 6.85× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,978.8 | 9,333.8 | 6.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,283.0 | 478.5 | 6.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,141.9 | 602.6 | 6.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,457.1 | 357.0 | 6.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,729.9 | 396.5 | 6.88× faster |
| all | 1,024 elements | 2,359.3 | 342.5 | 6.89× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,518.8 | 510.3 | 6.90× faster |
| outer | 3 elements | 2,035.9 | 294.3 | 6.92× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,699.6 | 533.1 | 6.94× faster |
| isposinf | 3 elements | 1,627.6 | 234.0 | 6.95× faster |
| logical and: int64 / int scalar | 576 elements | 1,903.8 | 273.8 | 6.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,537.5 | 9,545.2 | 6.97× faster |
| Arguments: unique options | 512 elements | 32,408.5 | 4,648.0 | 6.97× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,981.5 | 427.3 | 6.98× faster |
| Arguments: split axis | 512 × 3, float64 | 6,197.8 | 888.1 | 6.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,231.3 | 176.3 | 6.98× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,662.9 | 380.4 | 7.00× faster |
| isneginf | 3 elements | 1,262.1 | 180.1 | 7.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.5 | 344.7 | 7.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,892.9 | 840.1 | 7.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 66,929.8 | 9,528.4 | 7.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,945.9 | 419.1 | 7.03× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,541.6 | 1,070.1 | 7.05× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,814.0 | 824.7 | 7.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,535.5 | 359.5 | 7.05× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,100.3 | 297.7 | 7.06× faster |
| indices | 2 × 2 | 2,394.3 | 339.0 | 7.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,200.6 | 453.1 | 7.06× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,803.8 | 396.7 | 7.07× faster |
| zeros like | 1,024 elements | 1,301.1 | 183.8 | 7.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,946.5 | 416.1 | 7.08× faster |
| argmin | 3 elements | 965.1 | 136.1 | 7.09× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,036.5 | 287.1 | 7.09× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,814.1 | 677.6 | 7.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,387.0 | 336.0 | 7.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,720.3 | 44,416.4 | 7.11× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,895.1 | 829.0 | 7.11× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,213.4 | 1,013.3 | 7.12× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,188.7 | 1,009.7 | 7.12× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,907.8 | 16,982.2 | 7.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,585.5 | 362.5 | 7.13× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,037.9 | 285.7 | 7.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,635.5 | 369.5 | 7.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,935.5 | 411.4 | 7.14× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,723.7 | 44,310.5 | 7.15× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 8,063.2 | 1,127.8 | 7.15× faster |
| rad2deg | 1,024 elements | 1,735.2 | 242.6 | 7.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,222.7 | 1,008.6 | 7.16× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,413.2 | 336.4 | 7.17× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,766.9 | 23,492.7 | 7.18× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,399.6 | 1,168.8 | 7.19× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,187.1 | 52,307.7 | 7.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,780.8 | 47,900.1 | 7.20× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,962.4 | 4,995.5 | 7.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,724.0 | 377.5 | 7.22× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,833.7 | 35,990.0 | 7.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 34,465.6 | 4,772.6 | 7.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,064.5 | 424.2 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,422.4 | 4,626.7 | 7.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,858.9 | 395.6 | 7.23× faster |
| Array method: mean | 1,024 elements | 2,395.7 | 330.7 | 7.24× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,071.8 | 47,455.8 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,437.5 | 336.0 | 7.26× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,905.3 | 813.5 | 7.26× faster |
| argmax | 3 elements | 979.2 | 134.7 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,649.0 | 1,190.0 | 7.27× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,084.0 | 36,278.0 | 7.28× faster |
| radians | 1,024 elements | 1,774.2 | 243.3 | 7.29× faster |
| linalg.det | 3 × 3 | 2,640.3 | 361.4 | 7.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,755.6 | 377.0 | 7.31× faster |
| deg2rad | 1,024 elements | 1,786.5 | 244.4 | 7.31× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,454.5 | 198.9 | 7.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,550.3 | 46,903.8 | 7.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,591.7 | 1,036.1 | 7.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,525.3 | 43,058.8 | 7.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,906.0 | 396.5 | 7.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,308.5 | 51,299.0 | 7.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 91,833.7 | 12,514.7 | 7.34× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,584.1 | 1,033.2 | 7.34× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,514.2 | 9,192.3 | 7.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,927.2 | 1,079.3 | 7.34× faster |
| degrees | 1,024 elements | 1,797.3 | 244.7 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,803.5 | 381.5 | 7.35× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,902.8 | 12,505.6 | 7.35× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,729.4 | 643.3 | 7.35× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,408.0 | 326.9 | 7.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,928.6 | 1,076.2 | 7.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,826.4 | 383.5 | 7.37× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,813.1 | 42,980.7 | 7.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,993.3 | 1,084.4 | 7.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,114.4 | 46,516.0 | 7.38× faster |
| split | 1,024 elements | 6,704.2 | 908.3 | 7.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,704.1 | 366.4 | 7.38× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,289.3 | 5,857.4 | 7.39× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,467.6 | 51,096.9 | 7.41× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,807.4 | 379.0 | 7.41× faster |
| logical and: int64 / int scalar first | 576 elements | 1,941.4 | 262.0 | 7.41× faster |
| expand dims | 3 elements | 1,368.8 | 184.8 | 7.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,039.0 | 680.0 | 7.41× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,999.0 | 51,136.3 | 7.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,771.0 | 373.0 | 7.43× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,711.7 | 768.2 | 7.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,417.0 | 325.0 | 7.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,012.6 | 1,076.3 | 7.44× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,573.6 | 1,286.0 | 7.44× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,294.3 | 2,456.6 | 7.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,420.1 | 995.7 | 7.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,478.5 | 332.4 | 7.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,442.0 | 327.4 | 7.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,888.0 | 386.5 | 7.47× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,190.3 | 35,352.6 | 7.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,532.0 | 2,613.6 | 7.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,138.1 | 45,715.1 | 7.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,392.9 | 319.4 | 7.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,696.1 | 359.5 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,832.0 | 377.4 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,313.4 | 441.1 | 7.51× faster |
| determinant | 3 × 3 | 2,696.4 | 358.8 | 7.51× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,278.0 | 303.1 | 7.52× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,567.7 | 4,997.3 | 7.52× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,583.0 | 476.1 | 7.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,971.3 | 9,161.4 | 7.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,337.4 | 45,600.1 | 7.53× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,483.4 | 6,437.7 | 7.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,974.0 | 1,191.5 | 7.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,326.0 | 2,565.4 | 7.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,802.5 | 371.5 | 7.54× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,714.9 | 49,886.8 | 7.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,621.7 | 479.4 | 7.55× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,004.9 | 1,059.6 | 7.55× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,971.0 | 1,055.0 | 7.56× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 48,619.2 | 6,433.4 | 7.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,823.4 | 373.5 | 7.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 382,994.7 | 50,599.3 | 7.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,537.4 | 335.0 | 7.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,697.1 | 356.1 | 7.57× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,609.5 | 476.6 | 7.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,730.4 | 360.1 | 7.58× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,602.3 | 45,155.1 | 7.59× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 385,027.2 | 50,716.5 | 7.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,672.0 | 351.5 | 7.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,096.2 | 45,200.7 | 7.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,540.1 | 727.3 | 7.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,735.5 | 359.0 | 7.62× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 262,709.0 | 34,386.7 | 7.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,481.5 | 323.5 | 7.67× faster |
| Arguments: split axis | 8 × 3, float64 | 6,095.2 | 794.6 | 7.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,932.5 | 382.1 | 7.68× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,354.4 | 49,928.6 | 7.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,742.5 | 357.0 | 7.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,725.0 | 354.0 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,528.4 | 328.4 | 7.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,863.9 | 371.9 | 7.70× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,738.0 | 34,247.7 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,633.0 | 341.6 | 7.71× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,868.7 | 34,009.0 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,519.6 | 326.0 | 7.73× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,756.4 | 355.8 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,789.5 | 360.0 | 7.75× faster |
| array split | 1,024 elements | 6,226.4 | 803.4 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,756.0 | 355.5 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,690.9 | 347.0 | 7.75× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,559.6 | 2,907.8 | 7.76× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,223.3 | 4,797.7 | 7.76× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,292.9 | 424.3 | 7.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,618.4 | 594.5 | 7.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.6 | 359.5 | 7.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,915.5 | 374.0 | 7.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,827.0 | 362.5 | 7.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,875.1 | 368.6 | 7.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,751.0 | 352.5 | 7.80× faster |
| Array method: mean | 3 elements | 1,962.5 | 251.4 | 7.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,245.6 | 2,591.5 | 7.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,619.0 | 335.0 | 7.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,368.6 | 2,605.5 | 7.82× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,699.6 | 344.9 | 7.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,745.0 | 350.4 | 7.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,698.0 | 343.9 | 7.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,898.0 | 369.0 | 7.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,697.0 | 343.4 | 7.85× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,155.3 | 33,506.7 | 7.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,598.4 | 330.6 | 7.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,940.0 | 374.0 | 7.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,316.1 | 294.6 | 7.86× faster |
| Output reuse: all | 8 × 3, float64 | 2,037.8 | 259.1 | 7.86× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,743.0 | 33,629.7 | 7.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 342.5 | 7.88× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 265,030.0 | 33,564.6 | 7.90× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,329.4 | 421.6 | 7.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,149.4 | 651.9 | 7.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,945.0 | 625.5 | 7.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,613.4 | 330.2 | 7.92× faster |
| random.uniform | 3 elements | 1,817.7 | 228.7 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,961.0 | 246.6 | 7.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,695.6 | 338.9 | 7.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,752.9 | 346.0 | 7.96× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,392.4 | 1,180.4 | 7.96× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,382.6 | 299.0 | 7.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,539.5 | 318.6 | 7.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,571.6 | 322.6 | 7.97× faster |
| cumsum | 3 elements | 1,445.4 | 181.3 | 7.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,165.9 | 397.1 | 7.97× faster |
| isposinf | 1,024 elements | 2,248.6 | 281.9 | 7.98× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,284.3 | 7,677.1 | 7.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,831.5 | 354.6 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,724.1 | 341.0 | 7.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,305.1 | 288.4 | 7.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,866.5 | 358.6 | 7.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,597.5 | 324.6 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,737.5 | 341.7 | 8.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,834.0 | 353.0 | 8.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,666.4 | 332.0 | 8.03× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,694.9 | 335.5 | 8.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,775.9 | 345.5 | 8.03× faster |
| Arguments: interp period | 8 elements | 10,318.9 | 1,282.0 | 8.05× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,665.3 | 38,335.4 | 8.05× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,962.3 | 38,238.3 | 8.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 311,127.4 | 38,628.5 | 8.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,374.0 | 667.1 | 8.06× faster |
| unique: return index | 8 elements | 5,617.6 | 696.0 | 8.07× faster |
| Arguments: isclose atol | 512 × 3, float64 | 20,064.4 | 2,485.7 | 8.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,761.0 | 342.0 | 8.07× faster |
| linspace: dtype=bool | 512 samples | 7,081.4 | 876.4 | 8.08× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 310,222.4 | 38,354.1 | 8.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,782.0 | 467.4 | 8.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,999.0 | 370.5 | 8.09× faster |
| outer | 1,024 elements | 12,457.1 | 1,537.5 | 8.10× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,297.7 | 282.6 | 8.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,835.5 | 348.5 | 8.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,669.4 | 328.1 | 8.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,694.5 | 331.1 | 8.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,767.7 | 340.0 | 8.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,776.5 | 341.0 | 8.14× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,765.6 | 585.1 | 8.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,738.0 | 336.1 | 8.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,940.9 | 483.6 | 8.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,701.5 | 330.9 | 8.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,079.0 | 377.1 | 8.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,664.5 | 326.1 | 8.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,711.4 | 331.4 | 8.18× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,762.0 | 337.6 | 8.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,917.5 | 356.6 | 8.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,807.5 | 343.0 | 8.19× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 20,293.7 | 2,478.7 | 8.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,933.1 | 358.1 | 8.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,806.0 | 342.5 | 8.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,843.4 | 347.0 | 8.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,811.5 | 343.0 | 8.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,306.0 | 281.3 | 8.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,203.2 | 390.5 | 8.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,610.6 | 317.9 | 8.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,817.5 | 343.0 | 8.22× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,628.9 | 319.9 | 8.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,796.9 | 582.4 | 8.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.5 | 313.5 | 8.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,918.5 | 354.0 | 8.24× faster |
| amax | 1,024 elements | 1,723.1 | 209.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,749.0 | 332.9 | 8.26× faster |
| Output reuse: sum | 8 × 3, float64 | 2,034.9 | 246.4 | 8.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,766.4 | 7,599.0 | 8.26× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,011.9 | 364.6 | 8.26× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,944.5 | 476.5 | 8.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,733.5 | 330.2 | 8.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,681.5 | 323.9 | 8.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,085.0 | 614.0 | 8.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,418.5 | 292.0 | 8.28× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,892.1 | 469.6 | 8.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,699.1 | 325.5 | 8.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,915.5 | 351.5 | 8.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,115.6 | 375.0 | 8.31× faster |
| stack | 3 elements | 2,025.2 | 243.7 | 8.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,105.5 | 373.5 | 8.32× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,821.1 | 219.0 | 8.32× faster |
| amin | 1,024 elements | 1,730.9 | 208.1 | 8.32× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,662.1 | 199.8 | 8.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,722.0 | 327.0 | 8.32× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,004.0 | 360.5 | 8.33× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 181,315.1 | 21,748.9 | 8.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,753.0 | 330.0 | 8.34× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 25,566.4 | 3,063.4 | 8.35× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,617.9 | 313.5 | 8.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,753.0 | 329.6 | 8.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,306.3 | 276.0 | 8.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,310.9 | 276.4 | 8.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,622.5 | 313.6 | 8.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,851.5 | 340.5 | 8.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,521.8 | 300.6 | 8.39× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,873.0 | 342.0 | 8.40× faster |
| Output reuse: any | 8 × 3, float64 | 1,997.6 | 237.2 | 8.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,640.5 | 313.5 | 8.42× faster |
| diagflat | 32 elements | 4,536.7 | 538.6 | 8.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,960.0 | 351.1 | 8.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,977.9 | 353.1 | 8.43× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 180,946.7 | 21,454.1 | 8.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,988.4 | 354.0 | 8.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,794.5 | 330.9 | 8.45× faster |
| linspace: dtype=int64 | 8 samples | 6,254.8 | 739.9 | 8.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,791.1 | 330.2 | 8.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,646.4 | 312.9 | 8.46× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,859.5 | 337.6 | 8.47× faster |
| dot | 3 elements | 555.5 | 65.6 | 8.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,017.0 | 356.0 | 8.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,433.3 | 640.2 | 8.49× faster |
| 3D vector dot product | pre-existing rows | 553.7 | 65.2 | 8.49× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,961.9 | 1,407.9 | 8.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,489.9 | 43,910.9 | 8.51× faster |
| interp.periodic | 3 elements | 10,083.9 | 1,185.3 | 8.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,660.1 | 312.5 | 8.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,864.0 | 43,888.7 | 8.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,024.0 | 43,903.0 | 8.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,743.0 | 321.5 | 8.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,417.1 | 43,766.7 | 8.53× faster |
| sum | 1,024 elements | 1,818.2 | 212.8 | 8.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,977.9 | 348.5 | 8.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,812.5 | 43,733.0 | 8.55× faster |
| 2D vector dot product | pre-existing rows | 559.0 | 65.4 | 8.55× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,830.8 | 43,711.7 | 8.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,486.1 | 640.5 | 8.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,992.0 | 349.0 | 8.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,615.0 | 305.0 | 8.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,970.7 | 229.2 | 8.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,658.5 | 309.0 | 8.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,622.2 | 188.5 | 8.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,708.9 | 314.6 | 8.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,761.4 | 552.0 | 8.63× faster |
| Arguments: allclose atol | 512 × 3, float64 | 22,823.0 | 2,645.7 | 8.63× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,482.1 | 403.5 | 8.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,822.5 | 327.0 | 8.63× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 22,790.2 | 2,639.6 | 8.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,697.5 | 312.0 | 8.65× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,249.8 | 1,298.5 | 8.66× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 180,864.9 | 20,860.4 | 8.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,064.0 | 583.9 | 8.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,874.5 | 331.4 | 8.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,338.7 | 384.9 | 8.67× faster |
| split | 3 elements | 5,882.8 | 677.7 | 8.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 181,246.1 | 20,837.5 | 8.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,823.5 | 324.4 | 8.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,934.5 | 337.0 | 8.71× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,112.2 | 356.1 | 8.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,877.9 | 328.1 | 8.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,985.1 | 340.2 | 8.78× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,803.0 | 1,344.9 | 8.78× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,251.8 | 370.2 | 8.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,835.9 | 1,347.1 | 8.79× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,092.4 | 693.2 | 8.79× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,493.7 | 397.3 | 8.79× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,635.4 | 299.7 | 8.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,891.4 | 327.5 | 8.83× faster |
| Output reuse: amax | 8 × 3, float64 | 2,226.1 | 251.9 | 8.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,350.7 | 378.6 | 8.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,664.5 | 301.1 | 8.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,715.5 | 757.5 | 8.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,238.8 | 252.0 | 8.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,774.5 | 35,404.7 | 8.89× faster |
| zeros like | 3 elements | 1,033.0 | 116.0 | 8.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,837.0 | 318.5 | 8.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,644.2 | 184.2 | 8.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,978.5 | 332.9 | 8.95× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,979.5 | 332.5 | 8.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,414.5 | 603.5 | 8.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,226.9 | 2,474.5 | 8.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,806.4 | 311.4 | 9.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,994.4 | 332.0 | 9.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,827.0 | 1,310.1 | 9.03× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,972.4 | 329.0 | 9.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,559.6 | 283.2 | 9.04× faster |
| diagflat | 3 elements | 3,905.9 | 432.0 | 9.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,956.0 | 768.9 | 9.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,626.5 | 400.0 | 9.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,581.6 | 284.4 | 9.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,718.2 | 6,799.2 | 9.08× faster |
| Array method: all | 3 elements | 1,154.9 | 127.0 | 9.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,751.4 | 631.5 | 9.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,604.9 | 394.3 | 9.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,996.9 | 2,508.4 | 9.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,614.5 | 34,298.7 | 9.17× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,113.9 | 17,344.4 | 9.17× faster |
| array split | 3 elements | 5,384.5 | 586.9 | 9.17× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,627.5 | 17,281.1 | 9.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 315,250.4 | 34,296.2 | 9.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,581.9 | 6,697.5 | 9.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,031.9 | 329.6 | 9.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,638.5 | 177.8 | 9.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,770.0 | 408.4 | 9.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,789.6 | 407.1 | 9.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,448.5 | 2,515.0 | 9.32× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 39,995.4 | 4,287.2 | 9.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,244.7 | 44,301.3 | 9.35× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,456.1 | 35,445.0 | 9.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,968.3 | 44,200.5 | 9.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,315.1 | 44,180.4 | 9.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,731.6 | 2,526.4 | 9.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,984.0 | 955.5 | 9.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,466.7 | 2,167.6 | 9.44× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,886.7 | 43,808.5 | 9.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,980.5 | 43,815.1 | 9.45× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,116.5 | 43,817.1 | 9.45× faster |
| 2D vector squared length | pre-existing rows | 639.5 | 67.6 | 9.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,719.5 | 921.0 | 9.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,593.1 | 6,817.3 | 9.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,470.7 | 2,159.9 | 9.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,963.0 | 417.9 | 9.48× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,770.2 | 1,129.1 | 9.54× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,208.4 | 34,476.6 | 9.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,767.7 | 1,125.1 | 9.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,045.3 | 6,063.4 | 9.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,619.7 | 691.4 | 9.57× faster |
| squared length | 3 elements | 654.1 | 68.2 | 9.60× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,843.7 | 1,233.5 | 9.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,276.6 | 6,689.9 | 9.61× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,787.9 | 1,122.4 | 9.61× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,608.7 | 5,986.2 | 9.62× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,261.1 | 34,407.2 | 9.63× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,996.4 | 34,364.4 | 9.66× faster |
| 3D vector squared length | pre-existing rows | 656.8 | 67.8 | 9.69× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,089.6 | 34,262.5 | 9.69× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,624.8 | 167.5 | 9.70× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,989.0 | 2,877.7 | 9.73× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,998.5 | 308.2 | 9.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,491.9 | 460.5 | 9.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,443.0 | 455.4 | 9.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,403.3 | 6,076.8 | 9.78× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,980.4 | 201.9 | 9.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,872.7 | 1,208.6 | 9.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,209.1 | 326.5 | 9.83× faster |
| tile | 3 elements | 2,499.7 | 253.8 | 9.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,952.0 | 5,982.7 | 9.85× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,769.5 | 281.0 | 9.86× faster |
| prod | 3 elements | 1,477.7 | 149.9 | 9.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,136.9 | 317.6 | 9.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 59,602.0 | 5,997.8 | 9.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,348.9 | 437.5 | 9.94× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,540.1 | 657.1 | 9.95× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,683.1 | 1,173.1 | 9.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,340.1 | 434.6 | 9.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,081.3 | 6,275.3 | 10.05× faster |
| isclose | 1,024 elements | 17,789.0 | 1,769.0 | 10.06× faster |
| linspace: dtype=bool | 8 samples | 6,012.1 | 597.5 | 10.06× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,613.4 | 256.8 | 10.18× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,493.6 | 6,332.2 | 10.19× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,988.9 | 194.8 | 10.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,978.3 | 193.5 | 10.22× faster |
| cumprod | 3 elements | 1,454.5 | 142.2 | 10.23× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,821.5 | 1,154.6 | 10.24× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,820.4 | 1,056.1 | 10.25× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,841.6 | 1,056.8 | 10.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,389.1 | 329.9 | 10.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,806.9 | 1,051.5 | 10.28× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,777.6 | 463.5 | 10.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,226.6 | 408.4 | 10.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,204.0 | 405.0 | 10.38× faster |
| allclose | 1,024 elements | 19,638.4 | 1,887.2 | 10.41× faster |
| argwhere | 3 elements | 2,071.2 | 199.0 | 10.41× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,954.7 | 283.4 | 10.42× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,947.6 | 857.2 | 10.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,536.7 | 431.1 | 10.52× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,891.7 | 749.2 | 10.53× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,256.2 | 309.1 | 10.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,632.5 | 344.0 | 10.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,291.5 | 405.5 | 10.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,327.9 | 44,054.5 | 10.59× faster |
| linspace: endpoint=False | 512 samples | 5,238.3 | 494.3 | 10.60× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,788.5 | 43,994.2 | 10.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,714.5 | 349.9 | 10.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,202.8 | 43,993.7 | 10.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,178.6 | 43,954.0 | 10.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,264.5 | 306.5 | 10.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,528.0 | 518.5 | 10.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,209.5 | 43,890.7 | 10.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,292.0 | 402.0 | 10.68× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,172.3 | 43,901.0 | 10.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,238.1 | 302.9 | 10.69× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 26,419.2 | 2,469.6 | 10.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,408.1 | 410.5 | 10.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,896.0 | 641.9 | 10.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,469.3 | 4,882.3 | 10.75× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,486.7 | 4,877.3 | 10.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,300.7 | 2,528.1 | 10.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,405.6 | 315.2 | 10.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,519.4 | 787.0 | 10.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,949.4 | 2,017.1 | 10.88× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,038.1 | 6,338.9 | 10.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,080.1 | 374.5 | 10.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,358.5 | 400.0 | 10.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,368.4 | 309.0 | 10.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,192.1 | 292.6 | 10.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,844.5 | 626.1 | 10.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,702.8 | 794.6 | 10.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,064.5 | 459.0 | 11.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,817.5 | 1,971.5 | 11.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,299.0 | 474.5 | 11.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,305.4 | 1,995.1 | 11.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,296.3 | 13,781.4 | 11.20× faster |
| mean | 1,024 elements | 2,791.1 | 248.3 | 11.24× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,858.3 | 698.9 | 11.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,371.1 | 2,070.6 | 11.29× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,992.6 | 6,269.2 | 11.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,075.0 | 2,036.2 | 11.33× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,332.7 | 13,604.7 | 11.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,157.6 | 540.4 | 11.39× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,070.1 | 444.2 | 11.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,831.9 | 247.0 | 11.46× faster |
| linspace: retstep=True | 512 samples | 5,866.0 | 509.0 | 11.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,576.1 | 482.4 | 11.56× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,754.0 | 324.5 | 11.57× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,371.3 | 463.4 | 11.59× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,481.6 | 557.1 | 11.63× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,762.8 | 322.1 | 11.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,003.0 | 62,199.1 | 11.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,791.0 | 62,156.4 | 11.79× faster |
| linspace | 1,024 elements | 6,086.1 | 516.1 | 11.79× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,721.5 | 62,043.9 | 11.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 733,652.2 | 62,137.0 | 11.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,105.3 | 431.9 | 11.82× faster |
| linspace: endpoint=False | 8 samples | 4,492.9 | 379.4 | 11.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,110.1 | 515.6 | 11.85× faster |
| roll | 1,024 elements | 6,731.0 | 567.6 | 11.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,077.0 | 1,846.9 | 11.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,430.5 | 452.5 | 12.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,163.2 | 1,840.0 | 12.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,499.9 | 372.1 | 12.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,006.0 | 412.0 | 12.15× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,660.7 | 383.2 | 12.16× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,532.9 | 208.1 | 12.17× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,432.0 | 6,759.2 | 12.20× faster |
| Arguments: size axis | 512 × 3, float64 | 1,965.0 | 160.3 | 12.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,011.3 | 408.5 | 12.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,256.8 | 1,644.9 | 12.32× faster |
| amin | 3 elements | 1,493.2 | 121.2 | 12.32× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,021.1 | 163.7 | 12.34× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,114.4 | 12,881.9 | 12.35× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,065.7 | 167.1 | 12.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,155.0 | 414.4 | 12.44× faster |
| amax | 3 elements | 1,512.5 | 121.4 | 12.46× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,262.0 | 1,616.8 | 12.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,357.1 | 347.2 | 12.55× faster |
| Arguments: size axis | 8 × 3, float64 | 1,880.1 | 149.3 | 12.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,310.5 | 1,532.4 | 12.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,525.4 | 1,536.4 | 12.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,096.5 | 1,489.5 | 12.82× faster |
| linspace: dtype=float64 | 512 samples | 6,412.3 | 498.6 | 12.86× faster |
| in-place mod | 1,024 elements | 9,167.5 | 711.9 | 12.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,521.0 | 350.9 | 12.88× faster |
| sum | 3 elements | 1,523.9 | 117.9 | 12.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,991.4 | 1,537.4 | 13.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,179,333.4 | 398,152.8 | 13.01× faster |
| linspace: retstep=True | 8 samples | 5,103.7 | 391.4 | 13.04× faster |
| any | 3 elements | 1,978.9 | 151.3 | 13.08× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,954.3 | 374.5 | 13.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,236.3 | 6,767.3 | 13.33× faster |
| Output reuse: mean | 512 × 3, float64 | 30,093.0 | 2,255.6 | 13.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,949.2 | 2,738.7 | 13.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,485.4 | 406.5 | 13.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,975.8 | 54,485.4 | 13.51× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,012.0 | 54,382.3 | 13.53× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,834,790.6 | 800,551.0 | 13.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 174,605.8 | 12,871.4 | 13.57× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 31,670.8 | 2,328.8 | 13.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,215.1 | 383.1 | 13.61× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,545,365.2 | 406,205.8 | 13.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,496.4 | 910.9 | 13.72× faster |
| roll | 3 elements | 6,022.4 | 438.1 | 13.75× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,901.8 | 1,513.8 | 13.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,623.0 | 405.5 | 13.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,309.5 | 310.0 | 13.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,033.6 | 433.6 | 13.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 281,421.0 | 20,102.4 | 14.00× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 30,176.4 | 2,146.8 | 14.06× faster |
| 3D vector squared distance | pre-existing rows | 1,107.6 | 78.7 | 14.07× faster |
| squared distance | 3 elements | 1,113.3 | 79.1 | 14.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,847.4 | 910.1 | 14.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,577.1 | 323.8 | 14.14× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,873.6 | 1,476.0 | 14.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,286.0 | 441.4 | 14.24× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,393,353.0 | 799,921.8 | 14.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,957.7 | 905.4 | 14.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,447.0 | 380.6 | 14.31× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,067.9 | 213.8 | 14.35× faster |
| nanmax | 1,024 elements, finite/NaN | 3,190.2 | 221.3 | 14.42× faster |
| linalg.norm | 3 elements | 1,182.4 | 81.9 | 14.43× faster |
| linspace: dtype=float64 | 8 samples | 5,500.6 | 380.0 | 14.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,143.5 | 354.5 | 14.51× faster |
| unique: axis=0, return counts | 512 × 2 | 200,119.7 | 13,781.3 | 14.52× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 30,494.1 | 2,094.4 | 14.56× faster |
| 3D vector length (norm) | pre-existing rows | 1,183.7 | 81.3 | 14.56× faster |
| 2D vector length (norm) | pre-existing rows | 1,178.5 | 80.9 | 14.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,162.6 | 422.0 | 14.60× faster |
| nanmin | 1,024 elements, finite/NaN | 3,243.3 | 222.0 | 14.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,182.4 | 1,242.5 | 14.63× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,816.1 | 44,464.7 | 14.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,197.9 | 44,484.9 | 14.66× faster |
| 2D vector squared distance | pre-existing rows | 1,143.8 | 77.8 | 14.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,019.9 | 44,401.1 | 14.71× faster |
| Arguments: unique equal nan | 8 elements | 9,555.7 | 649.7 | 14.71× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,556.4 | 44,180.7 | 14.75× faster |
| distance | 3 elements | 1,804.5 | 122.1 | 14.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,790.8 | 43,934.7 | 14.81× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,406.0 | 904.9 | 14.81× faster |
| 2D vector distance | pre-existing rows | 1,779.9 | 120.1 | 14.82× faster |
| 3D vector distance | pre-existing rows | 1,801.9 | 121.4 | 14.85× faster |
| mean | 3 elements | 2,401.2 | 161.7 | 14.85× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,605.3 | 43,956.2 | 14.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,005.6 | 402.9 | 14.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,928.5 | 397.0 | 14.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 181,051.3 | 12,079.5 | 14.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,254.5 | 1,284.5 | 14.99× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,224.0 | 5,580.0 | 15.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,673.5 | 375.0 | 15.13× faster |
| random.randint | 3 elements | 4,272.7 | 281.9 | 15.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,348.0 | 351.9 | 15.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,662.0 | 369.5 | 15.32× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,135.4 | 2,487.9 | 15.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,288.8 | 1,127.6 | 15.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,761.0 | 375.4 | 15.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,162.8 | 400.9 | 15.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 393.6 | 15.37× faster |
| Output reuse: var | 8 × 3, float64 | 10,267.3 | 665.6 | 15.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,088.2 | 329.6 | 15.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,599.0 | 360.4 | 15.53× faster |
| unique: axis=0, return index | 512 × 2 | 211,897.9 | 13,624.3 | 15.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,055.0 | 388.5 | 15.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,548.6 | 354.0 | 15.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,129.4 | 327.0 | 15.69× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,633.4 | 864.5 | 15.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,404.0 | 1,165.4 | 15.79× faster |
| any | 1,024 elements | 2,370.6 | 150.0 | 15.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,944.5 | 439.0 | 15.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,367.3 | 339.0 | 15.83× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 86,300.3 | 5,446.1 | 15.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,998.4 | 1,195.6 | 15.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,209.3 | 327.4 | 15.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,809.6 | 425.0 | 16.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,938.5 | 369.4 | 16.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 900,041.4 | 55,975.0 | 16.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,726.6 | 356.0 | 16.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,954.5 | 368.9 | 16.14× faster |
| Output reuse: std | 8 × 3, float64 | 10,823.9 | 670.6 | 16.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,951.4 | 368.0 | 16.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,952.4 | 858.9 | 16.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,229.0 | 321.0 | 16.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,434.0 | 331.4 | 16.40× faster |
| normalize | 3 elements | 1,984.4 | 120.7 | 16.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 918,108.4 | 55,829.6 | 16.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 234,545.0 | 14,251.8 | 16.46× faster |
| Output reuse: mean | 8 × 3, float64 | 7,370.4 | 447.5 | 16.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,811.9 | 348.1 | 16.70× faster |
| linspace | 3 elements | 4,699.3 | 278.0 | 16.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,738.5 | 339.5 | 16.90× faster |
| 3D vector normalization | pre-existing rows | 2,028.9 | 120.0 | 16.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,810.9 | 343.7 | 16.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.0 | 337.5 | 16.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,815.7 | 398.1 | 17.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,042.5 | 351.9 | 17.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,038.0 | 292.3 | 17.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,139.4 | 355.0 | 17.30× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 960,643.0 | 55,524.6 | 17.30× faster |
| nanmin | 3 elements, finite/NaN | 2,829.1 | 163.2 | 17.34× faster |
| 2D vector normalization | pre-existing rows | 2,049.6 | 117.8 | 17.40× faster |
| nanmax | 3 elements, finite/NaN | 2,785.3 | 159.8 | 17.43× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,004.3 | 171.2 | 17.55× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,757.9 | 325.0 | 17.72× faster |
| all | 3 elements | 1,937.7 | 108.9 | 17.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 984,084.6 | 55,170.2 | 17.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,346.1 | 844.9 | 18.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,085.0 | 719.6 | 18.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,195.6 | 824.5 | 18.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,404.5 | 401.1 | 18.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,259.0 | 653.4 | 18.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,321.5 | 387.9 | 18.87× faster |
| Output reuse: amax | 512 × 3, float64 | 18,988.4 | 991.7 | 19.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,938.5 | 675.0 | 19.17× faster |
| Output reuse: amin | 512 × 3, float64 | 19,104.0 | 991.4 | 19.27× faster |
| random.seed | seed value | 1,460.3 | 74.7 | 19.54× faster |
| unique: return counts | 8 elements | 10,131.2 | 513.7 | 19.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,983.6 | 708.0 | 19.75× faster |
| sum | 128 values, packed bool | 2,179.7 | 110.0 | 19.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,919.4 | 649.5 | 19.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,088.5 | 542.2 | 20.45× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,443.3 | 1,043.3 | 20.55× faster |
| Arguments: var correction | 8 × 3, float64 | 10,873.6 | 526.4 | 20.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,983.0 | 627.0 | 20.71× faster |
| Arguments: unique options | 8 elements | 19,118.0 | 920.8 | 20.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,149.0 | 673.0 | 21.02× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,493.8 | 261.1 | 21.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,159.0 | 575.4 | 21.13× faster |
| coplanar: integer points | 576 elements | 34,385.3 | 1,620.5 | 21.22× faster |
| sum | 16,384 values, packed bool | 9,823.5 | 461.6 | 21.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,101.1 | 943.6 | 21.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,014.0 | 654.5 | 21.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,952.0 | 648.4 | 21.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,335.5 | 619.0 | 21.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,662.6 | 541.3 | 21.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,205.0 | 612.0 | 21.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,172.5 | 563.9 | 21.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,938.6 | 503.0 | 21.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,234.6 | 608.5 | 21.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,714.1 | 583.5 | 21.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,935.5 | 685.1 | 21.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,065.5 | 598.0 | 21.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,793.5 | 629.6 | 21.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,886.0 | 631.6 | 21.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,096.0 | 546.1 | 22.15× faster |
| Arguments: std correction | 8 × 3, float64 | 11,641.0 | 525.0 | 22.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,866.5 | 573.1 | 22.45× faster |
| Array protocol: contains | 3 int64 elements | 1,622.2 | 71.7 | 22.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,602.0 | 599.0 | 22.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,162.6 | 535.4 | 22.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,816.0 | 564.0 | 22.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,276.6 | 539.5 | 22.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,853.1 | 605.5 | 22.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,901.5 | 649.1 | 22.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,994.5 | 608.5 | 23.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,575.3 | 501.0 | 23.10× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,732.8 | 983.1 | 23.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,965.1 | 511.5 | 23.39× faster |
| var | 1,024 elements | 10,825.5 | 461.9 | 23.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,158.5 | 601.1 | 23.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,263.1 | 519.6 | 23.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,051.6 | 594.4 | 23.64× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,257.0 | 849.1 | 23.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,652.9 | 529.5 | 23.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,323.9 | 1,017.0 | 23.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,172.6 | 587.1 | 24.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,627.9 | 604.1 | 24.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,416.5 | 553.0 | 24.26× faster |
| std | 1,024 elements | 11,444.3 | 470.6 | 24.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,790.9 | 647.4 | 24.39× faster |
| nansum | 1,024 elements, finite/NaN | 7,648.1 | 311.3 | 24.57× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,578.4 | 1,403.2 | 24.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,911.5 | 523.5 | 24.66× faster |
| nansum | 3 elements, finite/NaN | 4,062.7 | 163.4 | 24.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,989.5 | 558.0 | 25.07× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,964.5 | 236.7 | 25.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,010.9 | 554.6 | 25.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,945.6 | 512.0 | 25.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,071.1 | 551.0 | 25.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,895.6 | 577.0 | 25.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,924.0 | 575.1 | 25.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,966.6 | 498.0 | 26.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,631.1 | 561.4 | 26.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,132.4 | 541.4 | 26.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,830.6 | 564.5 | 26.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,704.4 | 559.5 | 26.28× faster |
| unique | 3 elements | 7,724.9 | 227.4 | 33.97× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,574.1 | 451.9 | 36.68× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,687.6 | 451.2 | 36.98× faster |
| allclose | 3 elements | 15,769.2 | 423.2 | 37.26× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 18,338.9 | 464.1 | 39.52× faster |
| var | 3 elements | 9,106.4 | 230.0 | 39.60× faster |
| std | 3 elements | 9,603.1 | 237.6 | 40.42× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,570.5 | 334.7 | 43.54× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,452.8 | 328.2 | 44.04× faster |
| unique: axis=0, return index | 8 × 2 | 35,191.0 | 798.0 | 44.10× faster |
| isclose | 3 elements | 13,909.2 | 305.5 | 45.53× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,224.7 | 340.3 | 47.68× faster |
| unique: axis=0, return counts | 8 × 2 | 42,262.3 | 875.9 | 48.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,639.6 | 915.6 | 48.76× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 121,929.2 | 2,392.2 | 50.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,463.1 | 1,035.2 | 52.61× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,561.6 | 248.5 | 122.97× faster |
| cross | 3 elements | 16,184.0 | 114.7 | 141.06× faster |
| 3D vector cross product | pre-existing rows | 16,210.9 | 114.2 | 141.90× faster |
| Array protocol: repr | 3 int64 elements | 20,633.0 | 107.3 | 192.28× faster |
| coplanar | 4 points | 20,664.3 | 94.8 | 217.89× faster |
| coplanar | 1,024 points | 1,240,891.0 | 1,721.9 | 720.66× faster |
| get vector math | Python setting | — | 61.5 | — |
| set vector math | Python setting | — | 52.3 | — |
| vector math | Python setting | — | 1,054.3 | — |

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

# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-28 18:50 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4448/5042**
Output reuse at or above 2.0× NumPy: **777/1372**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **4.04× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,606.5 | 40,730.0 | 3.84× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 10,640.6 | 34,372.8 | 3.23× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,024.9 | 34,544.0 | 3.13× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,089.2 | 37,817.2 | 3.13× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,013.0 | 34,112.6 | 3.10× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,234.7 | 25,425.0 | 2.48× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,282.0 | 13,046.2 | 2.47× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 21,932.3 | 51,411.7 | 2.34× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,192.8 | 21,127.6 | 2.30× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,836.0 | 47,658.6 | 2.29× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 788.8 | 1,795.9 | 2.28× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 776.9 | 1,768.5 | 2.28× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,795.4 | 47,562.2 | 2.18× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,095.8 | 49,951.6 | 2.16× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,076.7 | 21,461.3 | 2.13× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,166.0 | 47,199.0 | 2.13× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,815.0 | 50,026.4 | 2.10× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,067.2 | 44,180.0 | 2.10× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,138.3 | 10,766.7 | 2.10× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,597.8 | 7,500.9 | 2.08× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,967.8 | 61,764.2 | 2.06× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,560.6 | 44,262.2 | 2.05× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,550.3 | 5,199.6 | 2.04× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,473.4 | 179,524.6 | 2.03× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,763.0 | 61,832.0 | 2.01× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,929.7 | 43,962.0 | 2.00× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,887.5 | 19,757.1 | 2.00× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,057.6 | 43,893.4 | 1.99× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 786.5 | 1,564.1 | 1.99× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,068.7 | 80,806.6 | 1.97× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,134.0 | 19,870.2 | 1.96× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,697.2 | 46,110.8 | 1.95× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,700.6 | 46,090.8 | 1.94× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,922.6 | 11,481.8 | 1.94× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 21,872.3 | 42,218.0 | 1.93× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,931.4 | 49,380.4 | 1.90× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,340.4 | 53,695.8 | 1.89× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,720.5 | 3,259.5 | 1.89× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,155.8 | 36,254.4 | 1.89× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,345.4 | 53,538.4 | 1.89× slower |
| ceil **NumPy wins** | 1,024 elements | 636.7 | 1,200.2 | 1.89× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,362.0 | 49,386.0 | 1.87× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,281.6 | 17,309.9 | 1.86× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,635.5 | 17,773.3 | 1.84× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 100,777.6 | 185,547.4 | 1.84× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,900.0 | 18,180.5 | 1.84× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,674.8 | 17,744.7 | 1.83× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,109.6 | 18,470.3 | 1.83× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,737.8 | 25,078.5 | 1.83× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 147,685.3 | 268,233.3 | 1.82× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,836.4 | 36,025.6 | 1.82× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 148,815.0 | 270,036.7 | 1.81× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 5,219.3 | 9,447.4 | 1.81× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,250.7 | 268,056.3 | 1.81× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,485.0 | 270,071.0 | 1.81× slower |
| floor **NumPy wins** | 1,024 elements | 657.6 | 1,186.4 | 1.80× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,640.6 | 45,865.2 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 397.4 | 703.8 | 1.77× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,826.0 | 45,721.2 | 1.77× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,824.8 | 48,878.4 | 1.76× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,350.4 | 46,203.4 | 1.75× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 384.7 | 673.1 | 1.75× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,527.7 | 269,587.3 | 1.74× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,623.6 | 53,217.2 | 1.74× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,079.7 | 269,461.3 | 1.74× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,444.0 | 23,333.0 | 1.74× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,556.2 | 35,568.4 | 1.73× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,426.3 | 23,227.5 | 1.73× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,488.8 | 19,766.8 | 1.72× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,259.8 | 36,525.6 | 1.72× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 34,081.0 | 58,481.6 | 1.72× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,058.8 | 32,593.6 | 1.71× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,769.0 | 47,469.6 | 1.71× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 656,063.9 | 1,119,810.7 | 1.71× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,114.0 | 32,563.6 | 1.70× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,688.4 | 52,245.2 | 1.70× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,723.8 | 23,330.2 | 1.70× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,367.2 | 36,126.6 | 1.69× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,840.2 | 38,429.8 | 1.68× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,767.8 | 38,281.2 | 1.68× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,878.0 | 19,896.7 | 1.68× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,065.6 | 38,636.2 | 1.68× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,153.6 | 35,322.6 | 1.67× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,071.6 | 38,467.8 | 1.67× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,610.9 | 6,020.4 | 1.67× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,033.6 | 38,384.2 | 1.67× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,284.2 | 3,803.1 | 1.66× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,323.5 | 2,191.1 | 1.66× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,730.6 | 35,820.8 | 1.65× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 660,329.8 | 1,088,076.3 | 1.65× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,623.4 | 35,546.6 | 1.64× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,764.2 | 45,569.0 | 1.64× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,894.0 | 37,465.2 | 1.64× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,271.4 | 38,063.2 | 1.64× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,484.4 | 48,219.0 | 1.64× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,001.0 | 3,266.0 | 1.63× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 337,511.3 | 549,725.6 | 1.63× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,487.4 | 38,240.4 | 1.63× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 339,744.9 | 553,005.8 | 1.63× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,049.8 | 35,807.6 | 1.62× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,518.4 | 49,428.8 | 1.62× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,881.2 | 48,151.8 | 1.61× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,006.4 | 41,723.0 | 1.60× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,205.6 | 48,341.8 | 1.60× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 347,470.4 | 555,771.9 | 1.60× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,078.4 | 35,296.2 | 1.60× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,845.0 | 41,076.0 | 1.59× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,152.3 | 3,417.0 | 1.59× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,372.6 | 32,110.4 | 1.58× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 350,892.3 | 551,415.0 | 1.57× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,189.2 | 3,421.4 | 1.56× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,073.6 | 40,400.2 | 1.55× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,501.6 | 34,794.2 | 1.55× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,961.6 | 40,109.4 | 1.54× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 40,129.4 | 61,200.6 | 1.53× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,987.6 | 31,958.6 | 1.52× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 823,391.7 | 1,249,194.1 | 1.52× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,874.8 | 34,440.8 | 1.51× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,364.8 | 44,057.6 | 1.50× slower |
| trunc **NumPy wins** | 1,024 elements | 722.2 | 1,082.7 | 1.50× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,469.2 | 36,627.8 | 1.50× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,986.2 | 34,373.8 | 1.50× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,062.0 | 34,443.8 | 1.49× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,402.3 | 3,576.0 | 1.49× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 784.6 | 1,166.6 | 1.49× slower |
| interp **NumPy wins** | 1,024 elements | 7,506.2 | 11,158.1 | 1.49× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 844,744.7 | 1,255,261.0 | 1.49× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,365.2 | 39,115.4 | 1.48× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 840,497.0 | 1,242,505.4 | 1.48× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,105.8 | 36,999.4 | 1.47× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,969.4 | 43,687.4 | 1.46× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 849,536.4 | 1,237,750.5 | 1.46× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,281.9 | 10,467.1 | 1.44× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 361,352.0 | 518,895.2 | 1.44× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 53,223.2 | 76,405.2 | 1.44× slower |
| right shift **NumPy wins** | 1,024 elements | 810.7 | 1,155.3 | 1.43× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,018.6 | 14,164.1 | 1.41× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,703.2 | 43,335.6 | 1.41× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,195.8 | 75,079.0 | 1.41× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 121,079.8 | 170,792.8 | 1.41× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,157.8 | 10,092.2 | 1.41× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,076.8 | 14,179.5 | 1.41× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,974.2 | 15,440.2 | 1.41× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,060.5 | 14,129.1 | 1.40× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,735.9 | 9,456.2 | 1.40× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,091.0 | 43,589.4 | 1.40× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,153.7 | 15,615.1 | 1.40× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,967.5 | 15,333.1 | 1.40× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,161.3 | 50,509.0 | 1.40× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,056.3 | 14,020.4 | 1.39× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 71,289.3 | 99,367.7 | 1.39× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,184.6 | 15,557.0 | 1.39× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,331.0 | 33,835.4 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,291.2 | 37,928.6 | 1.39× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,167.7 | 15,520.4 | 1.39× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,184.0 | 9,962.3 | 1.39× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,745.8 | 10,707.1 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,757.6 | 38,235.6 | 1.38× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,084.5 | 8,373.3 | 1.38× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,980.1 | 15,072.5 | 1.37× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,130.5 | 15,268.7 | 1.37× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,618.5 | 29,559.3 | 1.37× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,190.6 | 15,297.0 | 1.37× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,886.4 | 43,469.0 | 1.36× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,127.0 | 15,135.9 | 1.36× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,515.2 | 18,381.3 | 1.36× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,464.5 | 15,575.4 | 1.36× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,949.8 | 33,845.6 | 1.36× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,486.3 | 18,292.7 | 1.36× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,529.3 | 15,629.1 | 1.36× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,813.9 | 7,880.3 | 1.36× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,606.2 | 46,862.8 | 1.35× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,499.6 | 41,181.2 | 1.35× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,353.6 | 8,567.2 | 1.35× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,369.0 | 30,162.4 | 1.35× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,468.0 | 15,450.8 | 1.35× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 851.6 | 1,147.0 | 1.35× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,504.0 | 41,078.0 | 1.35× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,221.4 | 62,176.6 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 698.1 | 937.5 | 1.34× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 71,210.3 | 95,598.7 | 1.34× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,517.7 | 15,458.3 | 1.34× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,454.0 | 15,366.0 | 1.34× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,857.5 | 7,854.4 | 1.34× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,725.9 | 3,652.1 | 1.34× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,783.4 | 19,788.6 | 1.34× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 728.5 | 974.5 | 1.34× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,803.0 | 37,143.2 | 1.34× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,463.7 | 15,309.2 | 1.34× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,454.2 | 15,291.1 | 1.33× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 707.3 | 943.9 | 1.33× slower |
| squared length **NumPy wins** | 16,384 values, stepped bool | 5,880.1 | 7,821.5 | 1.33× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,591.6 | 15,352.4 | 1.32× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,387.2 | 8,454.4 | 1.32× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,053.0 | 23,886.7 | 1.32× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,347.2 | 78,518.2 | 1.32× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,762.0 | 18,196.7 | 1.32× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,776.8 | 18,213.5 | 1.32× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,762.0 | 59,096.3 | 1.32× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,471.9 | 15,134.8 | 1.32× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,080.3 | 14,600.6 | 1.32× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,070.4 | 14,581.8 | 1.32× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,956.7 | 48,624.7 | 1.32× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,074.7 | 14,568.8 | 1.32× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,400.6 | 79,443.4 | 1.32× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,131.3 | 48,807.0 | 1.31× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,467.3 | 1,925.9 | 1.31× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 46,707.2 | 61,281.0 | 1.31× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 215,424.7 | 282,441.7 | 1.31× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,729.3 | 25,847.3 | 1.31× slower |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,079.0 | 1,413.2 | 1.31× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,492.2 | 1,954.3 | 1.31× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,908.3 | 26,043.3 | 1.31× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,192.4 | 69,583.0 | 1.31× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,645.6 | 25,681.8 | 1.31× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,141.2 | 59,003.8 | 1.31× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,191.5 | 14,597.5 | 1.30× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,827.7 | 49,309.0 | 1.30× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,663.2 | 3,469.9 | 1.30× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,084.7 | 14,430.7 | 1.30× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,535.8 | 25,430.4 | 1.30× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 124,014.5 | 161,348.5 | 1.30× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,487.2 | 25,339.4 | 1.30× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,066.1 | 14,383.7 | 1.30× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,182.9 | 14,532.4 | 1.30× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,646.6 | 43,718.8 | 1.30× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,457.8 | 25,282.2 | 1.30× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,631.0 | 29,404.8 | 1.30× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,724.8 | 7,438.1 | 1.30× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,228.9 | 14,581.5 | 1.30× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,479.0 | 8,407.2 | 1.30× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,072.9 | 14,367.6 | 1.30× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,513.5 | 8,447.0 | 1.30× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,082.0 | 14,365.8 | 1.30× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,202.7 | 23,550.0 | 1.29× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,142.0 | 47,988.7 | 1.29× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 212,260.3 | 274,041.3 | 1.29× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,209.0 | 11,829.2 | 1.28× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,688.2 | 3,448.7 | 1.28× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,329.8 | 2,988.6 | 1.28× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,849.4 | 29,277.4 | 1.28× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,479.0 | 59,517.4 | 1.28× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,180.4 | 7,903.5 | 1.28× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,291.4 | 10,598.9 | 1.28× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,171.3 | 14,274.0 | 1.28× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,302.6 | 10,607.0 | 1.28× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,273.3 | 10,563.6 | 1.28× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,510.8 | 1,929.0 | 1.28× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,962.3 | 48,466.3 | 1.28× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,319.2 | 10,611.3 | 1.28× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,570.6 | 7,104.8 | 1.28× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,186.1 | 7,886.9 | 1.27× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,277.7 | 10,546.9 | 1.27× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,313.3 | 10,587.6 | 1.27× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,167.4 | 11,670.2 | 1.27× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 764.3 | 971.8 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 769.4 | 976.4 | 1.27× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,293.7 | 10,522.2 | 1.27× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 37,755.3 | 47,873.3 | 1.27× slower |
| fmin.different **NumPy wins** | 1,024 elements | 793.9 | 1,006.3 | 1.27× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,657.8 | 3,366.3 | 1.27× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,347.7 | 10,571.1 | 1.27× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,304.6 | 10,511.2 | 1.27× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 6,810.5 | 8,598.1 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 753.9 | 951.6 | 1.26× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,351.4 | 29,469.6 | 1.26× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,299.7 | 10,474.2 | 1.26× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 126,732.6 | 159,894.3 | 1.26× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,722.2 | 74,083.8 | 1.26× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,835.4 | 32,577.6 | 1.26× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,946.8 | 8,759.6 | 1.26× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,603.6 | 32,263.0 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 761.3 | 957.7 | 1.26× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,203.2 | 10,309.7 | 1.26× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,201.0 | 10,273.2 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 790.5 | 990.0 | 1.25× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,080.6 | 40,164.6 | 1.25× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 54,689.8 | 68,433.2 | 1.25× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 129,237.1 | 161,648.2 | 1.25× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,095.4 | 32,634.6 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,151.0 | 28,927.4 | 1.25× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,210.4 | 10,256.0 | 1.25× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,214.9 | 10,255.4 | 1.25× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,376.9 | 2,965.0 | 1.25× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,573.0 | 9,444.2 | 1.25× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,208.9 | 10,234.0 | 1.25× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,464.5 | 10,546.3 | 1.25× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,572.3 | 11,915.3 | 1.24× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 72,954.3 | 90,698.0 | 1.24× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 532,147.2 | 660,416.9 | 1.24× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,211.4 | 10,186.2 | 1.24× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,708.6 | 74,045.8 | 1.24× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,527.3 | 10,574.7 | 1.24× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,827.7 | 7,224.8 | 1.24× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,214.7 | 10,174.0 | 1.24× slower |
| fmin **NumPy wins** | 1,024 elements | 841.2 | 1,041.6 | 1.24× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,205.6 | 10,157.6 | 1.24× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,104.7 | 12,505.3 | 1.24× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,370.6 | 10,354.3 | 1.24× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 129,501.4 | 160,190.5 | 1.24× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,731.4 | 31,813.4 | 1.24× slower |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,501.5 | 25,333.0 | 1.24× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,508.2 | 6,805.6 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,495.8 | 79,660.0 | 1.24× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 129,527.3 | 159,943.8 | 1.23× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,805.3 | 12,088.7 | 1.23× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,073.8 | 8,720.0 | 1.23× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,020.6 | 4,949.8 | 1.23× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.9 | 70.0 | 1.23× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 130,201.3 | 160,151.0 | 1.23× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,383.8 | 10,312.1 | 1.23× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 731.4 | 899.4 | 1.23× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,032.8 | 28,321.2 | 1.23× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 790,661.8 | 972,151.3 | 1.23× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 130,507.8 | 160,254.7 | 1.23× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.8 | 904.6 | 1.23× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,677.1 | 13,081.1 | 1.23× slower |
| rint **NumPy wins** | 1,024 elements | 698.8 | 855.4 | 1.22× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 56.8 | 69.4 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 768.0 | 936.6 | 1.22× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 791,618.4 | 964,367.0 | 1.22× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,571.3 | 12,872.5 | 1.22× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,407.5 | 10,225.8 | 1.22× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,793.0 | 11,905.5 | 1.22× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,531.6 | 6,722.1 | 1.22× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,694.0 | 12,980.7 | 1.21× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,288.2 | 80,425.2 | 1.21× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 780.7 | 945.7 | 1.21× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,787.7 | 7,010.0 | 1.21× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,260.4 | 28,159.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 772.4 | 934.7 | 1.21× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 964.7 | 1,166.4 | 1.21× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,058.7 | 12,149.0 | 1.21× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 35,912.7 | 43,351.3 | 1.21× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 549,524.2 | 663,040.2 | 1.21× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,100.7 | 6,150.8 | 1.21× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,460.8 | 24,659.0 | 1.21× slower |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,650.4 | 24,876.5 | 1.20× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,643.6 | 12,811.6 | 1.20× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,691.0 | 35,733.0 | 1.20× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,953.4 | 4,756.6 | 1.20× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 769.5 | 924.2 | 1.20× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 547,277.6 | 657,258.4 | 1.20× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,813.3 | 11,772.5 | 1.20× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 550,957.7 | 660,334.2 | 1.20× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 746.4 | 894.1 | 1.20× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,400.4 | 17,243.8 | 1.20× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,653.6 | 24,674.2 | 1.19× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,135.8 | 27,618.2 | 1.19× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,379.8 | 35,018.2 | 1.19× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,419.7 | 43,376.0 | 1.19× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,857.6 | 27,219.2 | 1.19× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,078.9 | 11,947.9 | 1.19× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,751.7 | 53,016.0 | 1.18× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 752.6 | 890.3 | 1.18× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,127.5 | 6,058.2 | 1.18× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 219.3 | 259.0 | 1.18× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,648.0 | 34,997.0 | 1.18× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,529.0 | 1,799.0 | 1.18× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,381.4 | 2,801.9 | 1.18× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,685.0 | 17,262.8 | 1.18× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,737.2 | 10,259.4 | 1.17× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,362.3 | 6,296.3 | 1.17× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,437.6 | 2,859.5 | 1.17× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 79,084.3 | 92,767.3 | 1.17× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,523.4 | 9,981.0 | 1.17× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,024.8 | 28,067.0 | 1.17× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 65,743.0 | 76,719.0 | 1.17× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,862.4 | 17,296.6 | 1.16× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,843.3 | 17,270.9 | 1.16× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 20,090.0 | 23,368.7 | 1.16× slower |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,438.4 | 24,924.6 | 1.16× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,396.1 | 12,078.7 | 1.16× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,760.5 | 3,206.5 | 1.16× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,941.0 | 23,161.3 | 1.16× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,212.7 | 6,030.2 | 1.16× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,864.8 | 34,515.2 | 1.16× slower |
| arctan2 **NumPy wins** | 1,024 elements | 16,733.3 | 19,304.1 | 1.15× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 727.9 | 838.6 | 1.15× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 213,739.3 | 245,772.0 | 1.15× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,726.6 | 28,378.0 | 1.15× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 733.4 | 841.5 | 1.15× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 213,753.7 | 245,186.3 | 1.15× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,486.9 | 16,611.8 | 1.15× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 695.1 | 795.8 | 1.14× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,619.9 | 9,865.1 | 1.14× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,751.9 | 4,291.7 | 1.14× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,644.6 | 67,045.8 | 1.14× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,881.0 | 16,993.7 | 1.14× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,736.1 | 16,816.7 | 1.14× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,465.5 | 6,236.5 | 1.14× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,090.0 | 9,212.9 | 1.14× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 68,861.2 | 78,307.8 | 1.14× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,596.4 | 6,356.2 | 1.14× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,691.6 | 16,625.5 | 1.13× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,673.4 | 16,581.8 | 1.13× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,219.0 | 36,399.6 | 1.13× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,227.2 | 36,384.0 | 1.13× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,120.7 | 9,167.2 | 1.13× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 9,895.0 | 11,162.0 | 1.13× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,102.0 | 23,792.6 | 1.13× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 126,803.9 | 142,961.3 | 1.13× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,759.0 | 16,622.5 | 1.13× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,644.5 | 16,490.8 | 1.13× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,149.7 | 12,545.7 | 1.13× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,337.2 | 23,997.6 | 1.12× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 45,115.0 | 50,728.3 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 691.7 | 777.5 | 1.12× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 126,721.5 | 142,429.4 | 1.12× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,782.0 | 21,105.8 | 1.12× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 127,403.4 | 143,155.0 | 1.12× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,821.5 | 13,279.8 | 1.12× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 717.0 | 804.7 | 1.12× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,802.5 | 16,588.3 | 1.12× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 698.6 | 782.8 | 1.12× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,744.9 | 16,518.6 | 1.12× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,508.0 | 16,251.0 | 1.12× slower |
| left shift **NumPy wins** | 1,024 elements | 708.0 | 793.0 | 1.12× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,101.7 | 12,417.3 | 1.12× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,478.0 | 9,472.4 | 1.12× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,185.4 | 26,987.8 | 1.12× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,731.0 | 20,899.5 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 700.0 | 780.9 | 1.12× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,924.5 | 16,626.6 | 1.11× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,933.3 | 16,625.1 | 1.11× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 723.7 | 805.5 | 1.11× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,766.6 | 16,411.8 | 1.11× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,785.7 | 16,431.5 | 1.11× slower |
| count nonzero **NumPy wins** | 16,384 values, packed bool | 1,049.6 | 1,166.0 | 1.11× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,495.0 | 9,436.8 | 1.11× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 690.7 | 766.4 | 1.11× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 695.5 | 771.4 | 1.11× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,448.0 | 2,713.8 | 1.11× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,780.8 | 35,191.2 | 1.11× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,707.6 | 16,277.9 | 1.11× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,129.8 | 5,676.7 | 1.11× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 9,972.0 | 11,032.0 | 1.11× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 512 × 3 | 1,372.8 | 1,516.9 | 1.10× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 52,670.2 | 58,155.6 | 1.10× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,893.3 | 16,439.7 | 1.10× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,957.8 | 35,174.4 | 1.10× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 49,442.4 | 54,375.4 | 1.10× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 699.0 | 767.7 | 1.10× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 47,525.0 | 52,184.8 | 1.10× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,579.8 | 20,388.3 | 1.10× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,148.1 | 10,015.2 | 1.09× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,783.3 | 16,167.6 | 1.09× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 13,047.6 | 14,258.3 | 1.09× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 130,026.7 | 141,796.2 | 1.09× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 13,055.7 | 14,236.1 | 1.09× slower |
| fmax **NumPy wins** | 1,024 elements | 833.4 | 908.7 | 1.09× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,992.0 | 65,377.8 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 83.2 | 90.7 | 1.09× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,166.8 | 3,446.6 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 761.9 | 828.3 | 1.09× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,496.2 | 20,098.8 | 1.09× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,201.5 | 5,652.2 | 1.09× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 684.6 | 743.6 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,629.6 | 3,938.6 | 1.09× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 129,873.3 | 140,902.5 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,948.0 | 124,577.4 | 1.08× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,023.4 | 24,946.8 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 83.8 | 90.7 | 1.08× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 54,430.6 | 58,925.8 | 1.08× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 47,343.6 | 51,227.0 | 1.08× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 67,159.4 | 72,663.4 | 1.08× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 757.8 | 819.6 | 1.08× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,438.4 | 10,203.4 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 4,298.0 | 4,644.9 | 1.08× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,145.5 | 3,396.3 | 1.08× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 48,523.4 | 52,339.6 | 1.08× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,512.9 | 10,247.4 | 1.08× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 66,671.2 | 71,775.0 | 1.08× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,753.9 | 15,837.3 | 1.07× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,644.3 | 9,248.0 | 1.07× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,016.5 | 17,086.0 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,911.2 | 13,771.5 | 1.07× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 66,044.4 | 70,366.0 | 1.07× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,727.3 | 15,667.5 | 1.06× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,545.8 | 65,411.8 | 1.06× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,098.2 | 8,597.4 | 1.06× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 751,649.2 | 796,905.0 | 1.06× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,108.4 | 8,590.5 | 1.06× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 9,367.9 | 9,924.0 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 55,269.2 | 58,534.2 | 1.06× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,000.2 | 5,294.3 | 1.06× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,925.3 | 13,664.8 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.8 | 88.5 | 1.06× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,748.5 | 15,561.6 | 1.06× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 180,854.4 | 190,643.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 87.9 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,495.6 | 120,535.6 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 4,400.6 | 4,631.3 | 1.05× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 619.6 | 651.7 | 1.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 60,145.6 | 63,251.6 | 1.05× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 71,538.7 | 75,217.7 | 1.05× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 66,964.0 | 70,405.6 | 1.05× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,755.0 | 15,509.8 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 117,844.6 | 123,871.2 | 1.05× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,733.7 | 15,484.2 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 72,587.7 | 76,245.0 | 1.05× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,992.6 | 5,238.6 | 1.05× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 756.6 | 793.1 | 1.05× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,718.6 | 15,406.4 | 1.05× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,174.9 | 8,554.6 | 1.05× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,963.5 | 5,192.8 | 1.05× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,739.5 | 9,140.2 | 1.05× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 126,427.8 | 132,166.6 | 1.05× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 754.9 | 789.2 | 1.05× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,927.6 | 13,510.3 | 1.05× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,657.2 | 2,775.4 | 1.04× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 10,040.0 | 10,475.7 | 1.04× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 757.3 | 790.0 | 1.04× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,010.0 | 15,654.8 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 183,067.7 | 190,745.1 | 1.04× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 56,777.0 | 59,107.7 | 1.04× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,279.0 | 8,602.3 | 1.04× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,000.1 | 5,193.2 | 1.04× slower |
| unique **NumPy wins** | 1,024 elements | 10,690.8 | 11,102.7 | 1.04× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,748.0 | 132,609.6 | 1.04× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 9,962.3 | 10,338.9 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,124.4 | 10,506.1 | 1.04× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,701.3 | 15,250.0 | 1.04× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,824.7 | 10,188.6 | 1.04× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 752.7 | 780.6 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 12,858.2 | 13,324.0 | 1.04× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 50,613.8 | 52,441.6 | 1.04× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,267.6 | 5,456.8 | 1.04× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 12,854.9 | 13,312.3 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,513.5 | 17,100.0 | 1.04× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 12,853.0 | 13,307.7 | 1.04× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 169,787.9 | 175,772.9 | 1.04× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,750.9 | 5,951.5 | 1.03× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 10,090.7 | 10,440.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,747.3 | 76,266.0 | 1.03× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,379.8 | 3,494.1 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,643.0 | 76,048.0 | 1.03× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,556.1 | 16,062.7 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 12,868.2 | 13,285.9 | 1.03× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 45,163.7 | 46,627.3 | 1.03× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 168,843.2 | 174,246.3 | 1.03× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,316.5 | 8,582.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,813.3 | 76,150.0 | 1.03× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,696.4 | 72,926.6 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 763,359.6 | 786,369.8 | 1.03× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 184,556.8 | 190,079.3 | 1.03× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 13,265.6 | 13,653.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,234.0 | 77,379.7 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 175,382.7 | 180,299.8 | 1.03× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,363.7 | 3,457.3 | 1.03× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, int64 | 2,252.9 | 2,313.2 | 1.03× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,014.9 | 16,442.2 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 117,222.2 | 120,233.2 | 1.03× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 5,240.9 | 5,372.8 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 184,881.7 | 189,479.0 | 1.02× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,868.4 | 10,108.0 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,102.9 | 10,339.3 | 1.02× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 164,136.8 | 167,901.5 | 1.02× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,209.6 | 4,305.4 | 1.02× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,260.1 | 4,350.2 | 1.02× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 169,168.8 | 172,657.3 | 1.02× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 162,823.8 | 166,090.4 | 1.02× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 169,189.2 | 172,444.3 | 1.02× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,693.8 | 4,784.1 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,743.8 | 27,251.8 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 157,149.4 | 160,037.0 | 1.02× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 186,008.9 | 189,381.1 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 237,559.4 | 241,865.0 | 1.02× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 168,862.0 | 171,896.8 | 1.02× slower |
| stack: rank 3, float64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 71,559.0 | 72,839.3 | 1.02× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,911.3 | 40,566.3 | 1.02× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,398.0 | 5,486.0 | 1.02× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 241,668.2 | 245,521.2 | 1.02× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 163,212.1 | 165,365.8 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,814.0 | 75,792.3 | 1.01× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,921.5 | 13,090.3 | 1.01× slower |
| exp **NumPy wins** | 1,024 elements | 5,703.7 | 5,771.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,840.0 | 75,572.0 | 1.01× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,675.8 | 2,699.0 | 1.01× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,681.7 | 40,022.3 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,593.6 | 115,547.6 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 163,831.5 | 165,132.8 | 1.01× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,855.3 | 40,093.3 | 1.01× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 12,881.6 | 12,956.2 | 1.01× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,327.6 | 3,346.7 | 1.01× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,204.3 | 40,428.3 | 1.01× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,395.8 | 10,451.1 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 75,393.3 | 75,762.3 | 1.00× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 12,897.9 | 12,939.9 | 1.00× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 12,899.9 | 12,932.6 | 1.00× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,250.0 | 40,332.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.0 | 52.1 | 1.00× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 37,633.3 | 37,703.3 | 1.00× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 782.5 | 783.0 | 1.00× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,865.9 | 9,865.7 | 1.00× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 168,980.0 | 168,939.0 | 1.00× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,399.6 | 10,396.6 | 1.00× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,347.2 | 7,344.9 | 1.00× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,325.6 | 13,321.3 | 1.00× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,798.6 | 12,793.8 | 1.00× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 821.4 | 820.4 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 57.3 | 57.2 | 1.00× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,277.3 | 40,201.0 | 1.00× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,442.7 | 3,434.1 | 1.00× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,232.5 | 7,211.0 | 1.00× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,819.5 | 12,781.0 | 1.00× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 169,072.3 | 168,514.8 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,456.0 | 5,437.9 | 1.00× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,808.2 | 12,765.0 | 1.00× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,664.3 | 37,532.3 | 1.00× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 78,722.3 | 78,435.7 | 1.00× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 501.6 | 499.7 | 1.00× faster |
| bincount | 1,024 elements | 1,335.6 | 1,329.8 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 126,984.6 | 126,377.4 | 1.00× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 16,634.4 | 16,546.0 | 1.01× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 819.3 | 814.2 | 1.01× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 830.2 | 824.7 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,803.5 | 12,711.7 | 1.01× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,774.0 | 3,744.0 | 1.01× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,820.9 | 12,711.3 | 1.01× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,686.9 | 2,662.4 | 1.01× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,957.3 | 82,177.7 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,819.9 | 12,692.9 | 1.01× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,889.7 | 39,475.0 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 170,560.4 | 168,767.6 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,870.2 | 126,447.0 | 1.01× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,113.6 | 24,816.6 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,977.2 | 24,673.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 24,940.0 | 24,624.6 | 1.01× faster |
| ravel multi index | 3 elements | 977.3 | 964.8 | 1.01× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,889.1 | 11,732.3 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,972.0 | 24,638.4 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,136.8 | 24,785.1 | 1.01× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,762.0 | 37,227.7 | 1.01× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 817.6 | 805.8 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 170,988.5 | 168,485.2 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,903.5 | 16,651.1 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,458.0 | 7,346.1 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 163,510.8 | 161,040.6 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 19,246.7 | 18,949.7 | 1.02× faster |
| integer minimum | 1,024 elements, int64 | 712.1 | 701.0 | 1.02× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,703.4 | 2,660.7 | 1.02× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,903.5 | 16,620.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 117,560.2 | 115,558.0 | 1.02× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,178.2 | 12,943.3 | 1.02× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,476.4 | 1,449.8 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,525.0 | 45,678.5 | 1.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,510.3 | 95,695.7 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,915.7 | 40,141.7 | 1.02× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,502.7 | 1,474.0 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,026.2 | 16,694.3 | 1.02× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,344,631.4 | 1,318,305.4 | 1.02× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,893.3 | 48,908.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,366.5 | 36,629.0 | 1.02× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,041.6 | 4,940.6 | 1.02× faster |
| in-place power | 1,024 elements | 841.0 | 824.0 | 1.02× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 502.4 | 492.1 | 1.02× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,739.7 | 50,679.7 | 1.02× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,084.5 | 9,874.8 | 1.02× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,060.9 | 16,689.0 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 105,149.3 | 102,852.7 | 1.02× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 65,678.7 | 64,193.7 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,477.0 | 22,932.5 | 1.02× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 84,542.7 | 82,562.0 | 1.02× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 65,760.3 | 64,214.0 | 1.02× faster |
| power | 1,024 elements | 16,653.4 | 16,250.4 | 1.02× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 65,556.0 | 63,966.3 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,104.5 | 12,783.9 | 1.03× faster |
| tan | 1,024 elements | 8,642.0 | 8,429.2 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,966.0 | 24,348.6 | 1.03× faster |
| sinh | 1,024 elements | 12,683.5 | 12,363.4 | 1.03× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,118.3 | 40,076.3 | 1.03× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 83,452.3 | 81,332.3 | 1.03× faster |
| pow | 1,024 elements | 16,674.4 | 16,249.7 | 1.03× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,061.5 | 12,715.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,610.5 | 22,964.5 | 1.03× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 49,739.7 | 48,370.3 | 1.03× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,378.6 | 7,170.7 | 1.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,509.0 | 81,134.0 | 1.03× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,192.7 | 9,895.0 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 10,066.5 | 9,772.0 | 1.03× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,329,117.2 | 1,289,458.6 | 1.03× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,217.5 | 5,060.2 | 1.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,364,757.6 | 1,323,255.2 | 1.03× faster |
| arcsinh | 1,024 elements | 15,965.5 | 15,469.4 | 1.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,268.7 | 63,207.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 65,471.3 | 63,375.7 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 126,086.2 | 121,969.6 | 1.03× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 65,307.0 | 63,150.3 | 1.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,692.0 | 63,437.7 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,701.8 | 121,291.2 | 1.04× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,252.9 | 1,207.8 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 291,232.9 | 280,628.4 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 65,490.3 | 63,091.3 | 1.04× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,201.7 | 61,825.0 | 1.04× faster |
| Contour: read-only buffer | 100 × 2, float64 | 502.2 | 483.2 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 67,362.7 | 64,803.7 | 1.04× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,972.6 | 4,781.8 | 1.04× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,308.7 | 63,733.7 | 1.04× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,247.3 | 1,198.2 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 23,340.9 | 22,415.4 | 1.04× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,260.8 | 12,723.1 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,185.2 | 9,760.0 | 1.04× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,348.7 | 62,549.7 | 1.04× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,045.9 | 37,369.8 | 1.04× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 31,887.3 | 30,515.7 | 1.04× faster |
| minimum | 1,024 elements | 728.5 | 697.2 | 1.04× faster |
| take | 1,024 elements | 2,274.6 | 2,175.6 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,023.3 | 63,057.7 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,716.2 | 8,324.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,516.0 | 20,541.0 | 1.05× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,373,817.8 | 1,309,964.8 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 690.6 | 658.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 104,096.7 | 99,183.7 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 128,270.0 | 122,128.4 | 1.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,452.0 | 44,220.5 | 1.05× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,216.2 | 4,962.1 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 66,033.7 | 62,812.3 | 1.05× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,577.9 | 5,305.6 | 1.05× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,233.7 | 3,074.6 | 1.05× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,026.6 | 4,777.3 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,084.5 | 10,519.4 | 1.05× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 82,760.9 | 78,489.0 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 73,057.0 | 69,248.6 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,804.0 | 47,198.7 | 1.06× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 69,017.2 | 65,388.6 | 1.06× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 23,762.3 | 22,509.3 | 1.06× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 697.7 | 660.2 | 1.06× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,142.5 | 4,865.2 | 1.06× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 104,534.3 | 98,839.7 | 1.06× faster |
| Array method: transpose | 3 elements | 251.7 | 237.9 | 1.06× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,119.8 | 2,002.0 | 1.06× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,622.7 | 35,523.0 | 1.06× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,530.0 | 4,274.2 | 1.06× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,596.6 | 9,045.3 | 1.06× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,543.0 | 35,385.7 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,806.3 | 24,303.2 | 1.06× faster |
| sin | 1,024 elements | 6,804.7 | 6,400.1 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,157.0 | 18,951.5 | 1.06× faster |
| maximum | 1,024 elements | 744.0 | 699.2 | 1.06× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,626.9 | 5,287.0 | 1.06× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,462.7 | 35,186.7 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 128,931.8 | 121,076.4 | 1.06× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,418.8 | 9,775.9 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 29,422.5 | 27,603.5 | 1.07× faster |
| integer greater equal | 1,024 elements, int64 | 693.8 | 650.6 | 1.07× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 48,854.1 | 45,810.8 | 1.07× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,255.1 | 3,051.9 | 1.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,219.5 | 20,826.5 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,528.7 | 35,172.3 | 1.07× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,157.0 | 2,021.3 | 1.07× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,532.0 | 61,332.7 | 1.07× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,576.3 | 30,479.3 | 1.07× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 720.2 | 673.7 | 1.07× faster |
| Contour: column slice add | 10,000 × 2, float64 | 3,780.1 | 3,535.9 | 1.07× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,387,393.2 | 1,297,486.4 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,148.5 | 17,901.0 | 1.07× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,426.2 | 1,331.7 | 1.07× faster |
| Contour: read-only buffer | 12 × 2, float64 | 500.7 | 467.5 | 1.07× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,670.5 | 9,026.3 | 1.07× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 85,432.9 | 79,635.0 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 851.4 | 793.6 | 1.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 89,506.7 | 83,411.7 | 1.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,085.6 | 2,875.4 | 1.07× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 859.4 | 800.8 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 23,466.1 | 21,862.9 | 1.07× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,914.6 | 8,298.8 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,801.2 | 8,186.1 | 1.08× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,514.4 | 1,408.1 | 1.08× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,792.8 | 8,171.9 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,769.0 | 52,757.7 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,814.5 | 15,625.5 | 1.08× faster |
| integer greater | 1,024 elements, int64 | 702.0 | 651.8 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 90,255.3 | 83,767.7 | 1.08× faster |
| Contour: read-only buffer | 36 × 2, float64 | 502.8 | 466.6 | 1.08× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,776.4 | 1,647.6 | 1.08× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 720.6 | 668.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,176.0 | 17,772.5 | 1.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,148.5 | 2,917.8 | 1.08× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,727.2 | 9,011.7 | 1.08× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,119,436.2 | 1,037,032.2 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 29,936.0 | 27,709.5 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,549.7 | 3,284.0 | 1.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,122,399.2 | 1,037,804.2 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,425.3 | 29,056.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 14,584.5 | 13,484.2 | 1.08× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,293.0 | 5,813.3 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,413.0 | 29,013.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,180.0 | 24,164.8 | 1.08× faster |
| log1p | 1,024 elements | 7,335.0 | 6,769.9 | 1.08× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,765.4 | 1,627.4 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,548.9 | 3,270.3 | 1.09× faster |
| integer less | 1,024 elements, int64 | 707.2 | 651.6 | 1.09× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 14,901.0 | 13,721.5 | 1.09× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,836.7 | 52,310.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,472.0 | 28,963.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 32,808.7 | 30,183.3 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,378.5 | 17,826.5 | 1.09× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,825.0 | 53,182.3 | 1.09× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,708.4 | 4,329.7 | 1.09× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 718.1 | 660.1 | 1.09× faster |
| cos | 1,024 elements | 6,791.9 | 6,242.5 | 1.09× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,213.8 | 1,115.2 | 1.09× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 24,853.7 | 22,827.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,568.0 | 17,955.5 | 1.09× faster |
| integer less equal | 1,024 elements, int64 | 709.4 | 650.9 | 1.09× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,307.7 | 36,956.0 | 1.09× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 732.2 | 670.4 | 1.09× faster |
| arcsin | 1,024 elements | 6,422.1 | 5,873.7 | 1.09× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,420.6 | 2,211.2 | 1.09× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,595.8 | 3,278.6 | 1.10× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 198,306.7 | 180,756.2 | 1.10× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 91,631.7 | 83,507.7 | 1.10× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,382.2 | 2,170.6 | 1.10× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,420,077.0 | 1,293,788.6 | 1.10× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,446.0 | 36,832.0 | 1.10× faster |
| log10 | 1,024 elements | 10,029.6 | 9,129.9 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,337.5 | 15,762.0 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,781.0 | 17,983.0 | 1.10× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,124,035.0 | 1,021,569.0 | 1.10× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,786.3 | 1,623.4 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 179.6 | 163.1 | 1.10× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,092.7 | 24,591.7 | 1.10× faster |
| arctan | 1,024 elements | 6,755.0 | 6,123.7 | 1.10× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 674.1 | 609.5 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,237.9 | 15,585.5 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,175,966.2 | 1,062,488.2 | 1.11× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,911.0 | 52,262.3 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 25,690.8 | 23,181.3 | 1.11× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,134,519.4 | 1,023,191.2 | 1.11× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 130,895.4 | 118,049.0 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,355.8 | 15,624.2 | 1.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,309.0 | 19,175.0 | 1.11× faster |
| arccos | 1,024 elements | 7,313.7 | 6,579.9 | 1.11× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,368.0 | 2,127.6 | 1.11× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 69,089.4 | 61,974.4 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 24,715.3 | 22,149.0 | 1.12× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 18,026.0 | 16,148.5 | 1.12× faster |
| Contour: isfinite all | 10,000 elements | 3,248.8 | 2,908.5 | 1.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 43,189.5 | 38,661.0 | 1.12× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,715.3 | 51,637.3 | 1.12× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,620.3 | 39,904.0 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 270.8 | 242.1 | 1.12× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,421.3 | 3,057.4 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 73,157.5 | 65,363.5 | 1.12× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,791.0 | 51,611.7 | 1.12× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,552.3 | 39,785.3 | 1.12× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 681.7 | 608.6 | 1.12× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 94,803.0 | 84,627.3 | 1.12× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,384.2 | 2,127.8 | 1.12× faster |
| integer operator.less | 1,024 elements, int64 | 717.1 | 639.9 | 1.12× faster |
| expm1 | 1,024 elements | 5,951.1 | 5,305.7 | 1.12× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,055.7 | 27,687.0 | 1.12× faster |
| divmod | 1,024 elements | 10,245.1 | 9,131.5 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,616.4 | 23,722.0 | 1.12× faster |
| Array method: tolist | 3 elements | 129.8 | 115.6 | 1.12× faster |
| integer operator.greater | 1,024 elements, int64 | 717.6 | 639.2 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,762.5 | 2,460.2 | 1.12× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 784.7 | 698.5 | 1.12× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 200,071.7 | 177,801.9 | 1.13× faster |
| Arguments: identity dtype | 512 × 512, int64 | 43,712.0 | 38,808.9 | 1.13× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 772.1 | 684.3 | 1.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 721.4 | 639.4 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 9,227.9 | 8,174.8 | 1.13× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,623.3 | 39,529.0 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,724.5 | 1,527.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,528.5 | 68,649.4 | 1.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,569.5 | 19,091.0 | 1.13× faster |
| signbit | 1,024 elements | 583.7 | 515.7 | 1.13× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,613.4 | 2,308.0 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,047.1 | 22,966.5 | 1.13× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,811.7 | 39,501.7 | 1.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,986.0 | 22,896.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 235.4 | 207.2 | 1.14× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,623.9 | 3,188.2 | 1.14× faster |
| Arguments: tobytes order | 512 × 3, float64 | 953.2 | 838.2 | 1.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 727.2 | 638.9 | 1.14× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 766.3 | 673.1 | 1.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,137.0 | 22,069.0 | 1.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,588.7 | 21,569.7 | 1.14× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,946.2 | 9,600.7 | 1.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,629.3 | 22,453.7 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 18,484.0 | 16,188.0 | 1.14× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,115.7 | 21,964.0 | 1.14× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,228.1 | 1,948.2 | 1.14× faster |
| isfinite | 3 elements | 382.4 | 333.9 | 1.14× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 757.2 | 661.1 | 1.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,062.3 | 21,871.3 | 1.15× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,744.5 | 4,138.6 | 1.15× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,093.6 | 1,824.6 | 1.15× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 841.9 | 733.3 | 1.15× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,915.8 | 3,410.7 | 1.15× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,364.5 | 1,188.2 | 1.15× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,200,173.6 | 1,044,965.2 | 1.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 26,307.3 | 22,889.3 | 1.15× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 759.2 | 660.3 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 123.9 | 1.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,200,583.0 | 1,043,884.8 | 1.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,415.0 | 7,315.9 | 1.15× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 927.4 | 805.4 | 1.15× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,226,712.4 | 1,065,056.4 | 1.15× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,579.0 | 63,857.7 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 131.2 | 113.8 | 1.15× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 740.0 | 641.1 | 1.15× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,428.9 | 11,623.1 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,520.7 | 11,702.5 | 1.16× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,276.5 | 1,969.6 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,324.3 | 63,433.0 | 1.16× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 861.1 | 744.3 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,115.6 | 14,785.4 | 1.16× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,083.0 | 935.5 | 1.16× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,642.1 | 11,780.6 | 1.16× faster |
| Array method: tolist | 1,024 elements | 14,305.7 | 12,353.2 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 144.1 | 124.4 | 1.16× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 857.2 | 739.2 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,355.9 | 11,503.2 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 133.4 | 114.8 | 1.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,517.3 | 21,971.7 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 146.5 | 126.0 | 1.16× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 771.5 | 663.2 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 26,121.3 | 22,454.7 | 1.16× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 605,302.6 | 520,049.2 | 1.16× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,678.8 | 4,019.4 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 280.7 | 241.1 | 1.16× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,577.0 | 6,504.5 | 1.16× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 542,227.0 | 465,305.6 | 1.17× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,239.4 | 1,921.3 | 1.17× faster |
| Arguments: tobytes order | 8 × 3, float64 | 360.3 | 309.1 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,274.0 | 1,092.5 | 1.17× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,247.8 | 2,784.0 | 1.17× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 957.8 | 820.8 | 1.17× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 743.7 | 636.6 | 1.17× faster |
| log | 1,024 elements | 6,443.3 | 5,512.4 | 1.17× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,419.0 | 34,578.0 | 1.17× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,243.7 | 1,063.6 | 1.17× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 40,271.3 | 34,423.3 | 1.17× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 605,799.8 | 517,806.4 | 1.17× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,796.0 | 48,534.0 | 1.17× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,009.3 | 3,424.2 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 912.0 | 778.5 | 1.17× faster |
| Array method: tobytes | 3 elements | 109.6 | 93.5 | 1.17× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 741.4 | 631.3 | 1.17× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 543.6 | 461.7 | 1.18× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,132.9 | 8,604.6 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,059.8 | 14,484.9 | 1.18× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,872.4 | 8,381.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 208.9 | 177.3 | 1.18× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,105.0 | 8,565.2 | 1.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,748.3 | 2,326.3 | 1.18× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 726.5 | 614.8 | 1.18× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 542,329.0 | 458,808.2 | 1.18× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 866.2 | 732.8 | 1.18× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 213,647.9 | 180,658.7 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,471.1 | 4,626.0 | 1.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,689.0 | 20,872.7 | 1.18× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 858.3 | 725.4 | 1.18× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,684.1 | 6,484.1 | 1.19× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,891.7 | 10,878.1 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,487.3 | 4,628.4 | 1.19× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,296.1 | 2,779.6 | 1.19× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 728.0 | 613.8 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 26,737.3 | 22,541.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,497.5 | 14,736.4 | 1.19× faster |
| isfinite | 1,024 elements | 644.1 | 542.4 | 1.19× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,530.4 | 2,130.6 | 1.19× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,049.1 | 8,457.9 | 1.19× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 896.2 | 753.9 | 1.19× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 757.6 | 637.2 | 1.19× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 18,603.2 | 15,633.6 | 1.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,487.3 | 21,411.0 | 1.19× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,859.7 | 15,841.8 | 1.19× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,732.3 | 10,687.4 | 1.19× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 732.1 | 614.1 | 1.19× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 732.8 | 614.2 | 1.19× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,222.8 | 2,699.8 | 1.19× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,822.7 | 15,760.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 939.0 | 786.0 | 1.19× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,055.7 | 12,599.8 | 1.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,993.6 | 8,361.6 | 1.20× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,448.0 | 2,884.6 | 1.20× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,652.0 | 33,989.3 | 1.20× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,136.5 | 950.1 | 1.20× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,764.3 | 6,479.9 | 1.20× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,892.7 | 34,122.7 | 1.20× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,135.3 | 12,625.3 | 1.20× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,198.7 | 1,833.9 | 1.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,128.0 | 8,439.4 | 1.20× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,342.4 | 1,951.6 | 1.20× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,185.1 | 8,482.1 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,550.0 | 21,259.7 | 1.20× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 551,608.2 | 458,698.0 | 1.20× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 555.7 | 462.1 | 1.20× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,125.3 | 10,082.0 | 1.20× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 680.7 | 565.7 | 1.20× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,161.9 | 19,233.1 | 1.20× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,501.7 | 2,907.0 | 1.20× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,408.5 | 23,576.6 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,700.5 | 1,411.0 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,556.3 | 21,194.3 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,053.5 | 873.0 | 1.21× faster |
| Arguments: interp boundaries | 512 elements | 3,163.1 | 2,620.7 | 1.21× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,255.8 | 12,639.5 | 1.21× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,380.1 | 1,971.4 | 1.21× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,621.1 | 1,340.7 | 1.21× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,113.0 | 29,023.2 | 1.21× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 740.5 | 611.5 | 1.21× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 914.5 | 754.5 | 1.21× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,270.4 | 1,871.7 | 1.21× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,581.3 | 21,080.7 | 1.21× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,320.2 | 8,501.5 | 1.21× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 762.0 | 627.3 | 1.21× faster |
| integer pow | 1,024 elements, int64 | 2,414.9 | 1,987.7 | 1.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,947.6 | 11,479.8 | 1.21× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,001.4 | 11,520.0 | 1.22× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,378.6 | 5,245.7 | 1.22× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,335.3 | 20,829.3 | 1.22× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,316.9 | 19,161.9 | 1.22× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 749.6 | 616.0 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,391.9 | 87,395.5 | 1.22× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,252.3 | 1,850.0 | 1.22× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,083.2 | 9,923.9 | 1.22× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 20,057.7 | 16,469.7 | 1.22× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,329.8 | 19,150.5 | 1.22× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 919.9 | 754.6 | 1.22× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,181.8 | 87,883.7 | 1.22× faster |
| searchsorted | 1,024 elements | 13,643.5 | 11,185.6 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,784.2 | 3,100.9 | 1.22× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,497.7 | 2,863.6 | 1.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,076.8 | 9,886.6 | 1.22× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 221,804.4 | 181,492.2 | 1.22× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,860.0 | 8,885.5 | 1.22× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,507.0 | 3,687.4 | 1.22× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,146.3 | 11,573.2 | 1.22× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,479.2 | 19,206.4 | 1.22× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 776.8 | 635.2 | 1.22× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,051.4 | 859.6 | 1.22× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,451.8 | 3,638.8 | 1.22× faster |
| isclose | 128 × 128, strided int64, broadcast column | 74,766.8 | 61,105.9 | 1.22× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,416.6 | 12,598.2 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 858.6 | 700.5 | 1.23× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 749.8 | 611.0 | 1.23× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,260.0 | 11,611.6 | 1.23× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,147.2 | 11,515.2 | 1.23× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 749.5 | 609.5 | 1.23× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,651.8 | 3,780.7 | 1.23× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,070.2 | 11,427.0 | 1.23× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,293.7 | 1,862.4 | 1.23× faster |
| integer equal | 1,024 elements, int64 | 623.5 | 506.2 | 1.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,294.3 | 18,900.6 | 1.23× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 440.0 | 356.8 | 1.23× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,382.6 | 1,120.1 | 1.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,097.8 | 11,420.8 | 1.23× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 47,708.4 | 38,610.6 | 1.24× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,134.7 | 4,964.3 | 1.24× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,386.8 | 1,122.2 | 1.24× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,071.2 | 2,484.2 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 25,944.7 | 20,968.7 | 1.24× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,486.1 | 17,351.5 | 1.24× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,389.7 | 1,122.3 | 1.24× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,080.2 | 9,749.6 | 1.24× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,547.8 | 14,959.7 | 1.24× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,380.0 | 8,371.9 | 1.24× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,892.0 | 14,429.1 | 1.24× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,490.8 | 14,877.0 | 1.24× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,646.8 | 6,145.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 810.0 | 1.25× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,113.7 | 892.8 | 1.25× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,596.1 | 3,679.5 | 1.25× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,620.3 | 6,096.5 | 1.25× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,318.0 | 32,255.0 | 1.25× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 24,833.3 | 19,861.1 | 1.25× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,243.3 | 32,172.0 | 1.25× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,113.4 | 11,281.9 | 1.25× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,573.7 | 6,052.7 | 1.25× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,268.6 | 11,396.4 | 1.25× faster |
| Arguments: bincount minlength | 512 elements | 938.4 | 749.5 | 1.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,798.3 | 18,996.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,720.5 | 2,968.0 | 1.25× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,085.0 | 11,209.4 | 1.26× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,429.5 | 1,137.2 | 1.26× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,021.8 | 9,563.3 | 1.26× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 651.3 | 518.0 | 1.26× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,831.6 | 71,417.0 | 1.26× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,384.1 | 11,435.4 | 1.26× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,343.0 | 11,401.7 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,135.3 | 2,491.8 | 1.26× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 991.5 | 788.0 | 1.26× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,468.4 | 27,373.0 | 1.26× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,225.1 | 11,284.9 | 1.26× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,340.6 | 8,202.8 | 1.26× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,802.6 | 5,395.0 | 1.26× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,237.3 | 16,044.1 | 1.26× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 710.9 | 563.3 | 1.26× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,334.1 | 8,186.8 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,265.6 | 8,130.3 | 1.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,582.2 | 6,004.1 | 1.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,937.1 | 3,116.3 | 1.26× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,332.0 | 1,054.2 | 1.26× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 581,077.0 | 459,431.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,390.2 | 9,792.0 | 1.27× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,196.7 | 11,215.5 | 1.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,209.0 | 11,222.1 | 1.27× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,444.1 | 11,407.6 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,309.5 | 8,139.8 | 1.27× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,067.7 | 842.9 | 1.27× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,431.5 | 8,230.7 | 1.27× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 732.6 | 577.8 | 1.27× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 722.8 | 569.8 | 1.27× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 557.9 | 439.7 | 1.27× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 713.2 | 561.6 | 1.27× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 558.7 | 439.8 | 1.27× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,151.8 | 11,135.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,431.2 | 9,769.7 | 1.27× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,685.5 | 5,251.3 | 1.27× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 938.8 | 737.4 | 1.27× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,117.5 | 9,515.9 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,083.4 | 51,861.1 | 1.27× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,460.6 | 8,207.3 | 1.27× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,434.0 | 122,563.5 | 1.28× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,867.4 | 3,029.6 | 1.28× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 718.5 | 562.4 | 1.28× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,872.1 | 6,155.7 | 1.28× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,258.8 | 122,165.8 | 1.28× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 718.5 | 561.7 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,771.7 | 5,292.3 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,923.7 | 6,970.6 | 1.28× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,507.2 | 8,204.6 | 1.28× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 860.6 | 671.4 | 1.28× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,206.4 | 11,074.1 | 1.28× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 724.2 | 564.4 | 1.28× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,348.6 | 8,063.4 | 1.28× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 858.3 | 667.8 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,339.2 | 2,597.5 | 1.29× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 323,000.3 | 251,118.1 | 1.29× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 592.9 | 460.6 | 1.29× faster |
| squared length | 16,384 values, packed bool | 1,041.5 | 808.2 | 1.29× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 270.6 | 209.9 | 1.29× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,823.0 | 5,291.2 | 1.29× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,426.9 | 1,881.7 | 1.29× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 323,468.2 | 250,658.5 | 1.29× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,597.3 | 5,112.3 | 1.29× faster |
| argmax | 1,024 elements | 1,153.3 | 893.2 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,047.5 | 811.1 | 1.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,634.3 | 8,227.6 | 1.29× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,789.9 | 10,664.4 | 1.29× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,209.9 | 2,478.6 | 1.30× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,720.2 | 10,593.6 | 1.30× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 557.4 | 429.7 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,305.5 | 2,546.8 | 1.30× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 862.1 | 663.1 | 1.30× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,393.6 | 1,069.9 | 1.30× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,880.4 | 29,056.2 | 1.30× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,062.1 | 814.3 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 874.5 | 670.0 | 1.31× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 688.9 | 527.4 | 1.31× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 541,532.4 | 414,310.8 | 1.31× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,633.4 | 8,131.0 | 1.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 322,770.7 | 246,775.1 | 1.31× faster |
| integer not equal | 1,024 elements, int64 | 669.0 | 511.4 | 1.31× faster |
| sin out **Below 2.0×** | 512 elements | 4,765.2 | 3,639.5 | 1.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 323,527.4 | 246,796.3 | 1.31× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,350.0 | 15,520.4 | 1.31× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,330.5 | 10,924.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,904.0 | 6,018.6 | 1.31× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 907.6 | 690.9 | 1.31× faster |
| Arguments: ravel multi index modes | 8 elements | 968.5 | 736.2 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 648.2 | 492.1 | 1.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 549,461.4 | 417,010.0 | 1.32× faster |
| Arguments: empty dtype | 8 × 3, int64 | 269.6 | 204.6 | 1.32× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,206,209.7 | 915,215.0 | 1.32× faster |
| sqrt | 1,024 elements | 1,195.5 | 905.4 | 1.32× faster |
| Array method: reshape | 3 elements | 208.5 | 157.9 | 1.32× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,937.1 | 2,972.4 | 1.32× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,425.9 | 5,603.4 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,150.5 | 1,622.0 | 1.33× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 718.0 | 541.5 | 1.33× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 774.1 | 583.4 | 1.33× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,614.8 | 8,752.1 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 752.6 | 565.1 | 1.33× faster |
| integer power | 1,024 elements, int64 | 2,433.5 | 1,827.1 | 1.33× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,152.2 | 17,367.7 | 1.33× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,805.1 | 9,602.6 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 19,505.5 | 14,627.0 | 1.33× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 761.0 | 570.5 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 21,674.7 | 16,221.3 | 1.34× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 11,893.4 | 8,890.0 | 1.34× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 548,501.0 | 409,289.8 | 1.34× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 676.3 | 504.6 | 1.34× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,220,755.3 | 910,816.3 | 1.34× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 589.2 | 438.8 | 1.34× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,803.0 | 9,532.2 | 1.34× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,339.4 | 1,741.2 | 1.34× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,119.4 | 832.5 | 1.34× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,389.3 | 5,494.4 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,547.3 | 51,648.3 | 1.35× faster |
| integer operator.power | 1,024 elements, int64 | 2,460.2 | 1,826.7 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,905.8 | 8,836.0 | 1.35× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 487.9 | 361.9 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,816.3 | 51,785.0 | 1.35× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 9,981.7 | 7,401.3 | 1.35× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,752.4 | 5,005.1 | 1.35× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,675.8 | 4,947.0 | 1.35× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,981.0 | 56,273.0 | 1.35× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 25,484.0 | 18,872.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 141.4 | 104.7 | 1.35× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,160.0 | 7,516.5 | 1.35× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 559,482.4 | 413,774.6 | 1.35× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,857.0 | 8,023.9 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 149.5 | 110.4 | 1.35× faster |
| Array method: ravel | 3 elements | 141.1 | 104.2 | 1.35× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,608.9 | 25,497.5 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 162.3 | 119.5 | 1.36× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,474.6 | 5,503.5 | 1.36× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 478.8 | 352.3 | 1.36× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 596.7 | 439.0 | 1.36× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,030.7 | 55,181.7 | 1.36× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,616.3 | 4,864.1 | 1.36× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,366.8 | 16,437.5 | 1.36× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,183.6 | 6,747.8 | 1.36× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 596.1 | 437.9 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,113.3 | 6,682.6 | 1.36× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 691.7 | 507.0 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 983.0 | 720.5 | 1.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,078.7 | 790.5 | 1.36× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,640.8 | 4,863.5 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,362.8 | 16,364.8 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,152.1 | 6,695.6 | 1.37× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 580.8 | 424.7 | 1.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 20,074.0 | 14,677.5 | 1.37× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 520.0 | 380.1 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,792.4 | 2,041.0 | 1.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,907.5 | 1,394.0 | 1.37× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,692.3 | 3,428.9 | 1.37× faster |
| Array method: astype | 1,024 elements | 792.4 | 578.9 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,176.5 | 7,434.1 | 1.37× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,434.3 | 55,096.0 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,319.0 | 55,740.3 | 1.37× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 71,056.7 | 51,877.3 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,939.4 | 2,144.4 | 1.37× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,981.3 | 8,734.5 | 1.37× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.1 | 598.4 | 1.37× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,052.1 | 766.1 | 1.37× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,848.3 | 9,343.9 | 1.38× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 61,468.2 | 44,689.9 | 1.38× faster |
| integer multiply | 1,024 elements, int64 | 810.4 | 588.8 | 1.38× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,208.3 | 51,730.4 | 1.38× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,213.5 | 6,690.8 | 1.38× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 475.1 | 345.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,905.2 | 2,104.8 | 1.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,175.7 | 8,819.3 | 1.38× faster |
| log2 | 1,024 elements | 6,941.2 | 5,017.8 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 24,762.5 | 17,891.0 | 1.38× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,635.1 | 4,793.6 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,419.0 | 1,024.9 | 1.38× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,138.9 | 822.1 | 1.39× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,878.9 | 1,356.0 | 1.39× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,218.3 | 1,600.9 | 1.39× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,738.2 | 3,416.0 | 1.39× faster |
| Contour: isfinite all | 4,096 elements | 1,935.5 | 1,395.0 | 1.39× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 102,451.7 | 73,795.0 | 1.39× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 658.3 | 474.1 | 1.39× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,107.0 | 10,872.8 | 1.39× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 17,970.5 | 12,920.8 | 1.39× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,054.0 | 757.7 | 1.39× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 102,523.3 | 73,700.3 | 1.39× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,291.4 | 4,520.0 | 1.39× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 611.2 | 438.8 | 1.39× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,137.8 | 5,835.9 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 653.2 | 468.4 | 1.39× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 19,284.7 | 13,816.8 | 1.40× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,557.3 | 4,697.5 | 1.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 697.1 | 498.9 | 1.40× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 248,268.2 | 177,596.9 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,117.0 | 799.0 | 1.40× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 680.9 | 486.6 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,340.9 | 7,383.0 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,719.3 | 1,227.0 | 1.40× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 477.2 | 340.4 | 1.40× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,536.2 | 2,521.3 | 1.40× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,650.9 | 9,018.9 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 104,484.3 | 74,313.3 | 1.41× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 104,419.3 | 74,182.7 | 1.41× faster |
| hypot | 1,024 elements | 9,688.5 | 6,881.2 | 1.41× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 372,518.6 | 264,575.9 | 1.41× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,459.2 | 8,844.3 | 1.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,579.2 | 7,509.2 | 1.41× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,172.7 | 2,960.7 | 1.41× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 336,326.2 | 238,250.6 | 1.41× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,989.6 | 5,655.9 | 1.41× faster |
| float64 | scalar 3 | 130.1 | 92.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,792.8 | 1,974.6 | 1.41× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,412.0 | 7,357.5 | 1.42× faster |
| float64 | scalar 1,024 | 131.3 | 92.7 | 1.42× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,182.5 | 1,540.1 | 1.42× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,233.7 | 10,743.9 | 1.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,191.8 | 2,953.8 | 1.42× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 692.9 | 488.0 | 1.42× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,209.7 | 2,964.7 | 1.42× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 848.0 | 597.1 | 1.42× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,388.7 | 3,793.9 | 1.42× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,272.4 | 2,303.4 | 1.42× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,016.5 | 1,417.9 | 1.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,601.6 | 7,450.5 | 1.42× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 18,492.9 | 12,992.9 | 1.42× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 867.6 | 609.3 | 1.42× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,570.3 | 7,415.2 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,888.3 | 3,429.2 | 1.43× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,070.4 | 750.4 | 1.43× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,403.6 | 3,787.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,888.1 | 3,422.1 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,471.9 | 3,130.3 | 1.43× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,816.0 | 3,371.0 | 1.43× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,551.2 | 8,781.6 | 1.43× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 555.6 | 388.7 | 1.43× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 921.7 | 643.8 | 1.43× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 871.9 | 608.7 | 1.43× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 851.9 | 593.9 | 1.43× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,135.7 | 15,428.5 | 1.43× faster |
| integer absolute | 1,024 elements, int64 | 672.4 | 468.5 | 1.44× faster |
| Column-major output: add | 99 × 331, float64, transposed | 19,110.4 | 13,307.8 | 1.44× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 607.3 | 422.4 | 1.44× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,118.0 | 777.5 | 1.44× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,499.8 | 1,042.0 | 1.44× faster |
| where(condition): 1d | 8 elements | 381.8 | 265.2 | 1.44× faster |
| minimum | 512 × 1, float64 | 651.7 | 452.7 | 1.44× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,224.0 | 5,707.8 | 1.44× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,043.0 | 49,917.5 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,576.3 | 7,321.6 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 343.4 | 237.6 | 1.45× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,192.0 | 15,354.7 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 151,276.7 | 104,629.7 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,561.7 | 1,770.1 | 1.45× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 345,311.2 | 238,474.6 | 1.45× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 458.7 | 316.7 | 1.45× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,502.0 | 14,152.8 | 1.45× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 777.8 | 536.6 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,172.0 | 4,257.5 | 1.45× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 663.3 | 457.1 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,617.0 | 103,725.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,272.0 | 102,089.3 | 1.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,166.4 | 2,866.6 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 151,268.0 | 103,955.3 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,765.3 | 103,558.7 | 1.46× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,742.5 | 3,255.5 | 1.46× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 899.4 | 616.0 | 1.46× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,190.4 | 215,737.2 | 1.46× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 915.2 | 626.4 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 8,877.3 | 6,073.8 | 1.46× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,440.6 | 5,086.8 | 1.46× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,546.4 | 3,102.8 | 1.47× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,478.5 | 13,971.2 | 1.47× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,498.8 | 3,064.6 | 1.47× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,235.5 | 5,607.5 | 1.47× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,513.7 | 3,073.2 | 1.47× faster |
| isinf | 1,024 elements | 627.3 | 427.1 | 1.47× faster |
| round.decimals | 1,024 elements | 3,719.5 | 2,530.5 | 1.47× faster |
| clip | 1,024 elements | 2,429.9 | 1,652.7 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 857,845.0 | 583,438.8 | 1.47× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,771.6 | 8,685.8 | 1.47× faster |
| isnan | 1,024 elements | 612.3 | 416.1 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 76,470.7 | 51,966.7 | 1.47× faster |
| around.decimals | 1,024 elements | 3,760.7 | 2,552.8 | 1.47× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,570.7 | 3,102.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,316.3 | 101,324.7 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,429.3 | 3,005.3 | 1.47× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 317,505.6 | 215,191.4 | 1.48× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,146.0 | 776.6 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,309.6 | 2,919.6 | 1.48× faster |
| divide | 1,024 elements | 981.0 | 664.3 | 1.48× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,334,055.6 | 6,993,859.0 | 1.48× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,787.8 | 3,916.9 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,955.3 | 100,783.7 | 1.48× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,428.7 | 5,019.8 | 1.48× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,119.3 | 756.2 | 1.48× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,582.9 | 3,094.7 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,870.3 | 100,427.3 | 1.48× faster |
| Contour: bound column add | 1,000 × 2, float64 | 801.3 | 540.5 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 669.5 | 451.5 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 750.2 | 505.5 | 1.48× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,555.3 | 3,069.3 | 1.48× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,586.4 | 50,233.1 | 1.48× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 328.4 | 220.9 | 1.49× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,502.4 | 3,699.9 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,286.7 | 865.2 | 1.49× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,559.0 | 1,047.7 | 1.49× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,148.3 | 5,466.0 | 1.49× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,497.9 | 3,686.7 | 1.49× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,588.6 | 9,780.0 | 1.49× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,900.9 | 3,952.4 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,327.6 | 2,897.0 | 1.49× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 775.5 | 518.9 | 1.49× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 754.1 | 504.5 | 1.49× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,112.8 | 744.3 | 1.50× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 584.9 | 391.1 | 1.50× faster |
| sqrt out **Below 2.0×** | 512 elements | 831.0 | 555.1 | 1.50× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 761.5 | 508.6 | 1.50× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,051.8 | 702.4 | 1.50× faster |
| not equal | 1,024 elements | 578.5 | 386.3 | 1.50× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 686.0 | 457.4 | 1.50× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 758.8 | 505.9 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,682.0 | 1,120.0 | 1.50× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,667.7 | 1,110.3 | 1.50× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 769.7 | 511.7 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 330.4 | 219.3 | 1.51× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 657.2 | 435.9 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,061.4 | 2,030.4 | 1.51× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,782.5 | 3,833.5 | 1.51× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 160,671.8 | 106,442.8 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 684.2 | 452.5 | 1.51× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,609.5 | 3,045.9 | 1.51× faster |
| true divide | 1,024 elements | 1,008.6 | 666.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,180.3 | 6,058.9 | 1.52× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 927.1 | 611.8 | 1.52× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,276.5 | 5,459.9 | 1.52× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 390,657.6 | 257,427.8 | 1.52× faster |
| arange: bool | 1 elements | 319.5 | 210.4 | 1.52× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,689.2 | 3,088.0 | 1.52× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,800.9 | 3,816.1 | 1.52× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,237.9 | 4,103.1 | 1.52× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 542.6 | 356.6 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,229.5 | 6,066.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,878.0 | 32,745.0 | 1.52× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,880.3 | 3,860.3 | 1.52× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,193.8 | 13,250.5 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,058.7 | 32,833.3 | 1.52× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,076.8 | 2,017.8 | 1.52× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,836.1 | 3,826.8 | 1.53× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,218.9 | 3,421.9 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,047.7 | 32,784.3 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,379.0 | 6,142.0 | 1.53× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,878.0 | 3,848.9 | 1.53× faster |
| Arguments: unique equal nan | 512 elements | 11,743.8 | 7,688.4 | 1.53× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,719.8 | 3,742.3 | 1.53× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,844.6 | 3,823.5 | 1.53× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 5,891.6 | 3,853.8 | 1.53× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,583.7 | 67,063.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,111.6 | 2,033.9 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,113.3 | 32,754.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 49,987.7 | 32,670.3 | 1.53× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,584.0 | 67,013.3 | 1.53× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,166.3 | 13,173.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,066.3 | 32,705.7 | 1.53× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 516.9 | 337.5 | 1.53× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,944.5 | 1,269.5 | 1.53× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 766.5 | 500.4 | 1.53× faster |
| less | 1,024 elements | 583.8 | 380.8 | 1.53× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,789.5 | 3,775.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,442.3 | 32,868.7 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,471.0 | 53,730.5 | 1.53× faster |
| where | 1,024 elements | 1,725.4 | 1,122.7 | 1.54× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,875.0 | 3,820.5 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,373.3 | 32,745.0 | 1.54× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,634.3 | 8,208.0 | 1.54× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,270.0 | 825.0 | 1.54× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,697.7 | 3,695.5 | 1.54× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 751.2 | 487.2 | 1.54× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 653.4 | 423.7 | 1.54× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,269.2 | 3,416.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,766.3 | 1,145.1 | 1.54× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,367.2 | 4,126.1 | 1.54× faster |
| equal | 1,024 elements | 596.4 | 386.4 | 1.54× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 826.6 | 535.3 | 1.54× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,771.8 | 3,736.8 | 1.54× faster |
| arange: bool | 2 elements | 327.3 | 211.8 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,071.2 | 7,810.5 | 1.55× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 898.7 | 581.4 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,307.0 | 94,635.0 | 1.55× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,617.0 | 8,158.1 | 1.55× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 849.4 | 549.2 | 1.55× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,434.6 | 927.5 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,519.0 | 94,680.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,771.0 | 1,144.3 | 1.55× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,571.3 | 4,244.1 | 1.55× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 754.3 | 487.1 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,184.1 | 2,055.2 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 526.8 | 339.7 | 1.55× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,298.4 | 3,416.2 | 1.55× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 760.8 | 490.5 | 1.55× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,128.9 | 2,016.9 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,509.3 | 94,417.3 | 1.55× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,651.7 | 1,064.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,715.3 | 94,423.3 | 1.55× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 842.1 | 541.9 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,588.3 | 2,951.9 | 1.55× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,219.0 | 4,000.0 | 1.55× faster |
| linalg.det | 32 × 32 | 9,831.4 | 6,321.3 | 1.56× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,446.0 | 929.6 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,133.4 | 2,014.3 | 1.56× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 679.7 | 436.9 | 1.56× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,061.5 | 681.8 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,345.3 | 93,970.7 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 146,072.7 | 93,789.3 | 1.56× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,177.1 | 5,249.2 | 1.56× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,394.7 | 895.1 | 1.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,959,525.6 | 7,032,698.4 | 1.56× faster |
| determinant | 32 × 32 | 9,828.1 | 6,306.1 | 1.56× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 762.2 | 489.0 | 1.56× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 918.6 | 589.4 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,910.7 | 94,259.0 | 1.56× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,225.6 | 3,992.9 | 1.56× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,182.3 | 7,808.6 | 1.56× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,943.1 | 1,244.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,847.9 | 12,691.6 | 1.56× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,284.3 | 3,377.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,051.4 | 7,700.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,068.6 | 5,792.0 | 1.57× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 837.4 | 534.6 | 1.57× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,366.4 | 872.4 | 1.57× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,266.6 | 5,277.4 | 1.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,068.6 | 7,699.4 | 1.57× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,906.0 | 3,763.1 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,132.5 | 5,818.6 | 1.57× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,240,570.4 | 3,336,877.8 | 1.57× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,136.2 | 723.4 | 1.57× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 632.7 | 402.8 | 1.57× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,296.4 | 4,007.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,824.7 | 93,435.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,882.3 | 12,648.6 | 1.57× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,786.1 | 3,680.5 | 1.57× faster |
| arange: integer step float dtype | 576 elements | 867.9 | 551.7 | 1.57× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 801.0 | 509.0 | 1.57× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 901.0 | 572.5 | 1.57× faster |
| iterable | 3 elements | 130.7 | 83.0 | 1.57× faster |
| greater | 1,024 elements | 597.3 | 379.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,996.7 | 12,686.9 | 1.58× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,453.5 | 920.5 | 1.58× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,196.1 | 3,923.9 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,022.7 | 31,677.3 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,877.0 | 31,581.7 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,075.7 | 31,694.7 | 1.58× faster |
| iterable | 1,024 elements | 131.2 | 82.9 | 1.58× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 15,014.1 | 9,493.6 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,029.0 | 31,631.3 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,088.7 | 31,640.7 | 1.58× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 362,408.8 | 228,868.2 | 1.58× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,292.3 | 3,341.5 | 1.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,152.6 | 727.6 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,086.7 | 31,619.0 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,332.0 | 31,773.7 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,170.7 | 5,788.2 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,305.0 | 5,870.9 | 1.58× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,297.4 | 3,341.2 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,532.5 | 966.0 | 1.59× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 806.4 | 508.0 | 1.59× faster |
| bitwise not | 1,024 elements | 565.7 | 356.3 | 1.59× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 854.5 | 537.5 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,165.9 | 12,676.7 | 1.59× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 104,185.7 | 65,462.3 | 1.59× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,119.0 | 2,588.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 390.7 | 245.5 | 1.59× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 104,082.7 | 65,357.7 | 1.59× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 263,078.4 | 165,176.3 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,460.4 | 12,843.6 | 1.59× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 33,896.6 | 21,276.1 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,513.3 | 31,686.7 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,007.0 | 12,547.9 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,115.8 | 1,953.7 | 1.59× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 509.5 | 319.4 | 1.60× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 845.5 | 529.8 | 1.60× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 810.4 | 507.5 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,437.2 | 899.9 | 1.60× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 731.2 | 457.5 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,158.1 | 724.2 | 1.60× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 872.3 | 545.4 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,052.4 | 12,533.0 | 1.60× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 363,315.3 | 226,782.9 | 1.60× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 817.2 | 509.9 | 1.60× faster |
| less equal | 1,024 elements | 614.7 | 383.5 | 1.60× faster |
| nvarray | 1,024 elements | 295.4 | 184.2 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,501.7 | 936.4 | 1.60× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 814.3 | 507.7 | 1.60× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,420,372.7 | 885,611.0 | 1.60× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,755.7 | 1,717.9 | 1.60× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 732.9 | 456.7 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,404.4 | 12,711.9 | 1.61× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,848.1 | 107,044.0 | 1.61× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 816.2 | 508.4 | 1.61× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 738.0 | 459.3 | 1.61× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,854.7 | 163,404.2 | 1.61× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 494.9 | 307.6 | 1.61× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,371.0 | 2,094.5 | 1.61× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,932.1 | 2,440.7 | 1.61× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,199.8 | 744.1 | 1.61× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,128.5 | 699.6 | 1.61× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,416,406.3 | 877,903.0 | 1.61× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 520.0 | 322.3 | 1.61× faster |
| bitwise and | 1,024 elements | 678.2 | 420.0 | 1.61× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,435.5 | 3,985.1 | 1.61× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 752.1 | 465.4 | 1.62× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 726.5 | 449.2 | 1.62× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,351.5 | 162,184.4 | 1.62× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 376,096.2 | 232,353.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,815.4 | 8,534.3 | 1.62× faster |
| round | 1,024 elements | 1,397.9 | 863.1 | 1.62× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 739.9 | 456.7 | 1.62× faster |
| around | 1,024 elements | 1,482.7 | 915.0 | 1.62× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,442.3 | 1,507.1 | 1.62× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,944.7 | 163,285.7 | 1.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,448,929.2 | 3,357,292.8 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.0 | 302.8 | 1.62× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,955.2 | 2,433.4 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,898.1 | 8,550.4 | 1.63× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,213.2 | 2,591.7 | 1.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 469.2 | 288.3 | 1.63× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 653.1 | 401.0 | 1.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,132.5 | 695.0 | 1.63× faster |
| zeros | 3 elements | 171.0 | 105.0 | 1.63× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,410.8 | 865.7 | 1.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,131.5 | 54,072.8 | 1.63× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,419.3 | 160,958.7 | 1.63× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 265,392.3 | 162,620.3 | 1.63× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 489.9 | 300.1 | 1.63× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 507.0 | 310.3 | 1.63× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 904.6 | 553.4 | 1.63× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 763.5 | 466.9 | 1.64× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,378.2 | 3,899.7 | 1.64× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 375,869.8 | 229,628.0 | 1.64× faster |
| bitwise invert | 1,024 elements | 584.7 | 356.7 | 1.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 471.1 | 287.2 | 1.64× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 501.9 | 306.0 | 1.64× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 123,254.0 | 75,107.3 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,509.3 | 919.4 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,395.0 | 848.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,256.4 | 8,668.6 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,205.8 | 1,948.3 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,647.3 | 160,828.7 | 1.65× faster |
| empty | 3 elements | 171.1 | 104.0 | 1.65× faster |
| bitwise or | 1,024 elements | 691.4 | 420.0 | 1.65× faster |
| Array method: astype | 3 elements | 318.7 | 193.5 | 1.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 375,472.2 | 228,008.9 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,061.6 | 8,538.6 | 1.65× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 375,151.2 | 227,736.2 | 1.65× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 53,693.4 | 32,593.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,767.4 | 8,348.4 | 1.65× faster |
| sign | 1,024 elements | 1,238.6 | 750.8 | 1.65× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 123,334.3 | 74,750.0 | 1.65× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,610.0 | 7,641.6 | 1.65× faster |
| bitwise xor | 1,024 elements | 694.8 | 420.9 | 1.65× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 555.4 | 336.3 | 1.65× faster |
| zeros | 1,024 elements | 322.8 | 195.3 | 1.65× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 783.7 | 473.7 | 1.65× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,698.5 | 2,235.0 | 1.65× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 754.7 | 456.0 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,381.0 | 833.0 | 1.66× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,738.7 | 159,618.7 | 1.66× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 903.9 | 544.9 | 1.66× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,232.4 | 742.9 | 1.66× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 382.9 | 230.5 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,874.0 | 8,351.1 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,410.2 | 4,454.9 | 1.66× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,418,314.3 | 852,040.7 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,523.2 | 7,519.0 | 1.67× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 743.3 | 446.1 | 1.67× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 497.1 | 298.3 | 1.67× faster |
| where(condition): 2d | 512 × 2 | 5,506.7 | 3,303.5 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,811.3 | 11,882.1 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,164.9 | 698.0 | 1.67× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,263.9 | 1,955.4 | 1.67× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 540.7 | 323.9 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,130.7 | 677.2 | 1.67× faster |
| integer operator.add | 1,024 elements, int64 | 698.9 | 418.3 | 1.67× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 158,074.3 | 94,617.3 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,449.5 | 867.5 | 1.67× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,192.1 | 3,705.7 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,756.8 | 7,633.3 | 1.67× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,428,366.3 | 854,420.0 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,866.1 | 11,880.4 | 1.67× faster |
| greater equal | 1,024 elements | 638.6 | 381.9 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,421.0 | 849.0 | 1.67× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 971.8 | 579.8 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,886.7 | 11,862.9 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,987.1 | 11,915.3 | 1.68× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,515.0 | 7,460.6 | 1.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 733.9 | 437.5 | 1.68× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,312.0 | 782.0 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,954.4 | 11,891.1 | 1.68× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,917.1 | 102,419.7 | 1.68× faster |
| invert | 1,024 elements | 598.9 | 356.7 | 1.68× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,431.1 | 2,043.4 | 1.68× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,428.7 | 2,635.9 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,244.0 | 12,047.6 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,173.4 | 698.2 | 1.68× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,277.8 | 760.1 | 1.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 734.0 | 436.3 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,657.8 | 7,519.8 | 1.68× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,032.2 | 2,986.9 | 1.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,026.4 | 8,325.3 | 1.68× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 121,720.7 | 72,203.7 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,287.7 | 12,033.4 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 736.1 | 436.2 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,046.7 | 11,862.4 | 1.69× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 739.6 | 436.6 | 1.69× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 122,243.7 | 72,161.7 | 1.69× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 808.6 | 477.3 | 1.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,388.5 | 819.5 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,558.0 | 4,459.2 | 1.69× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 538.0 | 317.4 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 794.7 | 468.6 | 1.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,917.7 | 1,719.9 | 1.70× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 740.4 | 436.2 | 1.70× faster |
| Arguments: sort axis | 512 × 3, float64 | 29,221.5 | 17,212.3 | 1.70× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,940.7 | 1,142.6 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,588.9 | 4,456.6 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,295.9 | 8,395.1 | 1.70× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,208.5 | 709.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,780.6 | 4,567.4 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 839.5 | 492.7 | 1.70× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,478.9 | 2,627.9 | 1.70× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,470,094.2 | 3,207,700.4 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,288.1 | 1,925.3 | 1.71× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,103.1 | 43,351.2 | 1.71× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,077,224.4 | 6,478,210.6 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 732.7 | 428.4 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,361.9 | 4,304.7 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,465.5 | 4,364.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 798.8 | 467.0 | 1.71× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 753.6 | 440.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 799.8 | 467.5 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 715.6 | 418.3 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,499.9 | 51,698.6 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,525.7 | 4,391.1 | 1.71× faster |
| nvarray | 3 elements | 185.4 | 108.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,396.4 | 4,307.5 | 1.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 801.0 | 465.9 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,473.0 | 4,332.7 | 1.72× faster |
| in-place true divide | 1,024 elements | 1,610.0 | 932.5 | 1.73× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,320.7 | 58,068.5 | 1.73× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,259.5 | 729.0 | 1.73× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 580.5 | 335.6 | 1.73× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,374.4 | 1,948.2 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,309.4 | 3,642.6 | 1.73× faster |
| Arguments: argsort axis | 512 × 3, float64 | 26,476.6 | 15,273.2 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,319.2 | 760.3 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 364,851.2 | 210,063.8 | 1.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 514.0 | 295.9 | 1.74× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 514.1 | 295.7 | 1.74× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,176.5 | 1,826.8 | 1.74× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 599.3 | 344.3 | 1.74× faster |
| empty | 1,024 elements | 222.9 | 128.0 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,811.4 | 4,476.0 | 1.75× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 532.6 | 305.2 | 1.75× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,296.4 | 1,885.3 | 1.75× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,006.4 | 1,147.2 | 1.75× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 524.1 | 299.6 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,572.1 | 4,323.9 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,170.1 | 667.5 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,464.0 | 3,686.3 | 1.75× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,538.0 | 876.5 | 1.75× faster |
| arange: integer step | 10,000 elements | 3,406.5 | 1,940.7 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,676.9 | 4,371.9 | 1.76× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,373.6 | 782.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,557.0 | 4,301.1 | 1.76× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 336,383.5 | 191,433.7 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,557.3 | 4,296.7 | 1.76× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,429.4 | 812.6 | 1.76× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,506.1 | 1,423.6 | 1.76× faster |
| nonzero | 1,024 elements | 2,950.5 | 1,675.6 | 1.76× faster |
| Column-major output: add | 16 × 8, int64, transposed | 528.7 | 300.1 | 1.76× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 549,086.2 | 311,388.2 | 1.76× faster |
| integer negative | 1,024 elements, int64 | 597.3 | 338.6 | 1.76× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 963.4 | 546.0 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 799.4 | 452.9 | 1.76× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,240.5 | 1,835.7 | 1.77× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,847.8 | 3,878.9 | 1.77× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 714.6 | 404.1 | 1.77× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 445.1 | 251.1 | 1.77× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 541.5 | 305.4 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,329.5 | 749.6 | 1.77× faster |
| arcsinh | 3 elements | 407.8 | 229.9 | 1.77× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 493.8 | 278.4 | 1.77× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,905.8 | 2,763.1 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,322.3 | 744.7 | 1.78× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,249.2 | 703.4 | 1.78× faster |
| integer pow | 3 elements, int64 | 377.6 | 212.5 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,765.3 | 4,368.6 | 1.78× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 533.4 | 300.0 | 1.78× faster |
| Arguments: bincount minlength | 8 elements | 459.3 | 258.3 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,391.8 | 3,594.0 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,793.3 | 4,381.8 | 1.78× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,313.7 | 738.5 | 1.78× faster |
| integer power | 3 elements, int64 | 378.0 | 212.5 | 1.78× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 919.6 | 516.7 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 528.4 | 296.8 | 1.78× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,164.4 | 2,337.0 | 1.78× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 121,335.0 | 68,074.3 | 1.78× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,283.3 | 67,860.7 | 1.79× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,943.4 | 3,881.0 | 1.79× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 554,181.4 | 309,575.8 | 1.79× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 606.8 | 338.6 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 383.1 | 213.8 | 1.79× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 554,424.2 | 309,242.0 | 1.79× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,305.5 | 3,515.1 | 1.79× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,389.3 | 3,560.2 | 1.79× faster |
| sinh | 3 elements | 399.7 | 222.5 | 1.80× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,017.1 | 2,236.8 | 1.80× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,756.0 | 34,937.7 | 1.80× faster |
| Column-major output: less | 15 × 9, float64, transposed | 505.0 | 281.0 | 1.80× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,987.7 | 1,105.1 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,106.5 | 2,838.5 | 1.80× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,753.7 | 34,862.7 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.7 | 188.6 | 1.80× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,579.0 | 876.5 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,130.5 | 2,847.5 | 1.80× faster |
| Column-major output: add | 16 × 8, float64, transposed | 550.9 | 305.6 | 1.80× faster |
| expm1 | 3 elements | 380.6 | 211.1 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 808.5 | 448.4 | 1.80× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 121,240.3 | 67,184.0 | 1.80× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,606.0 | 889.5 | 1.81× faster |
| Column-major output: square | 16 × 8, float64, transposed | 518.7 | 287.2 | 1.81× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 153,588.0 | 84,951.3 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,294.0 | 2,928.0 | 1.81× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,495.4 | 3,591.2 | 1.81× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,322.7 | 67,061.7 | 1.81× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 562,749.8 | 311,027.6 | 1.81× faster |
| Column-major output: less | 16 × 8, float64, transposed | 500.4 | 276.5 | 1.81× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 500.6 | 276.5 | 1.81× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,603.5 | 885.5 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 879.5 | 485.3 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,271.5 | 2,908.0 | 1.81× faster |
| integer operator.negative | 1,024 elements, int64 | 589.2 | 324.5 | 1.82× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 338.6 | 186.3 | 1.82× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 879.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 819.0 | 449.9 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,877.5 | 1,579.8 | 1.82× faster |
| empty like | 3 elements | 282.4 | 155.0 | 1.82× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 159,191.0 | 87,340.0 | 1.82× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 156,538.0 | 85,834.7 | 1.82× faster |
| size | 1,024 elements | 232.6 | 127.5 | 1.82× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,238.4 | 678.0 | 1.83× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 4,053.0 | 2,217.0 | 1.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,197.0 | 654.5 | 1.83× faster |
| Contour: isfinite all | 2,048 elements | 1,472.7 | 804.8 | 1.83× faster |
| square | 1,024 elements | 708.9 | 387.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 471.8 | 257.6 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,264.0 | 690.0 | 1.83× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,877.1 | 1,024.7 | 1.83× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 556,309.0 | 303,483.7 | 1.83× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,886.7 | 1,029.1 | 1.83× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,864.8 | 1,016.7 | 1.83× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 33,804.5 | 18,415.8 | 1.84× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,237.8 | 674.2 | 1.84× faster |
| multiply | 1,024 elements | 805.7 | 438.6 | 1.84× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 506.3 | 275.6 | 1.84× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,782.0 | 21,105.3 | 1.84× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 12,118.6 | 6,594.7 | 1.84× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 549.7 | 299.0 | 1.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,571.7 | 20,976.0 | 1.84× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,527.7 | 66,631.7 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,160.1 | 630.6 | 1.84× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 342,641.9 | 186,236.4 | 1.84× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 516.1 | 280.5 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 270.7 | 147.1 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,098.6 | 1,139.3 | 1.84× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,181.2 | 3,897.7 | 1.84× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,374.5 | 4,542.5 | 1.84× faster |
| arange: float stop | 576 elements | 837.6 | 454.0 | 1.84× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 315,140.1 | 170,640.0 | 1.85× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,460.6 | 2,413.3 | 1.85× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,465.6 | 2,414.6 | 1.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,202.7 | 2,812.4 | 1.85× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,507.1 | 2,976.4 | 1.85× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,472.6 | 14,307.4 | 1.85× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,502.6 | 6,212.8 | 1.85× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,868.3 | 1,007.8 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,320.1 | 711.8 | 1.85× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 554,342.7 | 298,795.0 | 1.86× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,539.5 | 8,368.3 | 1.86× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 612,023.0 | 329,530.0 | 1.86× faster |
| log1p | 3 elements | 382.9 | 206.1 | 1.86× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 343,836.0 | 185,040.6 | 1.86× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,381.0 | 1,280.8 | 1.86× faster |
| remainder | 1,024 elements | 8,113.5 | 4,359.3 | 1.86× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,039.4 | 1,632.3 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 2,922.6 | 1,569.4 | 1.86× faster |
| concatenate | 1,024 elements | 1,060.6 | 569.4 | 1.86× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 469.5 | 252.0 | 1.86× faster |
| arange: integer step | 576 elements | 661.9 | 355.0 | 1.86× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,169.0 | 33,330.7 | 1.87× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 33,970.5 | 18,211.2 | 1.87× faster |
| mod | 1,024 elements | 8,142.5 | 4,362.4 | 1.87× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,051.3 | 33,242.0 | 1.87× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,540.8 | 2,964.0 | 1.87× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 315,419.9 | 168,702.6 | 1.87× faster |
| Array protocol: iter | 1,024 int64 elements | 26,583.7 | 14,211.0 | 1.87× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 616,672.3 | 329,584.3 | 1.87× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 123,759.0 | 66,142.3 | 1.87× faster |
| size | 3 elements | 225.0 | 120.2 | 1.87× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 496.9 | 265.4 | 1.87× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 530.2 | 283.0 | 1.87× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,503.7 | 9,869.9 | 1.87× faster |
| pow | 3 elements | 419.5 | 223.5 | 1.88× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 550,843.7 | 292,986.0 | 1.88× faster |
| squeeze | 1 × 16 × 64 | 313.8 | 166.9 | 1.88× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,184.3 | 629.2 | 1.88× faster |
| log10 | 3 elements | 388.1 | 206.1 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,123.8 | 597.0 | 1.88× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 532.2 | 282.7 | 1.88× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 523.4 | 277.8 | 1.88× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,044,814.0 | 553,964.8 | 1.89× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,551.8 | 822.0 | 1.89× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 534.7 | 283.2 | 1.89× faster |
| Column-major output: add | 15 × 9, int64, transposed | 569.8 | 301.5 | 1.89× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 580.1 | 306.8 | 1.89× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,720.6 | 1,967.6 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 520.0 | 274.9 | 1.89× faster |
| arctan | 3 elements | 382.5 | 202.3 | 1.89× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 265,964.9 | 140,545.3 | 1.89× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 4,937.2 | 2,608.2 | 1.89× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 525.9 | 277.8 | 1.89× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 506.4 | 267.4 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,409.0 | 1,270.5 | 1.90× faster |
| Column-major output: square | 15 × 9, float64, transposed | 547.5 | 288.7 | 1.90× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 404.5 | 213.1 | 1.90× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 282,767.7 | 148,944.0 | 1.90× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 572.9 | 301.4 | 1.90× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 572.7 | 301.1 | 1.90× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 489.0 | 257.2 | 1.90× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 123,002.7 | 64,665.3 | 1.90× faster |
| frombuffer.writable | 3 elements | 263.8 | 138.7 | 1.90× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 403.1 | 211.9 | 1.90× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 548,720.0 | 288,143.7 | 1.90× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,298.0 | 63,665.7 | 1.91× faster |
| squared length | 128 values, stepped bool | 294.7 | 154.4 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,768.5 | 2,498.0 | 1.91× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 488.7 | 256.0 | 1.91× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,225.0 | 2,736.8 | 1.91× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,115.2 | 1,631.5 | 1.91× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 6,989.8 | 3,660.6 | 1.91× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,378.0 | 720.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,651.0 | 3,476.0 | 1.91× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 531.5 | 277.6 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,620.0 | 3,455.5 | 1.92× faster |
| log2 | 3 elements | 378.7 | 197.6 | 1.92× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,857.1 | 136,088.0 | 1.92× faster |
| vecdot | 1,024 elements | 860.8 | 448.7 | 1.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,109.5 | 1,098.9 | 1.92× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 397.5 | 206.9 | 1.92× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 534.6 | 278.1 | 1.92× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 309,998.1 | 161,118.3 | 1.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,927.5 | 2,560.0 | 1.92× faster |
| log | 3 elements | 378.5 | 196.6 | 1.92× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 510.8 | 264.9 | 1.93× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,794.2 | 1,967.5 | 1.93× faster |
| sin out **Below 2.0×** | 8 elements | 446.0 | 231.1 | 1.93× faster |
| Column-major output: add | 15 × 9, float64, transposed | 592.3 | 306.7 | 1.93× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 581.6 | 301.0 | 1.93× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,469.1 | 1,277.0 | 1.93× faster |
| subtract | 1,024 elements | 862.8 | 446.2 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 544.4 | 281.5 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,322.0 | 2,750.7 | 1.93× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 123,244.7 | 63,692.7 | 1.93× faster |
| in-place floor divide | 1,024 elements | 2,055.5 | 1,062.0 | 1.94× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,982.3 | 2,573.6 | 1.94× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 886.1 | 457.2 | 1.94× faster |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 13,647.7 | 7,035.3 | 1.94× faster |
| arctan2 | 3 elements | 431.6 | 222.4 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,946.7 | 1,518.0 | 1.94× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,062.0 | 65,933.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 540.6 | 278.2 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,691.1 | 1,384.5 | 1.94× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,441.5 | 1,255.6 | 1.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,145.5 | 3,158.5 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 479.8 | 246.5 | 1.95× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,877.0 | 62,594.3 | 1.95× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,123,141.2 | 1,090,219.0 | 1.95× faster |
| power | 3 elements | 435.9 | 223.8 | 1.95× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 551.9 | 283.3 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 477.0 | 244.7 | 1.95× faster |
| exp | 3 elements | 384.4 | 197.2 | 1.95× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,369.4 | 1,727.9 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,312.0 | 2,209.4 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,597.0 | 2,867.2 | 1.95× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,881.4 | 1,987.7 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 488.4 | 250.1 | 1.95× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 478.1 | 244.8 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,989.3 | 2,553.0 | 1.95× faster |
| count nonzero | 3 elements | 279.0 | 142.8 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,308.7 | 2,203.7 | 1.96× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,230.1 | 628.1 | 1.96× faster |
| integer mod | 3 elements, int64 | 397.0 | 202.6 | 1.96× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 360,841.2 | 184,138.6 | 1.96× faster |
| frombuffer | 1,024 elements | 272.6 | 139.1 | 1.96× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 475.2 | 242.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,824.5 | 3,481.0 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,794.3 | 8,563.1 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,810.3 | 8,565.4 | 1.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,277.0 | 2,688.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,855.0 | 3,491.5 | 1.96× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,241.9 | 1,651.1 | 1.96× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 649.9 | 330.7 | 1.97× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,280.7 | 3,704.2 | 1.97× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,754.0 | 66,005.7 | 1.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 361,019.2 | 183,202.4 | 1.97× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,977.8 | 132,434.4 | 1.97× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 603.5 | 306.2 | 1.97× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,406.0 | 1,727.9 | 1.97× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 629.4 | 319.3 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 448.1 | 227.3 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,096,786.4 | 1,063,518.0 | 1.97× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,713.1 | 2,389.8 | 1.97× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,882.7 | 2,474.8 | 1.97× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 360,762.4 | 182,751.0 | 1.97× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 477.9 | 241.7 | 1.98× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,350.9 | 211,064.9 | 1.98× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,705.9 | 2,379.7 | 1.98× faster |
| add | 1,024 elements | 812.5 | 410.6 | 1.98× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 296,471.9 | 149,732.2 | 1.98× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 552,154.3 | 278,816.7 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,307,371.8 | 1,164,823.8 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,722.0 | 74,029.3 | 1.98× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 296,684.8 | 149,551.6 | 1.98× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 453.5 | 228.5 | 1.98× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,688.7 | 64,839.3 | 1.98× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,311.7 | 64,560.3 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 865,368.8 | 435,353.0 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 398.7 | 200.1 | 1.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,417.5 | 711.5 | 1.99× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,196.3 | 1,603.7 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,626.6 | 815.7 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 718.1 | 359.7 | 2.00× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 550,433.0 | 275,566.7 | 2.00× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 400.6 | 200.5 | 2.00× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 564,480.3 | 282,434.7 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,672.9 | 1,337.4 | 2.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 473,757.1 | 236,935.9 | 2.00× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,888.4 | 2,444.5 | 2.00× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 146,847.0 | 73,396.7 | 2.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,047.6 | 237,309.6 | 2.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,676.3 | 237,510.2 | 2.00× faster |
| flatnonzero | 1,024 elements | 3,444.2 | 1,718.4 | 2.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,374.3 | 2,679.1 | 2.01× faster |
| arcsin | 3 elements | 398.6 | 198.6 | 2.01× faster |
| Output reuse: floor | 8 × 3, float64 | 375.1 | 186.9 | 2.01× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 552,167.3 | 275,114.3 | 2.01× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,772.2 | 3,374.2 | 2.01× faster |
| random.rand | 1,024 elements | 6,296.8 | 3,136.9 | 2.01× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,000.8 | 1,991.6 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 789.2 | 392.8 | 2.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,743.0 | 236,516.5 | 2.01× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 38,228.6 | 19,003.1 | 2.01× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 460.9 | 229.1 | 2.01× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 536.1 | 266.4 | 2.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,484.7 | 2,724.0 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 740.3 | 367.6 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,462.1 | 2,216.0 | 2.01× faster |
| Array method: min | 1,024 elements | 755.9 | 375.3 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,488.9 | 2,226.9 | 2.02× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,008.0 | 1,986.1 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,494.1 | 2,226.0 | 2.02× faster |
| ravel multi index | 1,024 elements | 5,858.0 | 2,901.0 | 2.02× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,966.6 | 1,469.0 | 2.02× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 360,861.5 | 178,615.6 | 2.02× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 568.2 | 281.1 | 2.02× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,420.0 | 2,680.3 | 2.02× faster |
| Array method: copy | 3 elements | 243.9 | 120.6 | 2.02× faster |
| negative | 1,024 elements | 638.9 | 315.2 | 2.03× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 361,078.2 | 178,126.7 | 2.03× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 361,638.8 | 178,384.3 | 2.03× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,672.0 | 205,964.1 | 2.03× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 420,295.1 | 206,908.7 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 741.3 | 364.9 | 2.03× faster |
| Array method: flatten | 3 elements | 247.6 | 121.9 | 2.03× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,023.4 | 1,979.6 | 2.03× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 647.3 | 318.2 | 2.03× faster |
| integer add | 1,024 elements, int64 | 726.1 | 356.9 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,357.6 | 9,022.6 | 2.03× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 121,717.3 | 59,813.7 | 2.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,784.2 | 1,859.4 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 545.1 | 267.8 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,507.4 | 2,214.3 | 2.04× faster |
| Output reuse: assign bool to bool | 10,000 elements | 619.6 | 304.4 | 2.04× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 38,538.3 | 18,931.6 | 2.04× faster |
| Output reuse: ceil | 8 × 3, float64 | 375.1 | 184.1 | 2.04× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,911.8 | 1,919.8 | 2.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,627.2 | 2,760.8 | 2.04× faster |
| bincount | 3 elements | 391.9 | 192.2 | 2.04× faster |
| in-place power | 3 elements | 511.0 | 250.5 | 2.04× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 279,269.3 | 136,876.0 | 2.04× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 514.3 | 251.8 | 2.04× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 132,879.7 | 65,042.3 | 2.04× faster |
| mod | 3 elements | 399.6 | 195.5 | 2.04× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,088.5 | 8,356.6 | 2.04× faster |
| interp.periodic | 1,024 elements | 39,033.3 | 19,064.6 | 2.05× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 517.7 | 252.8 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 373.0 | 182.1 | 2.05× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 122,621.7 | 59,851.7 | 2.05× faster |
| Output reuse: assign float to bool | 10,000 elements | 628.0 | 306.5 | 2.05× faster |
| square | 3 elements | 377.5 | 184.2 | 2.05× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,953.6 | 3,881.1 | 2.05× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,430.5 | 697.5 | 2.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,297.0 | 64,991.0 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,960.2 | 1,930.5 | 2.05× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 548.6 | 267.2 | 2.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,959.0 | 3,875.4 | 2.05× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 640.9 | 312.0 | 2.05× faster |
| Array method: max | 1,024 elements | 771.8 | 375.6 | 2.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 383.2 | 186.5 | 2.06× faster |
| rint | 3 elements | 367.9 | 178.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 468.6 | 227.8 | 2.06× faster |
| floor divide | 1,024 elements | 9,502.5 | 4,618.6 | 2.06× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 474.6 | 230.5 | 2.06× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,819.1 | 1,854.8 | 2.06× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 471.9 | 229.2 | 2.06× faster |
| integer remainder | 3 elements, int64 | 411.2 | 199.6 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,375.9 | 2,608.9 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,163.4 | 2,020.3 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,443.4 | 2,155.3 | 2.06× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 667.2 | 323.6 | 2.06× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,413.6 | 1,655.0 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,410.9 | 2,622.5 | 2.06× faster |
| floor divide | 3 elements | 402.6 | 195.1 | 2.06× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 518.7 | 251.3 | 2.06× faster |
| unravel index | 3 elements | 827.0 | 400.5 | 2.06× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 39,999.5 | 19,370.6 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 735.6 | 355.8 | 2.07× faster |
| cumprod | 1,024 elements | 5,181.9 | 2,506.6 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,448.0 | 2,150.4 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,422.4 | 2,137.8 | 2.07× faster |
| Output reuse: square | 8 × 3, float64 | 372.7 | 180.1 | 2.07× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 682.7 | 329.9 | 2.07× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 510.1 | 246.5 | 2.07× faster |
| tan | 3 elements | 355.1 | 171.6 | 2.07× faster |
| integer subtract | 1,024 elements, int64 | 737.1 | 356.0 | 2.07× faster |
| integer operator.power | 3 elements, int64 | 427.4 | 206.4 | 2.07× faster |
| argmin | 1,024 elements | 1,163.1 | 561.6 | 2.07× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 508.9 | 245.2 | 2.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,941.8 | 146,907.0 | 2.08× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 550.7 | 265.3 | 2.08× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,101.4 | 147,414.8 | 2.08× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,892.2 | 1,873.9 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,424.1 | 2,129.2 | 2.08× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 509.9 | 245.2 | 2.08× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,935.4 | 2,854.1 | 2.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,938.9 | 2,854.0 | 2.08× faster |
| Contour: readonly view | 36 × 2, float64 | 257.5 | 123.7 | 2.08× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,917.8 | 3,321.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,454.2 | 2,138.2 | 2.08× faster |
| signbit | 3 elements | 369.5 | 177.4 | 2.08× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 135,249.0 | 64,910.7 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 739.6 | 354.8 | 2.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 420,763.8 | 201,568.4 | 2.09× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,787.4 | 855.9 | 2.09× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 362,903.4 | 173,766.2 | 2.09× faster |
| copysign | 3 elements | 403.0 | 193.0 | 2.09× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 475.3 | 227.5 | 2.09× faster |
| Output reuse: assign int to float | 576 elements | 601.4 | 287.8 | 2.09× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,482.8 | 2,624.0 | 2.09× faster |
| ndim | 1,024 elements | 183.6 | 87.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,598.5 | 764.8 | 2.09× faster |
| isinf | 3 elements | 382.2 | 182.8 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,508.0 | 2,632.0 | 2.09× faster |
| Output reuse: assign bool to float | 576 elements | 605.4 | 289.2 | 2.09× faster |
| arange: fractional step | 576 elements | 841.1 | 401.8 | 2.09× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 372,762.8 | 178,049.0 | 2.09× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 307,113.8 | 146,687.0 | 2.09× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,227.1 | 2,495.7 | 2.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,504.0 | 2,627.6 | 2.09× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,952.6 | 3,795.7 | 2.10× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,203.6 | 2,483.2 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 476.9 | 227.6 | 2.10× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,188.4 | 146,449.0 | 2.10× faster |
| integer operator.invert | 1,024 elements, int64 | 627.0 | 298.9 | 2.10× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,493.4 | 1,664.7 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,423.0 | 2,584.2 | 2.10× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,979.3 | 3,802.3 | 2.10× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,007.3 | 1,909.2 | 2.10× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,854.5 | 1,836.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,478.2 | 2,131.2 | 2.10× faster |
| Contour: same column | 10,000 × 2, float64 | 244.3 | 116.2 | 2.10× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,308.9 | 2,526.2 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 481.9 | 229.3 | 2.10× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,487.1 | 15,932.2 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,246.2 | 2,020.1 | 2.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,070.9 | 8,588.6 | 2.10× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,113.8 | 1,953.9 | 2.11× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,329.3 | 2,530.9 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,252.4 | 8,188.5 | 2.11× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,425.2 | 1,625.2 | 2.11× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,752.0 | 2,729.0 | 2.11× faster |
| arange: descending float | 576 elements | 834.0 | 395.5 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.1 | 211.5 | 2.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,144.1 | 8,598.3 | 2.11× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,345.7 | 1,585.5 | 2.11× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 962.3 | 456.0 | 2.11× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 944.5 | 447.5 | 2.11× faster |
| Contour: readonly view | 12 × 2, float64 | 261.3 | 123.8 | 2.11× faster |
| ndim | 3 elements | 183.3 | 86.8 | 2.11× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,536.5 | 1,200.5 | 2.11× faster |
| integer true divide | 1,024 elements, int64 | 2,464.9 | 1,165.6 | 2.11× faster |
| arange: integer step float dtype | 10,000 elements | 5,540.2 | 2,619.6 | 2.11× faster |
| Contour: readonly view | 100 × 2, float64 | 259.4 | 122.6 | 2.12× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,175.4 | 1,972.9 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,316.1 | 8,181.6 | 2.12× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,944.4 | 1,863.1 | 2.12× faster |
| Arguments: transpose axes | 8 × 3, float64 | 468.5 | 221.3 | 2.12× faster |
| fabs | 3 elements | 374.0 | 176.6 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,825.8 | 2,278.8 | 2.12× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 665.8 | 314.2 | 2.12× faster |
| trunc | 3 elements | 379.0 | 178.8 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,494.1 | 2,591.7 | 2.12× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,931.5 | 1,854.1 | 2.12× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 531.4 | 250.6 | 2.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,371.7 | 2,532.7 | 2.12× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,301.3 | 27,956.2 | 2.12× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,203.2 | 9,521.6 | 2.12× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 139,950.3 | 65,934.7 | 2.12× faster |
| integer divide | 1,024 elements, int64 | 2,479.1 | 1,167.9 | 2.12× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,375.7 | 2,530.6 | 2.12× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,252.8 | 2,472.5 | 2.12× faster |
| nonzero | 3 elements | 511.5 | 240.7 | 2.12× faster |
| Output reuse: sqrt | 8 × 3, float64 | 362.0 | 170.3 | 2.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,446.0 | 1,150.7 | 2.13× faster |
| array | 3 elements | 327.8 | 154.2 | 2.13× faster |
| isnan | 3 elements | 382.3 | 179.7 | 2.13× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,067.8 | 501.6 | 2.13× faster |
| Contour: readonly view | 1,000 × 2, float64 | 261.0 | 122.6 | 2.13× faster |
| Output reuse: assign bool to int | 576 elements | 596.6 | 280.1 | 2.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,368.3 | 3,458.9 | 2.13× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,945.6 | 1,851.2 | 2.13× faster |
| abs | 1,024 elements | 667.6 | 313.2 | 2.13× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 40,368.1 | 18,933.4 | 2.13× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,332.2 | 1,562.5 | 2.13× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,883.6 | 1,820.3 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,570.5 | 2,610.5 | 2.13× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 587.5 | 275.0 | 2.14× faster |
| absolute | 1,024 elements | 669.8 | 313.4 | 2.14× faster |
| remainder | 3 elements | 417.4 | 195.2 | 2.14× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,921.0 | 1,831.9 | 2.14× faster |
| Output reuse: assign float to bool | 576 elements | 488.2 | 227.8 | 2.14× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,947.8 | 908.9 | 2.14× faster |
| Output reuse: assign int to bool | 10,000 elements | 649.7 | 303.0 | 2.14× faster |
| Output reuse: assign int to int | 576 elements | 589.2 | 274.6 | 2.15× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 520.3 | 242.4 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,848.3 | 2,257.9 | 2.15× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,283.4 | 1,062.9 | 2.15× faster |
| Output reuse: assign float to float | 576 elements | 589.4 | 274.2 | 2.15× faster |
| Output reuse: assign int to bool | 576 elements | 487.3 | 226.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,927.5 | 2,292.0 | 2.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,295.7 | 3,392.3 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,830.5 | 2,244.5 | 2.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,573.1 | 2,589.4 | 2.15× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 528.7 | 245.6 | 2.15× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,968.6 | 1,843.0 | 2.15× faster |
| Arguments: interp boundaries | 8 elements | 1,433.5 | 665.7 | 2.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,409.2 | 1,582.6 | 2.15× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,666.9 | 1,701.6 | 2.15× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,212.8 | 1,954.2 | 2.16× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 526.5 | 244.2 | 2.16× faster |
| Output reuse: assign bool to bool | 576 elements | 487.2 | 226.0 | 2.16× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,248.4 | 2,433.6 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,818.5 | 1,770.6 | 2.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,376.9 | 2,492.6 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,254.8 | 2,434.9 | 2.16× faster |
| Arguments: fromiter count | 8 Python integers | 725.4 | 336.1 | 2.16× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,553.0 | 1,182.1 | 2.16× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,908.1 | 1,809.1 | 2.16× faster |
| frombuffer | 3 elements | 271.8 | 125.8 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,710.0 | 2,641.5 | 2.16× faster |
| sin | 3 elements | 351.9 | 162.7 | 2.16× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 530.3 | 245.1 | 2.16× faster |
| cos | 3 elements | 355.5 | 164.2 | 2.16× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,883.6 | 1,791.4 | 2.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,476.4 | 2,064.7 | 2.17× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 521.9 | 240.5 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 382.0 | 176.1 | 2.17× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 523.2 | 241.1 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,953.5 | 2,281.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,337.1 | 1,536.2 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,772.5 | 2,196.1 | 2.17× faster |
| arccos | 3 elements | 348.3 | 160.2 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,295.2 | 2,435.2 | 2.17× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 517.3 | 237.9 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,705.5 | 9,058.0 | 2.18× faster |
| Output reuse: signbit | 8 × 3, float64 | 368.0 | 169.1 | 2.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,766.3 | 2,648.4 | 2.18× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 528.5 | 242.7 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,596.6 | 732.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,134.5 | 2,353.5 | 2.18× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,227.5 | 1,478.5 | 2.18× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,724.1 | 1,705.5 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.4 | 475.5 | 2.18× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 526.1 | 240.8 | 2.18× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 523.9 | 239.8 | 2.19× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,254.6 | 3,318.8 | 2.19× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,963.5 | 898.1 | 2.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,878.8 | 1,773.0 | 2.19× faster |
| Output reuse: assign float to int | 576 elements | 613.7 | 280.5 | 2.19× faster |
| Array method: readonly_view | 3 elements | 256.2 | 117.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,797.5 | 2,648.0 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,312.8 | 2,426.6 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 1,002.4 | 457.7 | 2.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,405.8 | 3,377.7 | 2.19× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,938.8 | 70,652.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,113.0 | 2,331.5 | 2.19× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,975.3 | 900.5 | 2.19× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,863.7 | 8,597.7 | 2.19× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,796.4 | 818.4 | 2.20× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,915.0 | 1,781.5 | 2.20× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,001.7 | 455.1 | 2.20× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,059.6 | 1,842.9 | 2.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,565.9 | 1,618.1 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,005.5 | 456.2 | 2.20× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,142.9 | 1,425.0 | 2.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,312.6 | 1,955.1 | 2.21× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,988.7 | 1,807.7 | 2.21× faster |
| Array method: copy | 1,024 elements | 412.6 | 187.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 383.0 | 173.4 | 2.21× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,006.6 | 908.8 | 2.21× faster |
| Arguments: full array fill | 8 × 3, float64 | 656.8 | 297.4 | 2.21× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 524.5 | 237.3 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,091.8 | 1,399.0 | 2.21× faster |
| Array method: readonly_view | 1,024 elements | 255.3 | 115.5 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 419.5 | 189.5 | 2.21× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 731,986.3 | 330,710.7 | 2.21× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,312.5 | 1,044.7 | 2.21× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 749.8 | 338.7 | 2.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 386.6 | 174.6 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,933.3 | 2,227.6 | 2.21× faster |
| fmin | 3 elements | 435.6 | 196.7 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 609.0 | 274.7 | 2.22× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,114,337.0 | 953,546.8 | 2.22× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,072.7 | 118,542.7 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 610.1 | 274.9 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 378.8 | 170.7 | 2.22× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,270.4 | 572.3 | 2.22× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,592.5 | 35,823.3 | 2.22× faster |
| fmax | 3 elements | 434.1 | 195.3 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,710.9 | 769.5 | 2.22× faster |
| Output reuse: radians | 8 × 3, float64 | 386.6 | 173.8 | 2.22× faster |
| arange: float stop | 10,000 elements | 5,483.2 | 2,465.4 | 2.22× faster |
| concatenate | 3 elements | 609.2 | 273.9 | 2.22× faster |
| Contour: same column | 1,000 × 2, float64 | 237.3 | 106.7 | 2.22× faster |
| integer positive | 1,024 elements, int64 | 628.6 | 282.6 | 2.22× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 733,386.3 | 329,540.0 | 2.23× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,556.6 | 1,148.8 | 2.23× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 554.5 | 248.8 | 2.23× faster |
| copysign | 1,024 elements | 1,322.6 | 593.4 | 2.23× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,596.4 | 1,612.2 | 2.23× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 182,374.8 | 81,694.8 | 2.23× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,055.0 | 1,816.3 | 2.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,156.5 | 6,787.7 | 2.23× faster |
| squared length | 128 values, packed bool | 252.8 | 113.2 | 2.23× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,636.0 | 117,989.7 | 2.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,165.3 | 6,784.5 | 2.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,775.8 | 84,440.1 | 2.24× faster |
| operator.xor | 1,024 elements | 761.0 | 340.2 | 2.24× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,702.0 | 84,344.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,268.6 | 567.0 | 2.24× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,551.9 | 84,227.9 | 2.24× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,047.2 | 914.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,188.9 | 530.8 | 2.24× faster |
| Contour: fill rows | 40 × 2, float64 | 679.6 | 303.2 | 2.24× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,545.1 | 1,135.2 | 2.24× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,965.9 | 3,552.8 | 2.24× faster |
| prod | 1,024 elements | 2,551.3 | 1,137.8 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,422.3 | 1,971.8 | 2.24× faster |
| sqrt out | 8 elements | 395.1 | 176.1 | 2.24× faster |
| arange: descending float | 10,000 elements | 5,519.3 | 2,458.1 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,408.5 | 1,072.0 | 2.25× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,146.5 | 510.2 | 2.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 271,060.7 | 120,621.3 | 2.25× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,048.3 | 117,052.3 | 2.25× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,854.3 | 84,000.8 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 392.7 | 174.5 | 2.25× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,994.4 | 1,773.2 | 2.25× faster |
| arange: fractional step | 10,000 elements | 5,545.0 | 2,459.9 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,465.7 | 1,980.0 | 2.26× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 270,341.0 | 119,762.7 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,204.1 | 533.1 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 385.7 | 170.7 | 2.26× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,134.0 | 3,152.9 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,502.0 | 1,989.5 | 2.26× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,318.0 | 116,300.7 | 2.26× faster |
| dot | 1,024 elements | 663.6 | 293.0 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 364.6 | 160.9 | 2.27× faster |
| Contour: same column | 40 × 2, float64 | 234.8 | 103.6 | 2.27× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 548.8 | 242.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,849.8 | 2,138.1 | 2.27× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,042,315.2 | 2,218,596.6 | 2.27× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 962.0 | 423.0 | 2.27× faster |
| Array method: flatten | 1,024 elements | 434.1 | 190.8 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,277.6 | 561.4 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,486.5 | 1,969.5 | 2.28× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 638.7 | 280.3 | 2.28× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,055.0 | 6,592.0 | 2.28× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,848.7 | 3,436.0 | 2.28× faster |
| empty like | 1,024 elements | 343.7 | 150.5 | 2.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,289,199.4 | 4,503,490.4 | 2.28× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 183,334.7 | 80,139.2 | 2.29× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,100.4 | 3,536.9 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,232.0 | 537.9 | 2.29× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,631.3 | 12,498.8 | 2.29× faster |
| hypot | 3 elements | 402.9 | 175.5 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 376.5 | 164.0 | 2.30× faster |
| arange: float dtype | 10,000 elements | 5,568.2 | 2,424.1 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,287.5 | 560.2 | 2.30× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,718.5 | 3,357.7 | 2.30× faster |
| arange | 1,024 elements | 697.2 | 303.2 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,169.4 | 508.1 | 2.30× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 774.8 | 336.7 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,202.5 | 522.5 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,244.1 | 540.2 | 2.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,841.5 | 2,102.3 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,172.5 | 508.3 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,174.8 | 508.7 | 2.31× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,760.6 | 5,089.9 | 2.31× faster |
| fromiter | 3 elements | 581.2 | 251.5 | 2.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,695.8 | 1,599.3 | 2.31× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,473,214.0 | 637,033.3 | 2.31× faster |
| degrees | 3 elements | 341.9 | 147.8 | 2.31× faster |
| Output reuse: fabs | 8 × 3, float64 | 388.7 | 168.0 | 2.31× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,453,383.3 | 628,087.7 | 2.31× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,894.5 | 12,475.5 | 2.32× faster |
| column stack | 1,024 elements | 2,733.5 | 1,180.2 | 2.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 629,718.4 | 271,821.2 | 2.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,566.7 | 7,150.8 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,513.6 | 652.9 | 2.32× faster |
| rad2deg | 3 elements | 342.9 | 147.9 | 2.32× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,023.6 | 1,303.0 | 2.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,207.5 | 6,539.0 | 2.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,031.3 | 443.4 | 2.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,946.4 | 7,280.2 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.5 | 527.7 | 2.33× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,143.9 | 2,205.4 | 2.33× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,561.9 | 3,241.1 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,477.2 | 632.4 | 2.34× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,892.3 | 229,265.2 | 2.34× faster |
| Output reuse: abs | 8 × 3, float64 | 379.7 | 162.2 | 2.34× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,562.2 | 1,520.9 | 2.34× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,607.8 | 1,539.2 | 2.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,716.5 | 1,585.1 | 2.34× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 536,967.5 | 229,013.5 | 2.34× faster |
| transpose | 1 × 3 | 390.7 | 166.6 | 2.35× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 700.2 | 298.5 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.5 | 2,344.9 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,256.7 | 535.6 | 2.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,112.1 | 473.3 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,236.2 | 525.7 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,039.9 | 442.0 | 2.35× faster |
| count nonzero | 128 values, packed bool | 256.2 | 108.7 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,195.5 | 507.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,261.4 | 534.9 | 2.36× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 662.3 | 280.8 | 2.36× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,081.8 | 8,091.1 | 2.36× faster |
| result type | 1,024 elements | 191.3 | 81.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,244.6 | 525.2 | 2.37× faster |
| result type | 3 elements | 191.6 | 80.8 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,202.1 | 507.0 | 2.37× faster |
| operator.floordiv | 3 elements | 452.7 | 190.5 | 2.38× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,520.4 | 3,164.8 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,219.0 | 511.5 | 2.38× faster |
| in-place right shift | 1,024 elements | 1,330.0 | 558.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,206.1 | 504.8 | 2.39× faster |
| sqrt | 3 elements | 337.8 | 141.4 | 2.39× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,813.0 | 6,603.5 | 2.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 908.8 | 379.4 | 2.40× faster |
| squared distance | 1,024 elements | 1,626.4 | 678.0 | 2.40× faster |
| radians | 3 elements | 355.6 | 147.9 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,257.2 | 522.7 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,032.1 | 3,754.6 | 2.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,164.4 | 899.7 | 2.41× faster |
| arange: float dtype | 576 elements | 925.0 | 384.3 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,297.7 | 538.8 | 2.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 22,944.6 | 9,526.2 | 2.41× faster |
| ceil | 3 elements | 349.9 | 145.2 | 2.41× faster |
| deg2rad | 3 elements | 356.9 | 147.9 | 2.41× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,281.1 | 9,234.0 | 2.41× faster |
| transpose | 16 × 64 | 390.7 | 161.9 | 2.41× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,610.0 | 10,611.0 | 2.41× faster |
| reshape | 1,024 elements | 672.6 | 278.5 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,449.4 | 2,256.3 | 2.42× faster |
| atleast 2d | 1,024 elements | 481.9 | 199.5 | 2.42× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 22,900.2 | 9,470.8 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 4,190.8 | 1,729.4 | 2.42× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,468.4 | 9,271.0 | 2.42× faster |
| fmin.different | 3 elements | 423.6 | 174.8 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,231.3 | 507.8 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 619.0 | 255.2 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,160.9 | 478.2 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,522.5 | 220,916.4 | 2.43× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,899.0 | 1,192.9 | 2.43× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,726.5 | 6,471.0 | 2.43× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 660.2 | 271.6 | 2.43× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,546.7 | 2,692.9 | 2.43× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,968.7 | 3,689.0 | 2.43× faster |
| shape | 3 elements | 206.5 | 84.9 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.2 | 489.4 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.2 | 2,236.6 | 2.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,423.9 | 9,191.5 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,931.6 | 3,659.2 | 2.44× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,726.0 | 6,442.7 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,076.1 | 1,259.6 | 2.44× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,472.5 | 220,725.1 | 2.44× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,108,775.9 | 453,312.4 | 2.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,529.1 | 6,348.8 | 2.45× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,764.5 | 3,172.3 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,478.4 | 2,237.9 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.6 | 488.8 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,825.6 | 1,970.8 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 645.8 | 263.7 | 2.45× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 653.7 | 266.9 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,219.8 | 497.8 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,234.6 | 503.4 | 2.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 911.2 | 371.4 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,435.2 | 2,213.8 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,676.1 | 1,903.5 | 2.46× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,605.0 | 653.3 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,178.4 | 479.5 | 2.46× faster |
| atleast 1d | 1,024 elements | 248.6 | 101.1 | 2.46× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 627,769.4 | 255,122.2 | 2.46× faster |
| Arguments: diag offset | 8 × 3, float64 | 891.7 | 362.4 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.4 | 507.7 | 2.46× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 657.4 | 267.1 | 2.46× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,652.9 | 2,700.2 | 2.46× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,658.3 | 9,193.7 | 2.46× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,179.5 | 478.5 | 2.46× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,702.9 | 690.8 | 2.47× faster |
| Arguments: diag offset | 512 × 3, float64 | 921.3 | 373.7 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.8 | 2,229.9 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,544.8 | 1,842.3 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,031.8 | 1,633.9 | 2.47× faster |
| atleast 1d | 3 elements | 248.5 | 100.6 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,256.7 | 508.7 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,276.4 | 516.6 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,206.7 | 488.2 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 524.3 | 212.1 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,241.8 | 502.4 | 2.47× faster |
| isscalar | 1,024 elements | 701.2 | 283.6 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.4 | 480.3 | 2.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,653.8 | 7,134.8 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,245.2 | 503.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.8 | 484.2 | 2.48× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 634,716.6 | 255,165.6 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,275.4 | 512.2 | 2.49× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 567.8 | 228.0 | 2.49× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,906.8 | 6,787.4 | 2.49× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 627,998.1 | 252,114.8 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,162.8 | 466.8 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,717.7 | 7,112.3 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,904.3 | 1,968.4 | 2.49× faster |
| atleast 2d | 3 elements | 481.2 | 193.1 | 2.49× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,490.2 | 3,406.4 | 2.49× faster |
| integer mod | 1,024 elements, int64 | 8,517.9 | 3,417.3 | 2.49× faster |
| isscalar | 3 elements | 703.0 | 281.9 | 2.49× faster |
| floor | 3 elements | 365.3 | 146.3 | 2.50× faster |
| integer remainder | 1,024 elements, int64 | 8,533.4 | 3,417.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,663.7 | 1,866.6 | 2.50× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,259.0 | 97,359.3 | 2.50× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,185.2 | 6,874.5 | 2.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,126.5 | 450.5 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 399.4 | 159.7 | 2.50× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,169.0 | 867.2 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,205.0 | 481.7 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,674.1 | 1,468.7 | 2.50× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,688.0 | 1,472.5 | 2.50× faster |
| logical or | 3 elements | 383.8 | 153.2 | 2.51× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 589.8 | 235.3 | 2.51× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,690.3 | 1,471.5 | 2.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,161.3 | 7,638.6 | 2.51× faster |
| bitwise not | 3 elements | 340.2 | 135.5 | 2.51× faster |
| invert | 3 elements | 340.5 | 135.5 | 2.51× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,712.4 | 1,079.8 | 2.51× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 629,155.3 | 250,441.8 | 2.51× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,975.8 | 3,572.4 | 2.51× faster |
| shape | 1,024 elements | 214.3 | 85.3 | 2.51× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,494.7 | 197,123.1 | 2.51× faster |
| Output reuse: hypot | 8 × 3, float64 | 777.6 | 309.3 | 2.51× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,653.5 | 1,851.0 | 2.51× faster |
| operator.divmod | 1,024 elements | 10,190.3 | 4,050.1 | 2.52× faster |
| Arguments: searchsorted right | 512 elements | 1,012.6 | 402.4 | 2.52× faster |
| random.uniform | 1,024 elements | 8,096.4 | 3,217.1 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 688.4 | 273.5 | 2.52× faster |
| logical not | 3 elements | 360.8 | 143.3 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 688.6 | 273.5 | 2.52× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 654.1 | 259.6 | 2.52× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,395.4 | 3,332.3 | 2.52× faster |
| integer abs | 3 elements, int64 | 341.1 | 135.4 | 2.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,943,237.0 | 1,167,958.2 | 2.52× faster |
| around.decimals | 3 elements | 2,201.8 | 873.7 | 2.52× faster |
| round.decimals | 3 elements | 2,268.4 | 900.0 | 2.52× faster |
| integer divmod | 1,024 elements, int64 | 10,152.7 | 4,027.7 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,218.6 | 483.2 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,590.4 | 1,819.8 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,037.8 | 411.4 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,230.4 | 487.6 | 2.52× faster |
| operator.divmod | 3 elements | 974.4 | 385.9 | 2.52× faster |
| integer absolute | 3 elements, int64 | 341.2 | 135.1 | 2.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 768.6 | 304.3 | 2.53× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 315.2 | 124.8 | 2.53× faster |
| multiply | 3 elements | 378.9 | 149.8 | 2.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,131.2 | 446.8 | 2.53× faster |
| integer positive | 3 elements, int64 | 355.1 | 140.2 | 2.53× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 316.3 | 124.8 | 2.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,573.5 | 10,874.8 | 2.54× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,076.5 | 182,569.3 | 2.54× faster |
| add | 3 elements | 379.7 | 149.7 | 2.54× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 313.7 | 123.7 | 2.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,264.1 | 6,804.4 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,485.0 | 1,767.5 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,230.2 | 484.8 | 2.54× faster |
| arange | 3 elements | 372.4 | 146.7 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,162.8 | 1,639.6 | 2.54× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,352.1 | 532.4 | 2.54× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,621.0 | 3,001.0 | 2.54× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 307.3 | 121.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,669.3 | 1,837.3 | 2.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,124.9 | 442.6 | 2.54× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,908.4 | 3,504.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,292.8 | 508.2 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,678.8 | 1,838.4 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,672.5 | 1,442.2 | 2.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 789.3 | 309.9 | 2.55× faster |
| reshape | 3 elements | 666.5 | 261.7 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,538.5 | 1,781.5 | 2.55× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 765,802.4 | 300,459.0 | 2.55× faster |
| sign | 3 elements | 367.4 | 144.1 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,303.1 | 2,079.2 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,046.4 | 410.2 | 2.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,666.8 | 653.4 | 2.55× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,179.5 | 853.8 | 2.55× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 714.1 | 279.5 | 2.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,224.2 | 2,044.7 | 2.55× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 767,016.2 | 300,093.0 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,197.3 | 468.4 | 2.56× faster |
| count nonzero | 1,024 elements | 793.6 | 310.3 | 2.56× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 318.6 | 124.5 | 2.56× faster |
| positive | 3 elements | 360.9 | 141.1 | 2.56× faster |
| logical and | 3 elements | 398.9 | 155.9 | 2.56× faster |
| integer negative | 3 elements, int64 | 345.0 | 134.8 | 2.56× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,422.4 | 3,290.1 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,051.8 | 1,582.7 | 2.56× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 668.9 | 261.1 | 2.56× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 825.5 | 322.2 | 2.56× faster |
| integer maximum | 3 elements, int64 | 381.4 | 148.8 | 2.56× faster |
| divide | 3 elements | 381.0 | 148.6 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,887.0 | 11,267.0 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 242,490.7 | 94,557.2 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,314.9 | 2,072.4 | 2.56× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,430,554.4 | 557,747.2 | 2.56× faster |
| true divide | 3 elements | 381.2 | 148.6 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.8 | 1,432.8 | 2.57× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 242,563.8 | 94,493.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,266.5 | 493.3 | 2.57× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,969.2 | 766.8 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,636.6 | 7,644.9 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,204.8 | 469.0 | 2.57× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,194.5 | 854.2 | 2.57× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,970.5 | 9,716.5 | 2.57× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,904.5 | 9,689.5 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,279.8 | 2,052.7 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 312.3 | 121.3 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,736.5 | 1,840.0 | 2.57× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 478,828.5 | 185,949.6 | 2.58× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 719.9 | 279.5 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 715.6 | 277.7 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 716.2 | 277.9 | 2.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,072.9 | 185,861.3 | 2.58× faster |
| bitwise invert | 3 elements | 357.8 | 138.7 | 2.58× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,382.0 | 535.0 | 2.58× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,704.3 | 20,397.0 | 2.58× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 721.4 | 279.1 | 2.59× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 710.6 | 274.8 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,326.6 | 512.9 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,633.8 | 10,295.4 | 2.59× faster |
| integer multiply | 3 elements, int64 | 372.9 | 144.1 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,232.5 | 1,634.9 | 2.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,762.6 | 7,246.2 | 2.59× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,683.9 | 187,137.7 | 2.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,369.1 | 7,863.5 | 2.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,213.3 | 56,047.3 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 963.8 | 371.9 | 2.59× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,548.7 | 7,926.4 | 2.59× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,673.1 | 7,974.3 | 2.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,388.7 | 56,073.3 | 2.59× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,878.5 | 186,906.0 | 2.59× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,424.0 | 7,869.3 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,680.3 | 59,912.7 | 2.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,715.3 | 20,282.0 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,532.7 | 59,801.0 | 2.60× faster |
| divmod | 3 elements | 952.1 | 365.9 | 2.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,660.3 | 20,236.7 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,239.5 | 3,163.4 | 2.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,836.8 | 10,302.9 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,611.7 | 7,911.7 | 2.61× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,565.0 | 20,172.0 | 2.61× faster |
| 2D vector absolute value | pre-existing rows | 349.3 | 133.9 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,008.1 | 386.0 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,313.3 | 3,181.0 | 2.61× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 781.5 | 299.0 | 2.61× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,610.3 | 2,911.2 | 2.61× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 155,399.3 | 59,425.0 | 2.62× faster |
| subtract | 3 elements | 390.7 | 149.4 | 2.62× faster |
| Arguments: searchsorted right | 8 elements | 960.2 | 366.8 | 2.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,102.0 | 6,914.4 | 2.62× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 764.5 | 292.0 | 2.62× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,614.4 | 7,869.3 | 2.62× faster |
| in-place multiply | 1,024 elements | 1,296.0 | 494.5 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.2 | 512.0 | 2.62× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,466.0 | 559.0 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 976.2 | 372.2 | 2.62× faster |
| maximum | 3 elements | 389.8 | 148.2 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,017.1 | 386.7 | 2.63× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 155,566.0 | 59,117.7 | 2.63× faster |
| squeeze | 1 × 3 | 309.5 | 117.5 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.4 | 443.1 | 2.63× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,668.7 | 2,911.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,192.8 | 452.6 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,263.5 | 479.2 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 976.3 | 370.2 | 2.64× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,658.8 | 2,904.0 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 967.3 | 366.7 | 2.64× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 575,314.5 | 218,057.6 | 2.64× faster |
| fliplr | 1,024 elements | 382.9 | 145.1 | 2.64× faster |
| logical xor | 3 elements | 393.7 | 149.2 | 2.64× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,199.1 | 3,103.9 | 2.64× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,176.6 | 3,095.2 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.3 | 511.5 | 2.64× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,152.4 | 1,192.1 | 2.64× faster |
| integer minimum | 3 elements, int64 | 395.5 | 149.5 | 2.64× faster |
| minimum | 3 elements | 390.8 | 147.8 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,018.9 | 384.8 | 2.65× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 576,588.5 | 217,728.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 983.7 | 371.2 | 2.65× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,059.3 | 399.6 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 983.8 | 371.1 | 2.65× faster |
| frombuffer.offset | 3 elements | 505.6 | 190.7 | 2.65× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 239,682,220.7 | 90,352,055.0 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,004.2 | 378.4 | 2.65× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,077.5 | 1,158.8 | 2.66× faster |
| integer divmod | 3 elements, int64 | 992.0 | 373.5 | 2.66× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 574,807.4 | 216,221.3 | 2.66× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,309.1 | 7,635.9 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,530.0 | 1,326.9 | 2.66× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,343.7 | 1,255.8 | 2.66× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 576,846.0 | 216,632.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,262.9 | 474.2 | 2.66× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,063.6 | 399.3 | 2.66× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,757.5 | 237,335.9 | 2.67× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,105.9 | 414.2 | 2.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,180.7 | 1,939.2 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,020.8 | 77,450.6 | 2.67× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,743.2 | 2,896.2 | 2.67× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 150,014.3 | 56,074.3 | 2.68× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 929.1 | 347.2 | 2.68× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,460.7 | 919.4 | 2.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,485.7 | 928.6 | 2.68× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,097.7 | 40,383.7 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.6 | 441.8 | 2.68× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,147.0 | 40,341.3 | 2.68× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,142.5 | 77,202.9 | 2.68× faster |
| ptp | 1,024 elements | 2,528.3 | 941.6 | 2.69× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,671.5 | 7,697.1 | 2.69× faster |
| integer subtract | 3 elements, int64 | 386.5 | 143.9 | 2.69× faster |
| interp.unordered | 3 elements | 911.9 | 339.4 | 2.69× faster |
| abs | 3 elements | 368.4 | 137.1 | 2.69× faster |
| integer floor divide | 1,024 elements, int64 | 8,324.4 | 3,098.0 | 2.69× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,873.3 | 4,790.7 | 2.69× faster |
| absolute | 3 elements | 368.3 | 136.9 | 2.69× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,027.5 | 381.9 | 2.69× faster |
| bitwise or | 3 elements | 387.5 | 144.0 | 2.69× faster |
| bitwise and | 3 elements | 388.4 | 144.3 | 2.69× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,393.3 | 8,307.7 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,173.8 | 435.3 | 2.70× faster |
| inner | 1,024 elements | 886.1 | 328.5 | 2.70× faster |
| bitwise xor | 3 elements | 387.9 | 143.5 | 2.70× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,781.1 | 76,450.3 | 2.70× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,841.1 | 76,452.4 | 2.71× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,370.6 | 8,267.1 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,374.9 | 76,604.7 | 2.71× faster |
| operator.floordiv | 1,024 elements | 8,379.7 | 3,092.0 | 2.71× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,399.2 | 885.2 | 2.71× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,465.7 | 909.1 | 2.71× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,741.9 | 8,370.6 | 2.72× faster |
| integer add | 3 elements, int64 | 392.4 | 144.4 | 2.72× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 207,209.0 | 76,226.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,009.1 | 371.2 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 691.4 | 254.3 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,086.9 | 399.7 | 2.72× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,748.8 | 8,362.8 | 2.72× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,399.3 | 76,149.1 | 2.72× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,131.6 | 415.5 | 2.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,084.7 | 14,716.9 | 2.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,130.9 | 415.2 | 2.72× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,827.4 | 1,037.9 | 2.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,189.7 | 14,746.1 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,334.3 | 489.5 | 2.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,445,922.0 | 530,351.0 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 998.7 | 366.3 | 2.73× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,085.1 | 764.7 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,087.3 | 398.0 | 2.73× faster |
| interp | 3 elements | 929.7 | 340.0 | 2.73× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,110.4 | 1,502.8 | 2.74× faster |
| 3D vector absolute value | pre-existing rows | 368.9 | 134.8 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.6 | 395.4 | 2.74× faster |
| right shift | 3 elements | 387.6 | 141.3 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.4 | 512.2 | 2.75× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,419.1 | 3,792.5 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,087.8 | 395.9 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,101.8 | 400.9 | 2.75× faster |
| diagonal | 32 × 32 | 640.4 | 233.0 | 2.75× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,235.3 | 449.3 | 2.75× faster |
| squared length | 1,024 elements | 761.1 | 276.6 | 2.75× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,108.1 | 402.3 | 2.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,480.1 | 900.2 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 764.0 | 277.1 | 2.76× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,116.0 | 1,489.1 | 2.76× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,327.8 | 14,585.9 | 2.76× faster |
| integer equal | 3 elements, int64 | 374.7 | 135.5 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 974.6 | 352.4 | 2.77× faster |
| left shift | 3 elements | 392.1 | 141.7 | 2.77× faster |
| negative | 3 elements | 374.7 | 135.4 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,294.7 | 467.7 | 2.77× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,936.7 | 2,865.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,241.5 | 8,747.0 | 2.77× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,053.8 | 14,441.8 | 2.77× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,770.8 | 7,848.3 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.2 | 467.9 | 2.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,585.0 | 931.1 | 2.78× faster |
| diagonal | 1 × 3 | 641.2 | 230.9 | 2.78× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,992.6 | 4,679.1 | 2.78× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,872.0 | 7,862.1 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,021.2 | 367.0 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,894.0 | 16,479.8 | 2.78× faster |
| not equal | 3 elements | 392.1 | 140.8 | 2.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 996.0 | 357.4 | 2.79× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,588.0 | 569.5 | 2.79× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,168.0 | 4,720.8 | 2.79× faster |
| Arguments: take clip | 8 × 3, float64 | 994.8 | 356.3 | 2.79× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,506.9 | 43,491.2 | 2.79× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,982.6 | 198,223.0 | 2.79× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,174.5 | 420.0 | 2.80× faster |
| integer less | 3 elements, int64 | 385.2 | 137.6 | 2.80× faster |
| less | 3 elements | 392.8 | 140.2 | 2.80× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,819.5 | 15,988.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,142.8 | 407.5 | 2.80× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,715.0 | 611.3 | 2.81× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,673.5 | 7,725.5 | 2.81× faster |
| array equal | 1,024 elements | 1,678.4 | 597.4 | 2.81× faster |
| flip | 3 elements | 454.7 | 161.8 | 2.81× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,437.3 | 867.2 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,552.4 | 908.0 | 2.81× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,655.0 | 197,232.9 | 2.81× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,398.3 | 197,121.4 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,220.9 | 5,411.2 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,091.8 | 5,362.9 | 2.81× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,488.3 | 196,663.1 | 2.82× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,099.3 | 196,496.0 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,128.5 | 400.2 | 2.82× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,202.2 | 196,177.2 | 2.83× faster |
| Arguments: repeat counts | 8 × 3, float64 | 859.1 | 304.1 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,136.9 | 402.4 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,960.0 | 1,755.0 | 2.83× faster |
| less equal | 3 elements | 392.6 | 138.9 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,931.0 | 1,742.5 | 2.83× faster |
| integer not equal | 3 elements, int64 | 388.2 | 137.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,323.1 | 466.8 | 2.83× faster |
| integer less equal | 3 elements, int64 | 388.9 | 137.0 | 2.84× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,957.8 | 7,725.7 | 2.84× faster |
| flip | 1,024 elements | 454.1 | 159.8 | 2.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,841.5 | 999.3 | 2.84× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,720.2 | 1,306.7 | 2.85× faster |
| Output reuse: take | 8 × 3, float64 | 1,505.6 | 528.7 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 958.8 | 336.5 | 2.85× faster |
| integer greater | 3 elements, int64 | 390.0 | 136.7 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,802.5 | 1,683.0 | 2.85× faster |
| fromiter | 1,024 elements | 26,156.1 | 9,159.1 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.3 | 466.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,005.4 | 351.5 | 2.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,544.5 | 17,305.9 | 2.86× faster |
| integer greater equal | 3 elements, int64 | 390.7 | 136.4 | 2.86× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,101.1 | 4,571.0 | 2.87× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 863.9 | 301.4 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,010.3 | 352.2 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,009.2 | 351.3 | 2.87× faster |
| searchsorted | 3 elements | 903.8 | 314.6 | 2.87× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,455.8 | 63,137.8 | 2.87× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,148.1 | 3,181.8 | 2.88× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,672.2 | 929.2 | 2.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,809.1 | 629.1 | 2.88× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,091.2 | 1,420.8 | 2.88× faster |
| Array method: prod | 3 elements | 654.7 | 227.3 | 2.88× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,176.7 | 63,227.9 | 2.88× faster |
| normalize | 1,024 elements | 2,745.7 | 952.4 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,018.4 | 353.2 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,567.8 | 2,624.2 | 2.88× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,704.9 | 6,137.7 | 2.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 990.9 | 343.5 | 2.88× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,376.9 | 477.0 | 2.89× faster |
| equal | 3 elements | 406.6 | 140.6 | 2.89× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,518.0 | 524.5 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,025.9 | 354.1 | 2.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,634.4 | 908.9 | 2.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,040.7 | 358.9 | 2.90× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,358.8 | 146,551.2 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,025.0 | 1,731.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,725.9 | 1,283.3 | 2.90× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 426,812.2 | 146,983.6 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,009.2 | 347.5 | 2.90× faster |
| operator.matmul | 1,024 elements | 863.5 | 297.1 | 2.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,822.1 | 971.0 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 963.3 | 331.0 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,046.2 | 359.4 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,023.1 | 351.3 | 2.91× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 616,946.2 | 211,819.2 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,027.2 | 352.6 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.9 | 351.4 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,069.7 | 1,396.1 | 2.92× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,300.2 | 14,165.2 | 2.92× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,658.8 | 59,877.8 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,143.2 | 391.9 | 2.92× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 36,976.8 | 12,675.1 | 2.92× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 36,934.8 | 12,660.0 | 2.92× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 607,862.2 | 208,328.0 | 2.92× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,509.3 | 517.3 | 2.92× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,103.0 | 1,063.4 | 2.92× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,594.0 | 1,231.5 | 2.92× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,003.8 | 343.9 | 2.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,868.5 | 1,668.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,033.6 | 354.1 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,887.5 | 1,673.5 | 2.92× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,182.3 | 12,724.2 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,157.8 | 395.9 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,728.6 | 1,274.2 | 2.93× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,197.8 | 3,141.8 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,572.1 | 1,220.1 | 2.93× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,454.7 | 59,553.5 | 2.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,665.7 | 567.3 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 439,781.3 | 149,765.0 | 2.94× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,430.4 | 1,848.4 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,036.8 | 352.9 | 2.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 439,738.5 | 149,626.2 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,108.0 | 3,099.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,589.3 | 1,220.0 | 2.94× faster |
| greater | 3 elements | 407.4 | 138.5 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,027.5 | 349.1 | 2.94× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,215.5 | 3,130.6 | 2.94× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,203.5 | 3,126.0 | 2.94× faster |
| Arguments: full like array fill | 8 × 3, float64 | 800.6 | 271.9 | 2.94× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,920.5 | 6,085.9 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,722.4 | 1,602.9 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,040.5 | 353.1 | 2.95× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,045.7 | 1,371.4 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.9 | 478.2 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,584.1 | 1,214.4 | 2.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 431.0 | 146.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,233.5 | 2,111.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 821.5 | 278.2 | 2.95× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,000.6 | 338.8 | 2.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 727.4 | 246.2 | 2.95× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,093.5 | 1,385.5 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.3 | 350.9 | 2.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,022.0 | 3,049.5 | 2.96× faster |
| greater equal | 3 elements | 411.1 | 138.9 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,282.0 | 2,121.5 | 2.96× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,243.1 | 3,120.4 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 997.4 | 336.6 | 2.96× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,232.0 | 1,090.0 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,161.5 | 391.7 | 2.97× faster |
| Array method: sum | 1,024 elements | 800.6 | 269.7 | 2.97× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,082.1 | 1,038.3 | 2.97× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,000.3 | 336.9 | 2.97× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,578.5 | 2,551.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,669.6 | 1,571.9 | 2.97× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,739.1 | 1,595.3 | 2.97× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,896.7 | 71,229.1 | 2.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,857.0 | 71,148.0 | 2.98× faster |
| logical not | 1,024 elements | 1,141.3 | 382.1 | 2.99× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 433,411.1 | 145,093.6 | 2.99× faster |
| fliplr | 3 elements | 395.9 | 132.5 | 2.99× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,943.3 | 985.0 | 2.99× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 433,999.5 | 145,244.5 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 994.4 | 332.8 | 2.99× faster |
| integer operator.positive | 3 elements, int64 | 361.3 | 120.9 | 2.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,736.9 | 1,248.8 | 2.99× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,077.5 | 3,033.2 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,665.3 | 1,224.1 | 2.99× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,977,641.4 | 659,749.8 | 3.00× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,182.5 | 12,403.2 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 362.4 | 120.8 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,005.1 | 335.0 | 3.00× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,977,674.6 | 659,052.8 | 3.00× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,296.7 | 12,427.1 | 3.00× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,098.9 | 4,695.7 | 3.00× faster |
| trace | 1 × 3 | 1,054.9 | 351.2 | 3.00× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,287.1 | 12,408.8 | 3.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,471.2 | 8,142.3 | 3.01× faster |
| 2D vector addition | pre-existing rows | 409.9 | 136.3 | 3.01× faster |
| positive | 1,024 elements | 850.7 | 282.7 | 3.01× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,597.3 | 2,523.6 | 3.01× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.5 | 1,096.0 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.3 | 348.7 | 3.01× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,933.5 | 973.5 | 3.01× faster |
| hstack | 1,024 elements | 1,821.4 | 603.9 | 3.02× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,186.0 | 5,033.6 | 3.02× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,279.5 | 1,087.0 | 3.02× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,097.7 | 3,013.3 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 364.0 | 120.5 | 3.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,225,034.2 | 1,067,548.0 | 3.02× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,653.7 | 875.5 | 3.03× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 967.0 | 319.0 | 3.03× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,311.0 | 1,091.5 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.8 | 402.4 | 3.03× faster |
| matmul | 1,024 elements | 900.0 | 296.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 963.0 | 317.3 | 3.04× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,162.8 | 3,018.7 | 3.04× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,390.9 | 457.9 | 3.04× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,886.2 | 8,849.7 | 3.04× faster |
| copy | 3 elements | 432.0 | 142.1 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.8 | 356.2 | 3.04× faster |
| diag | 32 elements | 1,442.9 | 474.4 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,197.3 | 1,379.6 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,108.1 | 364.2 | 3.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,868.4 | 613.5 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.3 | 364.2 | 3.05× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,703.8 | 887.4 | 3.05× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,154.5 | 378.7 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,062.8 | 348.5 | 3.05× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,319.0 | 432.3 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,091.5 | 357.1 | 3.06× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 979,320.9 | 320,090.1 | 3.06× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,691.1 | 879.4 | 3.06× faster |
| bool | scalar 1,024 | 260.7 | 85.0 | 3.07× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,337.8 | 436.2 | 3.07× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,185.4 | 56,782.9 | 3.07× faster |
| trace | 32 × 32 | 1,058.1 | 344.5 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,231.7 | 401.0 | 3.07× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,717.0 | 884.5 | 3.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,239.5 | 4,959.2 | 3.07× faster |
| 3D vector negation | pre-existing rows | 378.1 | 122.9 | 3.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,537.3 | 1,149.4 | 3.08× faster |
| Arguments: fromiter count | 512 Python integers | 12,371.7 | 4,019.6 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 981.5 | 318.8 | 3.08× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,358.0 | 1,089.0 | 3.08× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,760.0 | 29,416.7 | 3.09× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,965.6 | 2,256.3 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,072.9 | 347.4 | 3.09× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,525.4 | 56,445.2 | 3.09× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,339.5 | 433.1 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,063.6 | 343.8 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,010.0 | 326.3 | 3.10× faster |
| 2D vector negation | pre-existing rows | 378.1 | 122.1 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 983.7 | 317.7 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,058.4 | 341.6 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.6 | 358.7 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 989.8 | 319.1 | 3.10× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 747.5 | 241.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.9 | 358.7 | 3.10× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,647.9 | 2,463.8 | 3.10× faster |
| 3D vector component-wise division | pre-existing rows | 421.9 | 135.9 | 3.10× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,635.4 | 2,454.2 | 3.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,860.4 | 24,695.0 | 3.11× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,334.6 | 19,698.3 | 3.11× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,123.2 | 11,911.0 | 3.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,274.6 | 408.9 | 3.12× faster |
| 2D vector component-wise division | pre-existing rows | 422.4 | 135.5 | 3.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,975.5 | 11,851.3 | 3.12× faster |
| bool | scalar 3 | 258.1 | 82.6 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 999.4 | 319.8 | 3.13× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 36,906.1 | 11,802.1 | 3.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.6 | 408.7 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 963.7 | 307.9 | 3.13× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,964.5 | 947.0 | 3.13× faster |
| 3D vector unary plus | pre-existing rows | 383.7 | 122.5 | 3.13× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,103.6 | 11,843.9 | 3.13× faster |
| ix | 1,024 elements | 1,990.0 | 634.7 | 3.14× faster |
| copy | 1,024 elements | 702.4 | 223.9 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,001.6 | 319.3 | 3.14× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 36,934.8 | 11,772.9 | 3.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 73,921.6 | 23,536.4 | 3.14× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,493.7 | 2,704.0 | 3.14× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 67,114,121.3 | 21,355,074.7 | 3.14× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,473.7 | 787.0 | 3.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,516.7 | 24,657.3 | 3.14× faster |
| diag | 3 elements | 1,111.1 | 353.4 | 3.14× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,650.4 | 3,704.5 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 966.2 | 307.1 | 3.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,146.2 | 1,953.7 | 3.15× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,736.4 | 19,619.3 | 3.15× faster |
| array equiv | 1,024 elements | 1,922.6 | 610.5 | 3.15× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 146,006.0 | 46,292.3 | 3.15× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 574,270.6 | 182,055.4 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,015.6 | 321.8 | 3.16× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,007.0 | 11,724.0 | 3.16× faster |
| where | 3 elements | 827.2 | 262.0 | 3.16× faster |
| 2D vector unary plus | pre-existing rows | 382.7 | 121.2 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,676.9 | 1,163.2 | 3.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.6 | 408.1 | 3.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.4 | 408.6 | 3.16× faster |
| random.rand | 3 elements | 607.5 | 192.0 | 3.16× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,110.2 | 20,857.8 | 3.17× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 580,217.8 | 183,058.4 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,012.8 | 319.5 | 3.17× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,524.8 | 796.3 | 3.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,341.5 | 1,682.3 | 3.18× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,783.8 | 4,340.6 | 3.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 583,186.8 | 183,551.2 | 3.18× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 461,110.2 | 145,098.9 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 382.5 | 120.4 | 3.18× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,012.1 | 318.4 | 3.18× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 392,005.0 | 123,226.2 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,159.5 | 364.5 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,023.5 | 321.3 | 3.19× faster |
| rollaxis | 16 × 64 | 635.2 | 199.4 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,032.7 | 324.0 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.8 | 115.6 | 3.19× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,534.7 | 1,108.3 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 394,543.7 | 123,660.5 | 3.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,912.8 | 1,224.7 | 3.19× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,659.5 | 2,708.3 | 3.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,513.6 | 785.6 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,113.2 | 347.1 | 3.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,107.0 | 1,904.0 | 3.21× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,948.4 | 62,948.3 | 3.21× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,853.8 | 2,447.1 | 3.21× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,616.3 | 815.1 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 435.3 | 135.5 | 3.21× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,590.4 | 806.7 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 1,309.5 | 3.21× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 13,969.2 | 4,345.7 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.3 | 357.8 | 3.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 583,457.2 | 181,419.4 | 3.22× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,489.1 | 773.5 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,153.5 | 358.3 | 3.22× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,478.8 | 770.0 | 3.22× faster |
| vstack | 1,024 elements | 2,309.5 | 717.1 | 3.22× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,867.6 | 2,439.7 | 3.22× faster |
| eye | 2 × 2 | 1,065.3 | 330.0 | 3.23× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,098.5 | 650.0 | 3.23× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,973.9 | 2,159.8 | 3.23× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,599.6 | 2,351.5 | 3.23× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,002.3 | 2,164.5 | 3.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,244.5 | 1,930.0 | 3.24× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,067.3 | 4,345.9 | 3.24× faster |
| argwhere | 1,024 elements | 5,258.2 | 1,623.3 | 3.24× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,566.5 | 792.2 | 3.24× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 544,732.8 | 168,034.0 | 3.24× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,529.5 | 10,033.0 | 3.24× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 746,647.8 | 230,179.8 | 3.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,140.7 | 62,315.9 | 3.24× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,873.3 | 44,942.7 | 3.25× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 366,015.4 | 112,757.0 | 3.25× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,575.3 | 793.3 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,966.1 | 1,221.7 | 3.25× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,251.5 | 62,236.0 | 3.25× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,904.0 | 4,277.9 | 3.25× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,505.2 | 1,077.7 | 3.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 611.4 | 188.0 | 3.25× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,774.8 | 4,232.3 | 3.25× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,620.1 | 497.6 | 3.26× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,168.9 | 358.9 | 3.26× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,829,754.4 | 561,661.4 | 3.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,334.8 | 1,943.1 | 3.26× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,210.8 | 61,976.0 | 3.26× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,940.8 | 1,513.3 | 3.26× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,569.0 | 786.8 | 3.27× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,676.8 | 12,149.5 | 3.27× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 407,546.8 | 124,765.5 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,974.9 | 1,215.9 | 3.27× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,498.1 | 458.0 | 3.27× faster |
| cumsum | 1,024 elements | 3,863.7 | 1,179.3 | 3.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,629.3 | 6,903.3 | 3.28× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,081.4 | 62,221.0 | 3.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,720.9 | 524.5 | 3.28× faster |
| integer operator.multiply | 3 elements, int64 | 431.5 | 131.5 | 3.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,193.1 | 363.5 | 3.28× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,511.0 | 460.2 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,087.3 | 331.1 | 3.28× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 384,299.3 | 116,998.1 | 3.28× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,987.8 | 1,518.1 | 3.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 617.8 | 188.0 | 3.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,088.6 | 331.1 | 3.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,854.3 | 44,628.3 | 3.29× faster |
| ix | 3 elements | 1,984.3 | 603.0 | 3.29× faster |
| 3D vector addition | pre-existing rows | 448.6 | 136.3 | 3.29× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,585.4 | 785.1 | 3.29× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,671.7 | 810.9 | 3.29× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 189,078.2 | 57,383.0 | 3.30× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 189,165.4 | 57,392.5 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,127.2 | 341.9 | 3.30× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 147,101.3 | 44,603.0 | 3.30× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,379.6 | 57,073.6 | 3.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,139.1 | 61,240.9 | 3.30× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,757.0 | 129,284.0 | 3.30× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,139.0 | 10,038.8 | 3.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 433.3 | 131.2 | 3.30× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,593.6 | 61,005.5 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,176.2 | 355.8 | 3.31× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,196.4 | 361.9 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,968.0 | 1,502.3 | 3.31× faster |
| 2D vector component-wise multiplication | pre-existing rows | 451.8 | 136.6 | 3.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,133.4 | 342.6 | 3.31× faster |
| 3D vector subtraction | pre-existing rows | 452.1 | 136.5 | 3.31× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,379.2 | 61,082.6 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,041.7 | 1,520.3 | 3.32× faster |
| 3D vector component-wise multiplication | pre-existing rows | 454.3 | 137.0 | 3.32× faster |
| integer operator.add | 3 elements, int64 | 435.8 | 131.2 | 3.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,168.3 | 1,856.8 | 3.32× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,068.6 | 4,233.6 | 3.32× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 386,912.5 | 116,405.3 | 3.32× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,551.4 | 466.5 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,778.9 | 2,037.9 | 3.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,159.7 | 348.5 | 3.33× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,257.8 | 1,579.6 | 3.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,402.6 | 1,620.7 | 3.33× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,867,111.4 | 559,646.4 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,945.9 | 1,482.1 | 3.34× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,859.5 | 557.1 | 3.34× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,948.0 | 1,181.8 | 3.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 630.2 | 188.5 | 3.34× faster |
| Output reuse: any | 512 × 3, float64 | 7,738.4 | 2,313.7 | 3.34× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,606.8 | 1,676.2 | 3.34× faster |
| in-place add | 1,024 elements | 1,195.5 | 357.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,961.6 | 1,481.5 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,063.4 | 1,511.0 | 3.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 40,045.9 | 11,943.4 | 3.35× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,816.4 | 541.6 | 3.35× faster |
| operator.right shift | 3 elements | 443.7 | 132.3 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,109.5 | 1,523.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,247.0 | 1,265.9 | 3.36× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,202.9 | 4,230.8 | 3.36× faster |
| Output reuse: divide | 8 × 3, float64 | 597.4 | 177.9 | 3.36× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,094.5 | 623.5 | 3.36× faster |
| logical and: int64 / int scalar first | 10,000 elements | 14,015.0 | 4,171.9 | 3.36× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,554.8 | 462.6 | 3.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,145.0 | 340.4 | 3.36× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,098.1 | 8,646.9 | 3.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 146,065.3 | 43,384.0 | 3.37× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,014,545.4 | 1,192,049.6 | 3.37× faster |
| Array method: all | 1,024 elements | 1,290.9 | 383.3 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,514.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,160.0 | 1,234.0 | 3.37× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 578,607.2 | 171,633.6 | 3.37× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,800.0 | 533.8 | 3.37× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,993,652.8 | 1,183,589.0 | 3.37× faster |
| eye | 32 × 32 | 1,550.9 | 459.6 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,199.5 | 1,540.5 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,644.5 | 1,079.2 | 3.38× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,503.5 | 1,037.4 | 3.38× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,904.7 | 40,535.3 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,622.9 | 1,072.6 | 3.38× faster |
| Output reuse: add | 8 × 3, float64 | 599.6 | 177.5 | 3.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,306.3 | 2,162.8 | 3.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 626.1 | 185.2 | 3.38× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,956.4 | 2,057.5 | 3.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,016.5 | 1,483.0 | 3.38× faster |
| operator.left shift | 3 elements | 449.6 | 132.8 | 3.38× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 346,665.9 | 102,408.4 | 3.39× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,830.7 | 43,065.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,103.1 | 325.7 | 3.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,027.1 | 1,189.0 | 3.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 346,162.7 | 102,185.1 | 3.39× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 137,416.3 | 40,538.0 | 3.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 446.6 | 131.7 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,048.8 | 1,488.0 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,787.5 | 1,115.8 | 3.39× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,770,504.4 | 1,404,871.6 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,098.2 | 323.4 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,099.8 | 323.7 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,371.0 | 1,286.5 | 3.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 606.0 | 178.3 | 3.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 137,292.3 | 40,370.7 | 3.40× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 347,150.3 | 102,062.7 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,343.9 | 1,570.2 | 3.40× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,897.7 | 42,844.3 | 3.41× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,422.3 | 9,517.8 | 3.41× faster |
| rollaxis | 1 × 3 | 640.2 | 187.9 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,989.3 | 14,673.0 | 3.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,170.7 | 14,725.7 | 3.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,149.7 | 1,511.2 | 3.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 137,328.7 | 40,287.0 | 3.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,318.4 | 386.7 | 3.41× faster |
| integer operator.subtract | 3 elements, int64 | 445.1 | 130.5 | 3.41× faster |
| interp.unordered | 1,024 elements | 61,575.6 | 18,053.2 | 3.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,129.5 | 331.1 | 3.41× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 62,926.8 | 18,446.6 | 3.41× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,778.6 | 521.3 | 3.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 606.9 | 177.9 | 3.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,147.3 | 922.2 | 3.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,231.5 | 1,238.5 | 3.42× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 375,308.6 | 109,844.4 | 3.42× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,524.4 | 445.8 | 3.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,881.3 | 14,584.7 | 3.42× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,823,098.2 | 1,409,777.6 | 3.42× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,277.8 | 108,163.8 | 3.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,424.3 | 14,723.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,259.0 | 1,535.5 | 3.42× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,777.1 | 810.8 | 3.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,091.8 | 1,485.9 | 3.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,288.0 | 1,542.8 | 3.43× faster |
| Output reuse: multiply | 8 × 3, float64 | 609.0 | 177.6 | 3.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,291.5 | 1,543.5 | 3.43× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,584.2 | 9,499.7 | 3.43× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,360.9 | 1,853.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,754.1 | 2,257.8 | 3.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,115.7 | 1,488.9 | 3.44× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,518.5 | 441.9 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,766.2 | 2,258.0 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.3 | 384.1 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,078.7 | 1,184.0 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,412.4 | 2,151.5 | 3.45× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,128.3 | 327.4 | 3.45× faster |
| operator.xor | 3 elements | 448.9 | 130.2 | 3.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,957.3 | 14,489.0 | 3.45× faster |
| integer operator.less equal | 3 elements, int64 | 432.6 | 125.4 | 3.45× faster |
| Contour: multiply row | 32 × 3, float64 | 1,041.0 | 301.6 | 3.45× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,027,479.7 | 876,909.3 | 3.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,193.0 | 14,536.3 | 3.45× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,687.6 | 2,225.8 | 3.45× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,047.5 | 11,296.1 | 3.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.0 | 348.6 | 3.46× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 668.0 | 193.0 | 3.46× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,716,258.6 | 1,362,740.8 | 3.46× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,330,652.6 | 673,248.0 | 3.46× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,303.8 | 2,108.9 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,577.0 | 14,602.7 | 3.46× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,870.9 | 540.1 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,001.7 | 14,424.7 | 3.47× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,104.8 | 1,184.0 | 3.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,528.6 | 2,168.7 | 3.47× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,339,581.8 | 673,844.6 | 3.47× faster |
| in-place subtract | 1,024 elements | 1,198.5 | 345.0 | 3.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,056.0 | 11,242.0 | 3.47× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,539.3 | 16,261.6 | 3.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,739,320.8 | 1,362,914.2 | 3.48× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,431.6 | 699.2 | 3.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,211.7 | 41,929.0 | 3.49× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,394.9 | 2,120.5 | 3.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,747.1 | 500.8 | 3.49× faster |
| Contour: multiply row | 31 × 3, float64 | 1,048.0 | 300.2 | 3.49× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 381,248.2 | 109,193.2 | 3.49× faster |
| integer operator.less | 3 elements, int64 | 432.2 | 123.8 | 3.49× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,419.2 | 692.7 | 3.49× faster |
| integer operator.not equal | 3 elements, int64 | 430.3 | 123.2 | 3.49× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,129.0 | 1,181.8 | 3.49× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,320.7 | 2,094.7 | 3.49× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,962.9 | 11,146.8 | 3.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 147,163.7 | 42,089.0 | 3.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,713.6 | 2,205.0 | 3.50× faster |
| flatnonzero | 3 elements | 958.0 | 273.8 | 3.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,788.6 | 1,653.9 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,373.0 | 25,819.7 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,594.0 | 25,873.7 | 3.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,142.8 | 1,183.2 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,156.5 | 330.2 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.0 | 357.7 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,858.7 | 25,921.3 | 3.51× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,804.0 | 1,085.2 | 3.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 662.4 | 188.9 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,525.4 | 3,570.9 | 3.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,893.9 | 16,219.1 | 3.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,804.3 | 6,214.6 | 3.51× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,059,258.7 | 871,919.3 | 3.51× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,718.4 | 6,188.8 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,727.0 | 25,849.3 | 3.51× faster |
| broadcast arrays | 3 elements | 1,233.1 | 351.1 | 3.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,392.5 | 1,534.9 | 3.51× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,704.3 | 2,192.9 | 3.51× faster |
| in-place bitwise or | 1,024 elements | 1,215.5 | 345.5 | 3.52× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,967.1 | 1,126.6 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,744.1 | 3,618.7 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,536.5 | 3,558.6 | 3.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,234.4 | 350.3 | 3.52× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,801.5 | 794.7 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.0 | 356.5 | 3.53× faster |
| integer operator.greater equal | 3 elements, int64 | 433.5 | 122.9 | 3.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,832.5 | 2,218.0 | 3.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,744.8 | 2,192.4 | 3.53× faster |
| unique: return index | 512 elements | 14,378.4 | 4,069.8 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,544.9 | 3,548.4 | 3.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,124.5 | 1,166.0 | 3.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.6 | 356.9 | 3.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,476.6 | 2,113.0 | 3.54× faster |
| in-place bitwise and | 1,024 elements | 1,196.0 | 338.0 | 3.54× faster |
| diff | 1,024 elements | 2,447.1 | 691.3 | 3.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,964.0 | 3,662.2 | 3.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 362,609.6 | 102,347.5 | 3.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,845.9 | 1,650.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,978.5 | 1,121.5 | 3.55× faster |
| broadcast arrays | 1,024 elements | 1,259.5 | 355.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,691.0 | 1,320.0 | 3.55× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,842.7 | 1,081.2 | 3.55× faster |
| Arguments: interp period | 512 elements | 17,082.7 | 4,805.7 | 3.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,435.4 | 8,836.5 | 3.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,497.5 | 421.0 | 3.56× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,745.9 | 2,457.8 | 3.56× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,127.0 | 11,266.1 | 3.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,655.9 | 2,710.9 | 3.56× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 769.5 | 216.0 | 3.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,784.3 | 6,114.8 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 13,009.3 | 3,649.0 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,581.3 | 1,004.4 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,693.3 | 25,436.0 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,395.0 | 25,342.3 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,431.9 | 1,522.2 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,737.2 | 3,568.7 | 3.57× faster |
| int64 | scalar 1,024 | 294.1 | 82.4 | 3.57× faster |
| integer operator.equal | 3 elements, int64 | 440.0 | 123.2 | 3.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,747.2 | 6,090.2 | 3.57× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,563.9 | 997.9 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,773.8 | 3,575.8 | 3.57× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,866.6 | 522.5 | 3.57× faster |
| in-place bitwise xor | 1,024 elements | 1,202.5 | 336.5 | 3.57× faster |
| logical or | 1,024 elements | 1,650.4 | 461.8 | 3.57× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,368.9 | 942.0 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,739.0 | 3,561.5 | 3.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,169.4 | 326.9 | 3.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,117.0 | 2,269.0 | 3.58× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,112.6 | 10,929.9 | 3.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,747.0 | 1,325.6 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,614.6 | 3,522.0 | 3.58× faster |
| logical and | 1,024 elements | 1,651.7 | 460.9 | 3.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,507.0 | 420.5 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,233.3 | 25,447.0 | 3.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,842.0 | 25,319.3 | 3.59× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 702.4 | 195.7 | 3.59× faster |
| Contour: column slice add | 40 × 2, float64 | 965.8 | 269.0 | 3.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,523.8 | 981.3 | 3.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,172.3 | 326.3 | 3.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,437.9 | 8,747.6 | 3.59× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,698.1 | 750.2 | 3.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,917.9 | 3,591.1 | 3.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 513,019.9 | 142,602.7 | 3.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,927.4 | 8,870.4 | 3.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,750.7 | 764.1 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 767.0 | 213.0 | 3.60× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 797.6 | 221.4 | 3.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,680.1 | 8,794.0 | 3.60× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,745.3 | 8,255.1 | 3.60× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 575,701.6 | 159,737.8 | 3.60× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,726.2 | 756.4 | 3.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,775.3 | 2,434.6 | 3.60× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,694.8 | 747.5 | 3.61× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 297,827.8 | 82,595.2 | 3.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,816.2 | 2,444.9 | 3.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.2 | 325.9 | 3.61× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 711.5 | 197.2 | 3.61× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,859.1 | 792.2 | 3.61× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,873.4 | 796.1 | 3.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,252.6 | 142,749.4 | 3.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,544.2 | 3,475.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,479.8 | 1,517.9 | 3.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,764.0 | 1,318.0 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,395.6 | 8,685.3 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,455.3 | 1,509.0 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,623.7 | 1,831.4 | 3.62× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,825.8 | 1,057.7 | 3.62× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,013.1 | 1,385.5 | 3.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,941.3 | 3,575.2 | 3.62× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,979.1 | 11,044.0 | 3.62× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 778.5 | 215.0 | 3.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,173.3 | 324.0 | 3.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,841.3 | 2,439.1 | 3.62× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,353.9 | 11,131.4 | 3.63× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,466.0 | 955.4 | 3.63× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 517,267.0 | 142,580.4 | 3.63× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,062.7 | 141,938.3 | 3.63× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,354.4 | 648.7 | 3.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 711.6 | 196.0 | 3.63× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,279.9 | 628.0 | 3.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,776.5 | 6,272.0 | 3.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,259.0 | 141,879.5 | 3.63× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,508.3 | 690.2 | 3.63× faster |
| logical xor | 1,024 elements | 1,641.9 | 451.8 | 3.63× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 796.0 | 219.0 | 3.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,826.1 | 6,279.2 | 3.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 518,480.3 | 142,626.3 | 3.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,725.1 | 749.6 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,685.8 | 3,489.0 | 3.64× faster |
| Contour: multiply row | 36 × 2, float64 | 1,066.4 | 293.3 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,159.5 | 1,143.0 | 3.64× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,743.4 | 753.1 | 3.64× faster |
| full | 1,024 elements | 1,059.0 | 290.6 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,684.0 | 3,480.2 | 3.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,539.9 | 8,649.9 | 3.65× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 713.8 | 195.7 | 3.65× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,713.6 | 2,115.1 | 3.65× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,463.6 | 401.2 | 3.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,915.4 | 8,745.4 | 3.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,048.5 | 8,232.4 | 3.65× faster |
| integer operator.greater | 3 elements, int64 | 449.4 | 123.1 | 3.65× faster |
| full like | 1,024 elements | 1,240.0 | 339.5 | 3.65× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,048.7 | 1,381.2 | 3.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 518,278.8 | 141,715.9 | 3.66× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,731.5 | 746.3 | 3.66× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,726.8 | 3,476.1 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,656.0 | 1,817.8 | 3.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.3 | 357.5 | 3.66× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,307.8 | 1,175.9 | 3.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,672.6 | 8,643.4 | 3.66× faster |
| Contour: multiply row | 48 × 2, float64 | 1,102.2 | 300.7 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,884.0 | 1,332.5 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,267.6 | 1,164.3 | 3.67× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 306,108.4 | 83,466.4 | 3.67× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,033.1 | 5,461.6 | 3.67× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,555.1 | 423.8 | 3.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,554.5 | 423.5 | 3.67× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 299,510.4 | 81,592.8 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,288.7 | 351.1 | 3.67× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 301,964.0 | 82,254.4 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 720.9 | 196.3 | 3.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,356.4 | 5,537.0 | 3.68× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,055.0 | 1,373.6 | 3.68× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,817.9 | 19,777.4 | 3.68× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,947.9 | 5,415.0 | 3.68× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,812.0 | 762.8 | 3.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 725.2 | 196.7 | 3.69× faster |
| Output reuse: all | 512 × 3, float64 | 8,521.0 | 2,310.8 | 3.69× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,889.8 | 1,054.9 | 3.69× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,475.0 | 141,349.1 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,080.0 | 292.6 | 3.69× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,324.2 | 10,921.6 | 3.69× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,380.6 | 6,331.4 | 3.69× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,298.7 | 24,437.7 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,807,869.0 | 489,239.4 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 948,379.4 | 256,264.2 | 3.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 73,183.1 | 19,774.8 | 3.70× faster |
| array equal | 3 elements | 1,251.0 | 338.0 | 3.70× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,346.3 | 24,399.7 | 3.70× faster |
| Contour: multiply row | 40 × 2, float64 | 1,087.0 | 293.6 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,811,420.4 | 489,150.4 | 3.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 91,009.7 | 24,562.7 | 3.71× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,501.6 | 53,821.4 | 3.71× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,745.8 | 740.2 | 3.71× faster |
| Contour: multiply row | 47 × 2, float64 | 1,114.4 | 300.4 | 3.71× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,423.4 | 54,025.2 | 3.71× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,744.0 | 739.6 | 3.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,542.3 | 24,386.0 | 3.71× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,753.2 | 741.4 | 3.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,671.0 | 2,334.5 | 3.71× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,420.3 | 920.6 | 3.72× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,871.4 | 5,342.6 | 3.72× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,382.3 | 5,479.9 | 3.72× faster |
| 2D vector cross product | pre-existing rows | 447.0 | 120.2 | 3.72× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,764.5 | 743.1 | 3.72× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,203.6 | 5,431.0 | 3.72× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,960.6 | 5,365.0 | 3.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.8 | 348.0 | 3.73× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,300.3 | 24,184.0 | 3.73× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,415.2 | 646.6 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,510.8 | 3,616.8 | 3.74× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,891.7 | 24,325.3 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,034.7 | 276.5 | 3.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,203.0 | 24,100.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,009.0 | 1,337.0 | 3.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,681.3 | 24,201.7 | 3.75× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,946.4 | 1,053.2 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,696.5 | 986.4 | 3.75× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,760.0 | 736.4 | 3.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,838.3 | 1,557.6 | 3.75× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,798.6 | 1,546.2 | 3.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,088.0 | 5,355.3 | 3.75× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,555.2 | 3,077.1 | 3.76× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 804.0 | 214.0 | 3.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,596.0 | 2,287.0 | 3.76× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,490.7 | 396.4 | 3.76× faster |
| Output reuse: less | 8 × 3, float64 | 611.6 | 162.5 | 3.76× faster |
| Output reuse: left shift | 8 × 3, int64 | 692.3 | 183.9 | 3.76× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,878.5 | 763.6 | 3.77× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 164,375.8 | 43,477.1 | 3.78× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,987.1 | 1,054.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,211.1 | 1,903.0 | 3.79× faster |
| diff | 3 elements | 1,770.9 | 467.3 | 3.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,562.1 | 3,048.3 | 3.79× faster |
| Output reuse: round | 8 × 3, float64 | 967.1 | 254.7 | 3.80× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,068.3 | 2,125.3 | 3.80× faster |
| intp | scalar 1,024 | 314.0 | 82.6 | 3.80× faster |
| int64 | scalar 3 | 307.4 | 80.9 | 3.80× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,378.1 | 887.0 | 3.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 688.1 | 180.6 | 3.81× faster |
| intp | scalar 3 | 309.6 | 81.2 | 3.81× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 561,298.4 | 147,255.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,371.2 | 8,229.5 | 3.81× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,331.8 | 348.9 | 3.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,621.4 | 1,734.2 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,340.5 | 1,136.5 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,024.6 | 268.2 | 3.82× faster |
| distance | 1,024 elements | 2,434.3 | 637.0 | 3.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,505.8 | 917.4 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,524.5 | 921.4 | 3.83× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,075.1 | 2,110.9 | 3.83× faster |
| Arguments: full dtype | 8 × 3, int64 | 929.7 | 242.9 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,267.3 | 1,114.6 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,268.0 | 1,114.6 | 3.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,823.7 | 8,308.5 | 3.83× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,779.9 | 3,597.6 | 3.83× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,906.3 | 11,714.1 | 3.83× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,825.4 | 3,605.2 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,036.6 | 270.1 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,275.5 | 8,147.6 | 3.84× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 94,209.0 | 24,528.9 | 3.84× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,330.3 | 606.4 | 3.84× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 94,244.8 | 24,519.7 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,503.2 | 8,196.1 | 3.84× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,352.7 | 2,953.4 | 3.84× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,527.0 | 7,157.5 | 3.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,182.1 | 8,101.5 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,039.2 | 270.0 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,030.8 | 267.7 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,776.8 | 1,760.0 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,785.4 | 10,068.1 | 3.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,627.9 | 8,203.4 | 3.86× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,654.1 | 70,455.5 | 3.86× faster |
| Output reuse: equal | 8 × 3, float64 | 620.8 | 160.9 | 3.86× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,243.4 | 1,618.4 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,610.0 | 935.7 | 3.86× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,261.5 | 8,102.0 | 3.86× faster |
| Output reuse: greater | 8 × 3, float64 | 620.3 | 160.7 | 3.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 623.4 | 161.5 | 3.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,191.7 | 308.7 | 3.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 687.1 | 177.9 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,034.1 | 267.7 | 3.86× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,677.6 | 70,327.9 | 3.86× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,715.5 | 70,294.1 | 3.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,921.6 | 1,014.4 | 3.87× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,900.2 | 50,904.2 | 3.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,562.8 | 1,953.6 | 3.87× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,744.4 | 70,164.7 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,040.1 | 268.5 | 3.87× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,407.5 | 621.5 | 3.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 620.5 | 160.2 | 3.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,508.4 | 8,132.9 | 3.87× faster |
| argmax | 3 elements | 944.4 | 243.7 | 3.87× faster |
| argmin | 3 elements | 949.9 | 245.1 | 3.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 630.5 | 162.6 | 3.88× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,995.4 | 15,731.0 | 3.88× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,138.9 | 2,356.9 | 3.88× faster |
| repeat | 1,024 elements | 3,010.9 | 776.5 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,063.0 | 274.1 | 3.88× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,989.2 | 1,286.4 | 3.88× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,727.6 | 69,975.4 | 3.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,934.5 | 10,023.4 | 3.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,162.2 | 2,358.3 | 3.89× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,818.7 | 69,936.1 | 3.89× faster |
| ones | 1,024 elements | 1,089.2 | 280.1 | 3.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 461,457.0 | 118,634.1 | 3.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,198.1 | 15,730.2 | 3.89× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,188.5 | 2,360.5 | 3.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,206.6 | 309.7 | 3.90× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,394.0 | 79,866.6 | 3.90× faster |
| mean: empty rows | 10,000 elements | 13,768.7 | 3,530.9 | 3.90× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 186,269.4 | 47,749.3 | 3.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 686.7 | 176.0 | 3.90× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,152.6 | 2,343.4 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,132.3 | 289.8 | 3.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 185,947.4 | 47,563.0 | 3.91× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 461,305.7 | 117,925.5 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,038.1 | 265.3 | 3.91× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 24,015.0 | 6,134.4 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,133.3 | 289.5 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,108.0 | 282.9 | 3.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,062.8 | 526.5 | 3.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 691.7 | 176.4 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,110.9 | 283.3 | 3.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,207.8 | 308.0 | 3.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,434.6 | 875.6 | 3.92× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,612.5 | 410.9 | 3.92× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,401.6 | 356.7 | 3.93× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,003.4 | 1,272.2 | 3.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 469,032.3 | 119,211.1 | 3.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,121.6 | 538.3 | 3.94× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,858.7 | 1,739.2 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,073.5 | 272.0 | 3.95× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,218.9 | 308.7 | 3.95× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,816.7 | 15,901.4 | 3.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,698.5 | 2,960.0 | 3.95× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,026.6 | 259.7 | 3.95× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,840.2 | 970.1 | 3.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,043.1 | 2,028.4 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,201.1 | 1,563.4 | 3.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,041.0 | 2,026.6 | 3.97× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 466,374.2 | 117,524.2 | 3.97× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,293.0 | 1,081.7 | 3.97× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,423.3 | 358.4 | 3.97× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,270.1 | 15,918.1 | 3.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,614.2 | 909.2 | 3.98× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,667.6 | 3,432.9 | 3.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,089.7 | 524.9 | 3.98× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,676.3 | 3,432.7 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 375,514.5 | 94,192.8 | 3.99× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,664.7 | 8,430.6 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,111.6 | 82,135.0 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,246.4 | 82,155.4 | 4.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,501.8 | 876.4 | 4.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,324.8 | 82,153.4 | 4.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,724.3 | 82,215.8 | 4.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,129.5 | 6,527.5 | 4.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,893.8 | 1,970.8 | 4.01× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 604,412.4 | 150,899.0 | 4.01× faster |
| linalg.norm | 1,024 elements | 1,179.6 | 294.1 | 4.01× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,343.2 | 77,387.6 | 4.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,024.5 | 6,489.5 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 878.8 | 218.9 | 4.02× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,269.9 | 2,306.1 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,452.0 | 1,356.0 | 4.02× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 312,014.4 | 77,463.0 | 4.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 601,483.6 | 149,325.8 | 4.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,361.5 | 1,330.5 | 4.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,916.9 | 1,964.5 | 4.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,438.5 | 5,316.0 | 4.03× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,534.1 | 94,341.9 | 4.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,247.7 | 1,548.8 | 4.03× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,129.8 | 279.9 | 4.04× faster |
| Contour: assign row | 40 × 2, float64 | 280.0 | 69.3 | 4.04× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,105.3 | 1,262.8 | 4.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 958.9 | 237.1 | 4.04× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,603.5 | 2,374.1 | 4.05× faster |
| stack | 1,024 elements | 2,565.4 | 634.0 | 4.05× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,645.8 | 76,683.8 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,332.5 | 1,068.0 | 4.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,216.9 | 299.2 | 4.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,387.3 | 832.5 | 4.07× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,513.7 | 863.3 | 4.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,885.0 | 6,352.0 | 4.08× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,970.9 | 1,955.4 | 4.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,547.7 | 7,983.6 | 4.08× faster |
| vecdot | 3 elements | 756.9 | 185.6 | 4.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,577.0 | 7,987.0 | 4.08× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,615.0 | 3,337.8 | 4.08× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,701.7 | 41,331.2 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 883.0 | 216.3 | 4.08× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 460,453.2 | 112,790.7 | 4.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,427.3 | 839.4 | 4.08× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,434.4 | 351.3 | 4.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 461,288.3 | 112,949.0 | 4.08× faster |
| Arguments: ones dtype | 8 × 3, int64 | 897.6 | 219.8 | 4.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,923.9 | 470.9 | 4.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,305.5 | 6,436.5 | 4.09× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,865.0 | 945.4 | 4.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,900,921.4 | 954,032.4 | 4.09× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,662.9 | 5,542.0 | 4.09× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,602.0 | 880.4 | 4.09× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,908.1 | 954.2 | 4.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,446.0 | 840.3 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 550.2 | 134.1 | 4.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,614.6 | 1,366.9 | 4.11× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,999.6 | 1,946.8 | 4.11× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,283.7 | 2,980.3 | 4.12× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,904.1 | 946.7 | 4.12× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,680.5 | 1,861.6 | 4.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,178.0 | 3,434.1 | 4.13× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,939.9 | 7,251.8 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,314.5 | 5,161.5 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,136.7 | 274.7 | 4.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,642.1 | 1,362.8 | 4.14× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,662.0 | 1,367.4 | 4.14× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,665.6 | 1,850.7 | 4.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,241.3 | 299.6 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 922.7 | 222.5 | 4.15× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,941.9 | 1,430.8 | 4.15× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,391.9 | 335.0 | 4.15× faster |
| 2D vector addition | indexed row, tuple as right operand | 906.4 | 218.1 | 4.16× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,442.0 | 347.0 | 4.16× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,172.6 | 5,335.1 | 4.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 905.9 | 217.8 | 4.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,546.2 | 112,662.3 | 4.16× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,301.9 | 3,438.9 | 4.16× faster |
| repeat | 3 elements | 877.6 | 211.0 | 4.16× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,719.8 | 894.2 | 4.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 913.7 | 219.4 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 925.4 | 222.2 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 905.6 | 217.3 | 4.17× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.6 | 323.9 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,083.5 | 1,938.0 | 4.17× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 394,096.1 | 94,453.3 | 4.17× faster |
| identity | 2 × 2 | 1,495.4 | 358.4 | 4.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,996.0 | 112,331.7 | 4.18× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 392,324.3 | 93,952.9 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 920.6 | 220.4 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,673.4 | 878.4 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,290.0 | 1,980.0 | 4.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,672.0 | 1,115.4 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,357.0 | 5,330.5 | 4.19× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,719.3 | 1,839.2 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 918.6 | 218.9 | 4.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 580,910.4 | 138,395.8 | 4.20× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,605.2 | 1,334.6 | 4.20× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,702.9 | 40,155.0 | 4.20× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,670.8 | 1,110.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,360.0 | 1,273.5 | 4.21× faster |
| linspace: dtype=int64 | 512 samples | 7,226.2 | 1,715.9 | 4.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,155.6 | 274.3 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 940.9 | 223.0 | 4.22× faster |
| column stack | 3 elements | 1,579.0 | 374.0 | 4.22× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,217.3 | 525.0 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 933.4 | 221.0 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,167.3 | 276.3 | 4.22× faster |
| array equiv | 3 elements | 1,509.2 | 356.7 | 4.23× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,572.4 | 843.9 | 4.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,049.4 | 2,136.2 | 4.24× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,898,108.2 | 447,164.8 | 4.24× faster |
| 2D vector addition | indexed row, tuple as left operand | 929.4 | 218.8 | 4.25× faster |
| Array method: sum | 3 elements | 563.3 | 132.5 | 4.25× faster |
| isneginf | 1,024 elements | 1,793.1 | 421.7 | 4.25× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,653.8 | 1,800.0 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 944.4 | 222.0 | 4.25× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,030.2 | 1,417.4 | 4.25× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,422.6 | 334.4 | 4.25× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,544.5 | 3,646.9 | 4.26× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,625.0 | 1,786.8 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,209.5 | 1,219.0 | 4.27× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,931.6 | 1,620.2 | 4.28× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,163.6 | 739.5 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,529.0 | 1,759.5 | 4.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,757.1 | 1,110.8 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,236.0 | 1,219.5 | 4.29× faster |
| around | 3 elements | 978.4 | 227.9 | 4.29× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,991.2 | 1,626.9 | 4.30× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,227.6 | 1,448.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,726.0 | 1,098.5 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 953.2 | 221.5 | 4.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,426.5 | 331.5 | 4.30× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,023.5 | 4,418.9 | 4.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,215.3 | 514.5 | 4.31× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,268.7 | 11,204.3 | 4.31× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,922.7 | 1,838.4 | 4.31× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,893.9 | 1,831.2 | 4.31× faster |
| Output reuse: stack | 512 × 3, float64 | 7,011.5 | 1,624.1 | 4.32× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,295.4 | 1,457.8 | 4.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,353.3 | 313.4 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,782.0 | 1,105.5 | 4.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 960.8 | 222.1 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,754.0 | 5,247.5 | 4.34× faster |
| ones like | 1,024 elements | 1,390.6 | 320.6 | 4.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,172.5 | 962.0 | 4.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,275.6 | 524.5 | 4.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,406.9 | 784.4 | 4.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,829.0 | 1,341.0 | 4.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,880.0 | 890.1 | 4.36× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,085.3 | 3,000.9 | 4.36× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,917.7 | 1,812.0 | 4.37× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,135.6 | 717.5 | 4.37× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,173.2 | 497.3 | 4.37× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,109.9 | 2,996.2 | 4.38× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 178,110.4 | 40,663.2 | 4.38× faster |
| Array method: max | 3 elements | 579.4 | 132.1 | 4.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,658.0 | 1,290.0 | 4.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,928.6 | 1,123.6 | 4.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,894.5 | 1,113.8 | 4.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,821.1 | 1,096.7 | 4.40× faster |
| argsort | 3 elements, non-monotonic | 1,179.2 | 268.2 | 4.40× faster |
| identity | 32 × 32 | 2,061.7 | 467.3 | 4.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,987.0 | 1,809.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,377.5 | 1,217.0 | 4.42× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,859.7 | 1,777.6 | 4.42× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,454.3 | 2,812.9 | 4.43× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,977.6 | 1,350.1 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,105.0 | 926.5 | 4.43× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,339.4 | 9,774.9 | 4.43× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,762.6 | 7,610.6 | 4.44× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,909.6 | 1,331.2 | 4.44× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,963.0 | 1,343.3 | 4.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,036.9 | 682.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,060.0 | 2,033.5 | 4.46× faster |
| full like | 3 elements | 890.2 | 199.8 | 4.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,855.0 | 1,762.7 | 4.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,908.4 | 1,325.3 | 4.46× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,924.7 | 1,327.5 | 4.46× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,918.4 | 877.3 | 4.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,634.6 | 1,259.4 | 4.47× faster |
| Array method: min | 3 elements | 586.2 | 131.0 | 4.47× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,619.4 | 1,255.7 | 4.47× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,461.8 | 71,355.0 | 4.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,793.3 | 847.2 | 4.48× faster |
| amax | 1,024 elements | 1,579.3 | 352.6 | 4.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,353.8 | 1,418.2 | 4.48× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,343.0 | 36,217.6 | 4.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,177.5 | 931.5 | 4.48× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,891.4 | 71,130.8 | 4.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,241.0 | 497.7 | 4.50× faster |
| Arguments: index range | 512 × 3, float64 | 29,518.6 | 6,549.4 | 4.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,227.0 | 2,047.0 | 4.51× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,408.7 | 77,485.8 | 4.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,475.5 | 7,196.0 | 4.51× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,507.7 | 77,277.5 | 4.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,286.0 | 947.5 | 4.52× faster |
| moveaxis | 16 × 64 | 2,172.9 | 478.8 | 4.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 725,387.2 | 159,623.2 | 4.54× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,242.3 | 713.1 | 4.55× faster |
| Contour: add row in-place | 31 × 3, float64 | 975.8 | 214.6 | 4.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,954.5 | 1,088.0 | 4.55× faster |
| coplanar: integer points | 10,000 elements | 124,064.9 | 27,236.4 | 4.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,966.4 | 1,087.8 | 4.57× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 25,028.9 | 5,473.4 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,570.6 | 76,652.2 | 4.57× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,148.1 | 1,778.3 | 4.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,458.6 | 76,399.1 | 4.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,502.2 | 2,942.7 | 4.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,857.9 | 1,276.6 | 4.59× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,730.6 | 1,466.7 | 4.59× faster |
| random.randint | 1,024 elements | 11,624.5 | 2,532.1 | 4.59× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,148.5 | 1,338.8 | 4.59× faster |
| Array method: any | 3 elements | 1,085.4 | 235.9 | 4.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,316.8 | 1,154.7 | 4.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,968.6 | 427.4 | 4.61× faster |
| moveaxis | 1 × 3 | 2,162.0 | 469.3 | 4.61× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,706,352.7 | 1,021,490.7 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,894.1 | 845.0 | 4.61× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,033.0 | 1,090.7 | 4.61× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,487,497.6 | 972,414.8 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,536.7 | 765.7 | 4.62× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,881.2 | 407.0 | 4.62× faster |
| take | 3 elements | 926.5 | 200.4 | 4.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,950.8 | 853.8 | 4.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,431.0 | 2,685.0 | 4.63× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,521,369.2 | 976,555.2 | 4.63× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,421.5 | 2,898.8 | 4.63× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,438.0 | 310.0 | 4.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,933.8 | 1,062.8 | 4.64× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,191.7 | 471.7 | 4.65× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,576.7 | 4,210.4 | 4.65× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,831.5 | 393.6 | 4.65× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,908.7 | 410.1 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,933.1 | 1,058.4 | 4.66× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,799,653.8 | 600,485.6 | 4.66× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 212,073.8 | 45,440.4 | 4.67× faster |
| Contour: add row in-place | 32 × 3, float64 | 982.4 | 210.4 | 4.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,086.7 | 1,089.2 | 4.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,099.0 | 1,302.8 | 4.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 914,285.2 | 194,870.4 | 4.69× faster |
| full | 3 elements | 712.2 | 151.8 | 4.69× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,628.0 | 5,884.8 | 4.69× faster |
| amin | 1,024 elements | 1,653.1 | 352.0 | 4.70× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 914,888.0 | 194,738.0 | 4.70× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,198.6 | 467.4 | 4.70× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,798.1 | 4,208.5 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,947.0 | 1,051.5 | 4.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,499.0 | 1,165.0 | 4.72× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,778.4 | 800.0 | 4.72× faster |
| unravel index | 1,024 elements | 15,519.7 | 3,285.6 | 4.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,307.3 | 488.3 | 4.73× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,727.4 | 787.7 | 4.73× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,175.2 | 1,092.4 | 4.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,955.0 | 1,045.8 | 4.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,943.9 | 1,254.4 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,978.0 | 417.3 | 4.74× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,705.6 | 781.2 | 4.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,358.7 | 918.2 | 4.75× faster |
| ptp | 3 elements | 2,123.3 | 446.8 | 4.75× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,558.9 | 6,635.2 | 4.76× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,371.2 | 7,436.4 | 4.76× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,905.3 | 400.4 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,262.7 | 895.2 | 4.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,717,749.8 | 1,200,097.4 | 4.76× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,619.5 | 1,179.1 | 4.77× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,635.5 | 1,182.1 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,282.4 | 478.6 | 4.77× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,905.5 | 1,238.1 | 4.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,945.3 | 1,035.5 | 4.78× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 928,352.4 | 194,285.4 | 4.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,680.5 | 1,187.5 | 4.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,009.7 | 2,927.9 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,556.6 | 742.8 | 4.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,297.5 | 1,106.2 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,001.5 | 835.0 | 4.79× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 295.0 | 4.79× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,433.5 | 299.0 | 4.79× faster |
| Contour: add row in-place | 36 × 2, float64 | 974.1 | 203.2 | 4.79× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,437.9 | 299.6 | 4.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,724,430.6 | 1,185,323.8 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 735.5 | 152.3 | 4.83× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,827.5 | 1,205.9 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 738.0 | 152.6 | 4.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,141.5 | 856.0 | 4.84× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,979.8 | 408.9 | 4.84× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,410.2 | 1,322.7 | 4.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,285.7 | 471.6 | 4.85× faster |
| inner | 3 elements | 771.7 | 159.2 | 4.85× faster |
| in-place floor divide | 3 elements | 921.0 | 190.0 | 4.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 723.5 | 149.2 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 735.4 | 151.5 | 4.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,060.2 | 1,042.5 | 4.85× faster |
| in-place mod | 3 elements | 877.5 | 180.5 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 733.7 | 150.8 | 4.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,386.9 | 1,312.7 | 4.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,693.1 | 2,402.1 | 4.87× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,558.2 | 524.5 | 4.88× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,349.1 | 686.3 | 4.88× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,496,100.0 | 510,626.6 | 4.89× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,873,370.3 | 996,271.3 | 4.89× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,027.2 | 209.7 | 4.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,031.0 | 618.5 | 4.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,095.6 | 1,039.5 | 4.90× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,333.6 | 1,698.7 | 4.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 744.5 | 151.7 | 4.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,457.4 | 704.5 | 4.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,563.2 | 725.7 | 4.91× faster |
| 2D vector addition | existing row, tuple as right operand | 742.5 | 151.2 | 4.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,576.9 | 728.4 | 4.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,736.4 | 2,389.0 | 4.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,937.4 | 2,835.0 | 4.92× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,356.9 | 1,699.2 | 4.92× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 963,270.2 | 195,818.0 | 4.92× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,962.7 | 399.0 | 4.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,806.0 | 2,398.9 | 4.92× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 972,145.0 | 197,514.8 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as right operand | 762.0 | 154.7 | 4.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,548.3 | 1,327.9 | 4.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,784.4 | 2,388.8 | 4.93× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,749.0 | 354.5 | 4.93× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 226,831.8 | 45,953.6 | 4.94× faster |
| 2D vector addition | existing row, tuple as left operand | 752.9 | 152.3 | 4.94× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,571.4 | 8,409.1 | 4.94× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,273.6 | 34,037.4 | 4.94× faster |
| vstack | 3 elements | 1,704.9 | 344.8 | 4.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,121.7 | 1,237.6 | 4.95× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 707,791.4 | 143,086.6 | 4.95× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,119,481.8 | 428,422.8 | 4.95× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,166.0 | 8,715.5 | 4.95× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,491.6 | 8,777.7 | 4.95× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,524.0 | 8,776.3 | 4.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,884.0 | 1,992.2 | 4.96× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,362.7 | 677.2 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 770.8 | 155.2 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 766.0 | 154.2 | 4.97× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,363.2 | 676.6 | 4.97× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,010.1 | 203.2 | 4.97× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,046.5 | 8,650.5 | 4.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,972.2 | 1,199.7 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 770.3 | 154.7 | 4.98× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,051.2 | 210.8 | 4.99× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,457.6 | 492.5 | 4.99× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,958.8 | 1,593.2 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,924.5 | 585.0 | 5.00× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,949.5 | 1,189.5 | 5.00× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,873.4 | 4,369.6 | 5.01× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,306.7 | 12,643.4 | 5.01× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,611.4 | 36,070.7 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,389.0 | 676.5 | 5.01× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,155.6 | 1,627.3 | 5.01× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,951.0 | 4,379.7 | 5.01× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,483.8 | 33,373.3 | 5.02× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,255.6 | 35,911.1 | 5.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,949.7 | 1,383.9 | 5.02× faster |
| Array protocol: repr | 1,024 int64 elements | 32,722.4 | 6,514.0 | 5.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,523.2 | 8,654.7 | 5.03× faster |
| indices | 32 × 32 | 3,364.9 | 668.6 | 5.03× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,230.6 | 6,798.4 | 5.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,921.8 | 381.4 | 5.04× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,003.5 | 794.1 | 5.04× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,026.3 | 38,478.8 | 5.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 787.3 | 156.1 | 5.04× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,994.4 | 2,773.7 | 5.05× faster |
| logical and: int64 / float scalar first | 576 elements | 1,812.4 | 359.2 | 5.05× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,666.8 | 1,122.7 | 5.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,830,071.2 | 560,516.2 | 5.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,177.1 | 1,221.5 | 5.06× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,324,354.8 | 459,423.4 | 5.06× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,669.6 | 1,120.4 | 5.06× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,325,417.8 | 459,373.2 | 5.06× faster |
| 3D vector addition | existing row, tuple as right operand | 779.3 | 153.9 | 5.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 32,917.5 | 6,492.2 | 5.07× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,488.0 | 490.6 | 5.07× faster |
| logical and: int64 / float scalar | 576 elements | 1,823.7 | 358.9 | 5.08× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,038.9 | 38,177.3 | 5.08× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 193,344.1 | 38,022.7 | 5.08× faster |
| unique: return counts | 512 elements | 13,243.0 | 2,603.3 | 5.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 76,889.0 | 15,111.5 | 5.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,816.5 | 749.5 | 5.09× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,355.7 | 2,815.2 | 5.10× faster |
| 3D vector addition | existing row, tuple as left operand | 791.3 | 154.9 | 5.11× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,486.5 | 291.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.6 | 155.3 | 5.11× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,174.5 | 1,598.0 | 5.12× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,478.5 | 289.0 | 5.12× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,507.5 | 490.0 | 5.12× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,171.5 | 424.0 | 5.12× faster |
| meshgrid | two 32-element vectors | 12,187.9 | 2,379.6 | 5.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,527.5 | 3,808.5 | 5.13× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,312.2 | 8,434.0 | 5.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,946.6 | 379.0 | 5.14× faster |
| zeros like: dtype=int | 8 elements | 1,047.1 | 203.6 | 5.14× faster |
| fabs | 1,024 elements | 1,846.0 | 358.9 | 5.14× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,165.2 | 420.4 | 5.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,156.0 | 4,683.0 | 5.16× faster |
| Contour: bound column add | 40 × 2, float64 | 534.6 | 103.6 | 5.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,820.7 | 61,800.6 | 5.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,344.7 | 1,229.3 | 5.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,589.4 | 61,709.0 | 5.16× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,906.4 | 61,565.5 | 5.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,330.2 | 1,224.5 | 5.17× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,221.2 | 71,974.0 | 5.17× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,927.0 | 61,475.2 | 5.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 76,911.9 | 14,871.3 | 5.17× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,586.0 | 1,466.8 | 5.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,650.5 | 4,760.5 | 5.18× faster |
| array | 1,024 elements | 30,732.8 | 5,934.7 | 5.18× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,470.0 | 283.5 | 5.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,336.4 | 1,607.7 | 5.19× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,599.7 | 1,465.0 | 5.19× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,996.9 | 1,154.7 | 5.19× faster |
| zeros like: dtype=bool | 8 elements | 1,037.9 | 199.8 | 5.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,760.5 | 4,571.5 | 5.20× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,696.8 | 1,672.4 | 5.20× faster |
| zeros like: dtype=float | 8 elements | 1,044.1 | 200.6 | 5.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,970.0 | 762.0 | 5.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,251.7 | 431.7 | 5.22× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,642.2 | 71,356.4 | 5.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,285.6 | 628.8 | 5.23× faster |
| hstack | 3 elements | 1,247.9 | 238.7 | 5.23× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,718.2 | 71,172.6 | 5.24× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,506.0 | 478.1 | 5.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,901.9 | 553.4 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,276.3 | 434.0 | 5.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,009.7 | 1,144.8 | 5.25× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,683.1 | 37,461.1 | 5.25× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,411.4 | 1,221.1 | 5.25× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,103.8 | 210.1 | 5.25× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 374,339.6 | 71,255.0 | 5.25× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,755.0 | 8,702.2 | 5.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,269.0 | 4,615.0 | 5.26× faster |
| integer operator.matmul | 3 elements, int64 | 764.7 | 144.9 | 5.28× faster |
| round | 3 elements | 991.8 | 187.7 | 5.28× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,469.2 | 466.9 | 5.29× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,805.4 | 8,660.2 | 5.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,948.9 | 557.5 | 5.29× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,030.2 | 1,892.9 | 5.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,470.5 | 3,859.5 | 5.30× faster |
| Output reuse: radians | 512 × 3, float64 | 2,445.0 | 461.0 | 5.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,702.3 | 509.4 | 5.31× faster |
| isposinf | 1,024 elements | 2,261.5 | 426.3 | 5.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,328.4 | 5,522.5 | 5.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,134.7 | 777.8 | 5.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,695.1 | 506.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 1,117.0 | 209.5 | 5.33× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,402.5 | 5,512.9 | 5.33× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,508.8 | 5,523.9 | 5.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,636.5 | 3,673.5 | 5.35× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,066.7 | 15,687.7 | 5.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,079.3 | 387.8 | 5.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,400.5 | 633.7 | 5.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,428.7 | 452.1 | 5.37× faster |
| logical and: int64 / int scalar | 576 elements | 1,919.1 | 356.5 | 5.38× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,430.3 | 451.1 | 5.39× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,660.3 | 7,542.6 | 5.39× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,668.6 | 7,540.5 | 5.39× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,625.8 | 1,227.9 | 5.40× faster |
| logical and: int64 / int scalar first | 576 elements | 1,907.0 | 353.3 | 5.40× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,104.7 | 574.7 | 5.40× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,679.9 | 1,606.6 | 5.40× faster |
| tile | 1,024 elements | 2,951.4 | 546.2 | 5.40× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,326.1 | 1,170.8 | 5.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,203.0 | 777.0 | 5.41× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 328,256.5 | 60,628.4 | 5.41× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,318.1 | 1,164.3 | 5.43× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,308.0 | 609.1 | 5.43× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 83,994.7 | 15,445.0 | 5.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,343.0 | 3,734.0 | 5.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 84,898.3 | 15,545.0 | 5.46× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,047,697.8 | 923,882.0 | 5.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,114.6 | 5,507.4 | 5.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,162.5 | 394.9 | 5.48× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,860.8 | 1,252.4 | 5.48× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,845.0 | 1,248.6 | 5.48× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,017.9 | 1,097.2 | 5.48× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,550.1 | 4,292.5 | 5.49× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,161.8 | 576.2 | 5.49× faster |
| zeros like: dtype=int | 512 elements | 1,292.9 | 235.6 | 5.49× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,457.3 | 629.8 | 5.49× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,946.1 | 2,904.6 | 5.49× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,471.6 | 631.6 | 5.50× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,662.1 | 60,640.5 | 5.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,069,303.2 | 920,451.6 | 5.51× faster |
| cross | 1,024 × 3 | 23,260.7 | 4,223.1 | 5.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,094.7 | 60,445.6 | 5.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,125.6 | 1,291.9 | 5.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,258.4 | 409.1 | 5.52× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,264.5 | 772.5 | 5.52× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,458.8 | 445.2 | 5.52× faster |
| zeros like: dtype=float | 512 elements | 1,295.5 | 234.5 | 5.52× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,419.9 | 617.9 | 5.53× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,384.3 | 429.6 | 5.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,269.5 | 589.0 | 5.55× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,560.5 | 1,001.5 | 5.55× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,429.3 | 616.1 | 5.57× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,991.6 | 1,076.1 | 5.57× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,516.6 | 631.0 | 5.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,056.4 | 368.7 | 5.58× faster |
| degrees | 1,024 elements | 1,791.4 | 320.8 | 5.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,123.5 | 738.0 | 5.59× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,023.7 | 10,734.7 | 5.59× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 91,175.5 | 16,289.6 | 5.60× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,115.8 | 16,273.7 | 5.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,480.0 | 621.0 | 5.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,910.8 | 2,302.9 | 5.61× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,780.5 | 1,208.0 | 5.61× faster |
| radians | 1,024 elements | 1,801.0 | 320.9 | 5.61× faster |
| rad2deg | 1,024 elements | 1,803.7 | 320.9 | 5.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,866.1 | 509.6 | 5.62× faster |
| in-place right shift | 3 elements | 875.0 | 155.0 | 5.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,552.5 | 2,221.2 | 5.65× faster |
| in-place multiply | 3 elements | 871.5 | 154.0 | 5.66× faster |
| deg2rad | 1,024 elements | 1,807.1 | 319.2 | 5.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,540.9 | 2,215.0 | 5.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,868.1 | 506.4 | 5.66× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,062.1 | 1,070.1 | 5.66× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,649.9 | 994.2 | 5.68× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,644.1 | 1,169.1 | 5.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,261.6 | 2,327.7 | 5.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 88,375.7 | 15,492.0 | 5.70× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,029.8 | 1,054.0 | 5.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,076.0 | 712.5 | 5.72× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 334,261.8 | 58,399.6 | 5.72× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,465.9 | 430.8 | 5.72× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,589.9 | 626.4 | 5.73× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,570.8 | 57,852.4 | 5.73× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 344,723.0 | 60,123.5 | 5.73× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,627.8 | 1,154.2 | 5.74× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,145.5 | 57,659.6 | 5.74× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 333,924.5 | 58,143.0 | 5.74× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,903.0 | 15,795.7 | 5.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,763.5 | 2,215.3 | 5.76× faster |
| in-place true divide | 3 elements | 945.0 | 164.0 | 5.76× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,871.7 | 2,407.3 | 5.76× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,610.2 | 626.0 | 5.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,779.1 | 308.4 | 5.77× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,228.8 | 212.9 | 5.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,879.3 | 1,018.2 | 5.77× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,363.0 | 15,640.0 | 5.78× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,793.7 | 1,002.5 | 5.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,802.0 | 4,462.0 | 5.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,330.7 | 15,609.3 | 5.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,775.1 | 8,254.8 | 5.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,768.2 | 993.1 | 5.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,943.5 | 678.0 | 5.82× faster |
| ones like | 3 elements | 1,040.8 | 178.8 | 5.82× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,338.8 | 229.9 | 5.82× faster |
| in-place bitwise xor | 3 elements | 891.0 | 153.0 | 5.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,125.5 | 708.0 | 5.83× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,165.2 | 8,264.8 | 5.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,744.9 | 984.4 | 5.84× faster |
| in-place bitwise and | 3 elements | 887.5 | 152.0 | 5.84× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,571.3 | 611.4 | 5.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,430.0 | 4,524.0 | 5.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,519.6 | 2,142.2 | 5.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,847.5 | 828.5 | 5.85× faster |
| integer true divide | 3 elements, int64 | 875.8 | 149.6 | 5.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,000.6 | 53,810.8 | 5.85× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,730.6 | 53,903.8 | 5.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,950.0 | 2,210.7 | 5.86× faster |
| clip | 3 elements | 1,895.8 | 323.1 | 5.87× faster |
| integer divide | 3 elements, int64 | 878.7 | 149.6 | 5.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,853.5 | 4,570.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,765.5 | 1,150.5 | 5.88× faster |
| in-place add | 3 elements | 870.5 | 148.0 | 5.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,610.3 | 2,143.0 | 5.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,696.8 | 2,152.7 | 5.90× faster |
| all | 1,024 elements | 2,154.1 | 365.2 | 5.90× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,543.3 | 939.7 | 5.90× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,568.1 | 943.7 | 5.90× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,091.9 | 3,066.1 | 5.90× faster |
| isclose | 1,024 elements | 17,991.1 | 3,046.4 | 5.91× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,316.2 | 222.7 | 5.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,903.0 | 1,167.5 | 5.91× faster |
| Array method: any | 1,024 elements | 1,395.6 | 235.6 | 5.92× faster |
| ones | 3 elements | 776.7 | 130.9 | 5.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,252.5 | 4,420.5 | 5.94× faster |
| Output reuse: stack | 8 × 3, float64 | 2,224.9 | 374.4 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,939.6 | 1,335.2 | 5.95× faster |
| operator.matmul | 3 elements | 773.1 | 130.0 | 5.95× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,459.6 | 52,816.4 | 5.95× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 344,238.6 | 57,770.4 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 344,536.1 | 57,798.0 | 5.96× faster |
| in-place subtract | 3 elements | 859.0 | 144.0 | 5.97× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,353.2 | 52,562.0 | 5.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,789.5 | 4,478.5 | 5.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,842.1 | 307.1 | 6.00× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,624.5 | 937.3 | 6.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,799.0 | 4,123.5 | 6.01× faster |
| expand dims | 1,024 elements | 1,326.4 | 220.5 | 6.02× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,779.0 | 295.5 | 6.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,595.0 | 4,084.5 | 6.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,883.8 | 976.5 | 6.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,008.0 | 4,150.5 | 6.03× faster |
| broadcast shapes | 1,024 elements | 1,264.1 | 209.1 | 6.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,017.0 | 4,134.5 | 6.05× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 669.8 | 110.6 | 6.06× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 348,119.6 | 57,366.3 | 6.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,975.2 | 490.2 | 6.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,531.4 | 416.7 | 6.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,386.0 | 886.0 | 6.08× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,019.2 | 496.0 | 6.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 348,712.7 | 57,155.9 | 6.10× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,800.5 | 4,720.5 | 6.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,240.7 | 14,773.3 | 6.11× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,796.3 | 948.6 | 6.11× faster |
| Output reuse: std | 512 × 3, float64 | 29,844.4 | 4,876.2 | 6.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,114.4 | 1,651.9 | 6.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,891.0 | 14,837.3 | 6.13× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 685.9 | 111.7 | 6.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,582.0 | 14,755.0 | 6.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,747.5 | 447.5 | 6.14× faster |
| Array protocol: contains | 1,024 int64 elements | 1,831.4 | 298.1 | 6.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,948.7 | 479.7 | 6.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,295.7 | 14,687.3 | 6.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,415.7 | 14,691.0 | 6.15× faster |
| Array method: mean | 1,024 elements | 2,351.3 | 380.8 | 6.17× faster |
| in-place bitwise or | 3 elements | 890.0 | 144.0 | 6.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,193.0 | 840.0 | 6.18× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,728.4 | 922.9 | 6.21× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,301.8 | 4,228.9 | 6.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,017.7 | 483.7 | 6.24× faster |
| allclose | 1,024 elements | 19,965.8 | 3,196.7 | 6.25× faster |
| matmul | 3 elements | 801.4 | 128.0 | 6.26× faster |
| broadcast to | 1,024 elements | 2,252.9 | 359.7 | 6.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,421.6 | 1,980.8 | 6.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,792.5 | 764.0 | 6.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 363,981.3 | 57,769.5 | 6.30× faster |
| Output reuse: sum | 512 × 3, float64 | 9,193.1 | 1,458.2 | 6.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,487.5 | 1,979.1 | 6.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,643.0 | 417.5 | 6.33× faster |
| Output reuse: var | 512 × 3, float64 | 28,729.8 | 4,537.9 | 6.33× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,229.2 | 40,795.2 | 6.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,673.2 | 418.2 | 6.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,776.2 | 4,655.1 | 6.40× faster |
| expand dims | 3 elements | 1,274.0 | 198.3 | 6.42× faster |
| integer operator.true divide | 3 elements, int64 | 882.3 | 137.3 | 6.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,777.7 | 1,985.5 | 6.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,672.5 | 415.0 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,300.5 | 2,062.5 | 6.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,683.4 | 415.9 | 6.45× faster |
| broadcast shapes | 3 elements | 1,238.2 | 191.6 | 6.46× faster |
| Arguments: std correction | 512 × 3, float64 | 29,950.7 | 4,605.3 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,803.0 | 430.5 | 6.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,555.6 | 4,683.7 | 6.52× faster |
| outer | 3 elements | 1,890.3 | 289.7 | 6.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,782.7 | 4,864.3 | 6.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,590.0 | 394.9 | 6.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,041.8 | 1,982.7 | 6.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,434.0 | 4,775.4 | 6.58× faster |
| zeros like | 1,024 elements | 1,231.6 | 187.0 | 6.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,312.4 | 4,754.0 | 6.59× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,008.9 | 305.0 | 6.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,485.9 | 4,775.6 | 6.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,687.4 | 4,805.1 | 6.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,496.5 | 378.5 | 6.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,457.0 | 372.0 | 6.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,004.9 | 57,416.7 | 6.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,215.9 | 4,715.2 | 6.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,788.3 | 3,894.0 | 6.62× faster |
| isneginf | 3 elements | 1,226.1 | 184.3 | 6.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,593.0 | 389.5 | 6.66× faster |
| in-place left shift | 3 elements | 959.5 | 144.0 | 6.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,587.0 | 388.0 | 6.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,391.6 | 4,700.5 | 6.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,547.6 | 1,424.5 | 6.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,587.4 | 534.4 | 6.71× faster |
| Arguments: split axis | 512 × 3, float64 | 5,814.2 | 863.7 | 6.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,714.5 | 403.0 | 6.74× faster |
| Arguments: var correction | 512 × 3, float64 | 28,776.0 | 4,263.1 | 6.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,157.6 | 50,404.1 | 6.77× faster |
| Output reuse: mean | 512 × 3, float64 | 11,331.2 | 1,674.1 | 6.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,449.5 | 4,642.4 | 6.77× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 167,804.7 | 24,691.0 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,571.5 | 378.0 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 411.5 | 6.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,207.6 | 50,573.7 | 6.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,281.5 | 1,944.5 | 6.83× faster |
| broadcast to | 3 elements | 2,220.3 | 324.6 | 6.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 341,917.5 | 49,978.6 | 6.84× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,426.0 | 354.5 | 6.84× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 7,961.1 | 1,161.6 | 6.85× faster |
| sum | 1,024 elements | 1,719.3 | 250.8 | 6.86× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,241.9 | 50,168.7 | 6.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,726.1 | 50,087.7 | 6.86× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,879.8 | 1,147.8 | 6.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,582.8 | 4,308.3 | 6.87× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,692.6 | 50,120.9 | 6.88× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,859.2 | 50,281.4 | 6.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,194.3 | 4,239.4 | 6.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,652.5 | 385.0 | 6.89× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,703.9 | 50,146.0 | 6.89× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 395,748.4 | 57,393.5 | 6.90× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,647.0 | 383.6 | 6.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,785.0 | 258.1 | 6.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,514.5 | 1,230.5 | 6.92× faster |
| Arguments: unique options | 512 elements | 30,923.0 | 4,456.0 | 6.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,236.9 | 178.2 | 6.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,695.5 | 1,252.5 | 6.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,926.5 | 421.0 | 6.95× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,464.0 | 354.0 | 6.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,759.5 | 1,255.0 | 6.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,408.5 | 345.0 | 6.98× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,048.5 | 436.5 | 6.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,412.0 | 3,061.5 | 6.99× faster |
| outer | 1,024 elements | 12,176.5 | 1,736.1 | 7.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,853.9 | 406.8 | 7.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,797.0 | 398.5 | 7.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,386.7 | 624.7 | 7.02× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 397,536.9 | 56,445.1 | 7.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,328.5 | 330.5 | 7.05× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 167,551.8 | 23,779.4 | 7.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,697.0 | 381.0 | 7.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,362.0 | 333.5 | 7.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,728.0 | 385.0 | 7.09× faster |
| split | 1,024 elements | 6,338.6 | 893.7 | 7.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,035.6 | 427.7 | 7.10× faster |
| stack | 3 elements | 1,805.8 | 254.4 | 7.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,046.5 | 3,105.0 | 7.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,759.5 | 387.5 | 7.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,598.5 | 364.5 | 7.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,784.0 | 390.0 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,348.0 | 468.5 | 7.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,559.0 | 357.5 | 7.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,825.3 | 9,450.0 | 7.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,229.5 | 310.0 | 7.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,890.5 | 401.5 | 7.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,597.0 | 360.5 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,529.5 | 1,184.0 | 7.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,609.6 | 9,520.4 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,767.5 | 384.0 | 7.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,602.5 | 1,193.0 | 7.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,469.5 | 342.0 | 7.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,360.0 | 1,154.5 | 7.24× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,010.5 | 277.6 | 7.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,911.5 | 402.0 | 7.24× faster |
| cumsum | 3 elements | 1,295.7 | 178.8 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,410.5 | 332.5 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,734.0 | 377.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,331.0 | 320.5 | 7.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,682.5 | 368.5 | 7.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,397.7 | 4,448.1 | 7.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,662.5 | 365.0 | 7.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,776.5 | 380.5 | 7.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,806.2 | 656.9 | 7.32× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,763.7 | 377.2 | 7.33× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,882.8 | 392.6 | 7.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,240.5 | 305.0 | 7.35× faster |
| determinant | 3 × 3 | 2,545.1 | 346.1 | 7.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,706.5 | 368.0 | 7.35× faster |
| array split | 1,024 elements | 5,849.8 | 794.4 | 7.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,762.5 | 375.0 | 7.37× faster |
| meshgrid | two 3-element vectors | 11,053.6 | 1,500.3 | 7.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,592.5 | 351.5 | 7.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,722.0 | 2,945.0 | 7.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,736.0 | 370.5 | 7.38× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,575.0 | 213.1 | 7.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,578.0 | 348.5 | 7.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,293.5 | 310.0 | 7.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,723.5 | 368.0 | 7.40× faster |
| Arguments: split axis | 8 × 3, float64 | 5,667.7 | 765.0 | 7.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,065.0 | 2,970.5 | 7.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,693.0 | 362.5 | 7.43× faster |
| unique: return index | 8 elements | 5,163.0 | 694.2 | 7.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,656.0 | 357.0 | 7.44× faster |
| indices | 2 × 2 | 2,419.3 | 325.2 | 7.44× faster |
| Arguments: interp period | 8 elements | 9,776.1 | 1,313.2 | 7.44× faster |
| linalg.det | 3 × 3 | 2,577.2 | 346.2 | 7.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,069.5 | 680.5 | 7.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,127.3 | 285.3 | 7.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,326.5 | 312.0 | 7.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,545.0 | 341.0 | 7.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,293.2 | 709.1 | 7.46× faster |
| linspace: dtype=bool | 512 samples | 6,500.4 | 869.7 | 7.47× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,765.5 | 370.0 | 7.47× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,699.0 | 361.0 | 7.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,290.5 | 2,579.0 | 7.48× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,428.3 | 23,962.2 | 7.49× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,629.5 | 351.0 | 7.49× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,299.2 | 23,931.3 | 7.49× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,466.4 | 21,113.0 | 7.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,960.5 | 2,918.5 | 7.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,529.0 | 336.0 | 7.53× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,858.9 | 21,097.2 | 7.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,972.5 | 660.0 | 7.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,777.0 | 3,022.5 | 7.54× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,358.3 | 40,764.3 | 7.54× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,129.9 | 40,707.6 | 7.54× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,528.0 | 335.0 | 7.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,217.0 | 2,943.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,503.5 | 331.5 | 7.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,170.0 | 287.3 | 7.55× faster |
| nanmax | 1,024 elements, finite/NaN | 3,056.0 | 403.8 | 7.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,955.0 | 3,033.0 | 7.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,896.0 | 2,628.5 | 7.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,599.5 | 2,985.0 | 7.57× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,678.5 | 40,490.7 | 7.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,310.5 | 2,546.0 | 7.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,588.5 | 2,977.0 | 7.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,682.5 | 353.5 | 7.59× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 5,013.9 | 660.4 | 7.59× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,002.3 | 40,523.2 | 7.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,302.3 | 302.8 | 7.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,549.0 | 335.0 | 7.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,572.0 | 338.0 | 7.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,157.0 | 2,648.5 | 7.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 347.5 | 7.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,615.0 | 342.5 | 7.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,663.5 | 2,965.5 | 7.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,505.0 | 850.0 | 7.65× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,596.5 | 339.0 | 7.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,042.5 | 3,003.5 | 7.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,645.0 | 344.5 | 7.68× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,097.0 | 273.1 | 7.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,108.0 | 404.5 | 7.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,155.9 | 280.0 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,623.5 | 340.5 | 7.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,606.5 | 857.3 | 7.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,657.6 | 863.0 | 7.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,694.0 | 349.0 | 7.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,945.0 | 381.5 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,731.0 | 353.5 | 7.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,859.0 | 370.0 | 7.73× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,737.5 | 40,977.7 | 7.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,611.0 | 337.5 | 7.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,144.0 | 535.5 | 7.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,613.4 | 853.7 | 7.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,835.4 | 40,881.6 | 7.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,857.0 | 40,859.9 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,567.0 | 331.0 | 7.76× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,617.0 | 337.0 | 7.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,174.0 | 279.8 | 7.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,529.5 | 454.0 | 7.77× faster |
| mean: empty rows | 576 elements | 7,005.6 | 900.2 | 7.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,894.6 | 243.4 | 7.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,998.5 | 385.0 | 7.79× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,695.9 | 7,911.4 | 7.80× faster |
| nanmin | 1,024 elements, finite/NaN | 3,153.1 | 404.0 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,548.5 | 326.5 | 7.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,552.0 | 326.5 | 7.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,694.5 | 344.5 | 7.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,168.1 | 277.1 | 7.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,778.5 | 355.0 | 7.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,702.5 | 345.0 | 7.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,789.5 | 866.5 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,813.5 | 359.0 | 7.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,376.0 | 303.0 | 7.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,899.8 | 242.1 | 7.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,495.5 | 317.5 | 7.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,657.0 | 338.0 | 7.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,630.0 | 334.5 | 7.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,746.0 | 349.0 | 7.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,559.5 | 325.0 | 7.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,449.5 | 311.0 | 7.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,999.5 | 380.5 | 7.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,690.0 | 341.0 | 7.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,675.5 | 339.0 | 7.89× faster |
| zeros like | 3 elements | 933.8 | 118.2 | 7.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,650.7 | 7,671.8 | 7.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,704.0 | 342.0 | 7.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,664.5 | 337.0 | 7.91× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 319,842.1 | 40,415.7 | 7.91× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,760.8 | 348.7 | 7.92× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,028.1 | 7,705.7 | 7.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,118.7 | 7,960.6 | 7.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,538.0 | 320.0 | 7.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,826.5 | 356.0 | 7.94× faster |
| Array method: mean | 3 elements | 1,919.0 | 241.6 | 7.94× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,634.0 | 331.5 | 7.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,496.0 | 314.0 | 7.95× faster |
| random.uniform | 3 elements | 1,890.9 | 237.2 | 7.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,499.0 | 313.5 | 7.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,512.5 | 314.5 | 7.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,869.5 | 359.0 | 7.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,530.0 | 316.5 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,668.0 | 333.5 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 324.5 | 8.01× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,276.5 | 284.0 | 8.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,658.0 | 331.5 | 8.02× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,848.0 | 355.0 | 8.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,690.0 | 335.0 | 8.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,610.5 | 325.0 | 8.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,876.5 | 358.0 | 8.03× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,483.5 | 309.0 | 8.04× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,834.5 | 352.5 | 8.04× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,360.1 | 542.1 | 8.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,608.5 | 324.0 | 8.05× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,514.5 | 809.0 | 8.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,110.8 | 7,692.2 | 8.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,048.6 | 7,679.0 | 8.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,724.0 | 337.0 | 8.08× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,576.6 | 689.5 | 8.09× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,276.3 | 281.4 | 8.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,867.5 | 354.0 | 8.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,690.5 | 332.0 | 8.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,589.0 | 319.0 | 8.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,543.5 | 436.0 | 8.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,706.5 | 333.0 | 8.13× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,529.0 | 311.0 | 8.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,895.0 | 356.0 | 8.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,569.0 | 315.5 | 8.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,580.0 | 316.5 | 8.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,337.6 | 286.7 | 8.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,362.5 | 411.1 | 8.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,634.5 | 322.0 | 8.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,635.0 | 322.0 | 8.18× faster |
| split | 3 elements | 5,507.8 | 671.9 | 8.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,653.5 | 323.5 | 8.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,353.0 | 286.7 | 8.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,549.0 | 310.5 | 8.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,570.5 | 313.0 | 8.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,203.7 | 7,684.5 | 8.22× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,528.3 | 7,718.9 | 8.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,998.0 | 485.5 | 8.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,594.0 | 315.0 | 8.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,169.0 | 870.4 | 8.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,740.0 | 332.5 | 8.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,889.0 | 350.5 | 8.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,172.7 | 868.8 | 8.26× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,206.9 | 872.4 | 8.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,606.5 | 315.5 | 8.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,789.0 | 337.5 | 8.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,930.1 | 233.4 | 8.27× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,631.8 | 801.6 | 8.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,620.5 | 800.2 | 8.27× faster |
| Array method: all | 3 elements | 1,100.3 | 133.0 | 8.27× faster |
| linspace: dtype=int64 | 8 samples | 5,923.0 | 715.1 | 8.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,556.0 | 308.0 | 8.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,697.0 | 806.5 | 8.30× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,436.5 | 39,420.0 | 8.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,148.2 | 619.7 | 8.31× faster |
| diagflat | 32 elements | 4,517.5 | 543.8 | 8.31× faster |
| interp.periodic | 3 elements | 9,691.4 | 1,166.3 | 8.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,632.3 | 918.0 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,482.5 | 298.5 | 8.32× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,361.0 | 404.1 | 8.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,164.6 | 7,705.9 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,523.0 | 303.0 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,035.3 | 7,682.8 | 8.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,071.3 | 368.2 | 8.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,601.0 | 311.5 | 8.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,555.5 | 306.0 | 8.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,545.0 | 304.5 | 8.36× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,412.6 | 407.2 | 8.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,935.0 | 350.0 | 8.39× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,360.4 | 281.5 | 8.39× faster |
| dot | 3 elements | 557.1 | 66.4 | 8.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,123.5 | 489.0 | 8.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,709.2 | 913.8 | 8.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 349.0 | 8.45× faster |
| 2D vector dot product | pre-existing rows | 560.0 | 66.2 | 8.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,061.5 | 361.5 | 8.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 334,194.3 | 39,442.1 | 8.47× faster |
| isposinf | 3 elements | 1,583.9 | 186.9 | 8.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 334,354.9 | 39,438.5 | 8.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,592.0 | 187.5 | 8.49× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,548.0 | 652.1 | 8.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,906.2 | 223.9 | 8.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,875.5 | 337.5 | 8.52× faster |
| array split | 3 elements | 4,949.8 | 579.3 | 8.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,661.0 | 311.0 | 8.56× faster |
| Output reuse: prod | 512 × 3, float64 | 8,786.7 | 1,026.4 | 8.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,465.5 | 288.0 | 8.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,153.2 | 2,353.8 | 8.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,497.5 | 408.0 | 8.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,606.0 | 303.0 | 8.60× faster |
| 3D vector dot product | pre-existing rows | 571.3 | 66.4 | 8.61× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,011.4 | 4,637.2 | 8.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 294.5 | 8.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,201.5 | 370.5 | 8.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 336,797.6 | 38,851.7 | 8.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,775.0 | 320.0 | 8.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,906.5 | 334.5 | 8.69× faster |
| diagflat | 3 elements | 3,949.7 | 453.9 | 8.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,776.0 | 318.0 | 8.73× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,334.9 | 1,288.5 | 8.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,851.5 | 324.0 | 8.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,565.5 | 291.5 | 8.80× faster |
| cumprod | 3 elements | 1,266.9 | 143.8 | 8.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,360.5 | 381.5 | 8.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,591.0 | 180.4 | 8.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,662.0 | 754.0 | 8.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,074.0 | 460.5 | 8.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,177.1 | 810.4 | 8.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,321.5 | 486.0 | 8.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,163.0 | 355.0 | 8.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,299.5 | 370.0 | 8.92× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,182.0 | 804.9 | 8.92× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,203.7 | 804.0 | 8.96× faster |
| tile | 3 elements | 2,279.7 | 254.4 | 8.96× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,788.5 | 310.5 | 8.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,817.0 | 313.5 | 8.99× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,596.0 | 177.5 | 8.99× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,511.9 | 4,152.5 | 9.03× faster |
| squared length | 3 elements | 622.2 | 68.5 | 9.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,239.5 | 576.0 | 9.10× faster |
| mean | 1,024 elements | 2,686.3 | 294.3 | 9.13× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,719.4 | 952.8 | 9.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,135.0 | 233.2 | 9.15× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,795.5 | 304.9 | 9.17× faster |
| Output reuse: amin | 8 × 3, float64 | 2,132.9 | 232.3 | 9.18× faster |
| 2D vector squared length | pre-existing rows | 622.1 | 67.7 | 9.19× faster |
| 3D vector squared length | pre-existing rows | 623.2 | 67.8 | 9.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,616.5 | 393.0 | 9.20× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,239.7 | 351.8 | 9.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,979.4 | 865.0 | 9.22× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,824.1 | 305.7 | 9.24× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,032.0 | 868.7 | 9.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,015.7 | 866.2 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,505.5 | 377.5 | 9.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,044.8 | 327.9 | 9.29× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,190.7 | 654.8 | 9.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,109.0 | 539.5 | 9.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,253.0 | 659.8 | 9.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,105.0 | 433.0 | 9.48× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,772.0 | 2,187.2 | 9.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,351.5 | 352.5 | 9.51× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,603.7 | 586.9 | 9.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,665.5 | 486.5 | 9.59× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,309.0 | 8,582.6 | 9.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,586.8 | 165.4 | 9.60× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,586.7 | 269.5 | 9.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,975.7 | 6,434.2 | 9.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,433.5 | 562.5 | 9.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,821.2 | 2,252.7 | 9.69× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,026.1 | 824.7 | 9.73× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,738.5 | 6,336.6 | 9.74× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,035.0 | 6,451.9 | 9.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,007.6 | 818.4 | 9.78× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,174.5 | 2,059.1 | 9.80× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,027.9 | 818.0 | 9.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,642.2 | 879.7 | 9.82× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,451.8 | 16,221.9 | 9.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,289.8 | 435.9 | 9.84× faster |
| linspace: dtype=bool | 8 samples | 5,463.5 | 553.6 | 9.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,848.0 | 491.0 | 9.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,264.3 | 6,489.4 | 9.90× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,011.7 | 203.1 | 9.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,744.4 | 6,332.7 | 9.91× faster |
| prod | 3 elements | 1,457.3 | 146.8 | 9.93× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,077.6 | 309.2 | 9.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,775.0 | 881.6 | 9.95× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,493.4 | 250.4 | 9.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,906.5 | 191.3 | 9.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,132.6 | 6,332.7 | 9.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,910.0 | 191.3 | 9.98× faster |
| nanmax | 3 elements, finite/NaN | 2,666.6 | 265.9 | 10.03× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,289.1 | 3,812.4 | 10.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,802.0 | 378.5 | 10.04× faster |
| linspace: endpoint=False | 512 samples | 4,874.0 | 485.2 | 10.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,109.0 | 408.7 | 10.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,138.5 | 411.5 | 10.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,925.0 | 489.5 | 10.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,054.0 | 302.5 | 10.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,994.5 | 295.5 | 10.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,165.5 | 410.5 | 10.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,871.4 | 1,168.7 | 10.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,158.0 | 310.0 | 10.19× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,378.5 | 5,729.6 | 10.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,853.6 | 1,162.4 | 10.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,844.5 | 376.5 | 10.21× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,700.4 | 264.0 | 10.23× faster |
| nanmin | 3 elements, finite/NaN | 2,710.2 | 264.9 | 10.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,864.8 | 1,159.6 | 10.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,233.3 | 2,062.7 | 10.29× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,998.8 | 5,634.2 | 10.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,567.5 | 443.5 | 10.30× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,113,020.6 | 496,284.4 | 10.30× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,299.5 | 2,060.9 | 10.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,178.0 | 501.0 | 10.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,995.1 | 289.4 | 10.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,269.0 | 1,861.5 | 10.35× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,491.6 | 5,740.5 | 10.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,843.5 | 1,140.0 | 10.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,605.0 | 1,788.0 | 10.41× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,832.8 | 1,130.6 | 10.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,080.0 | 5,637.8 | 10.48× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,839.2 | 1,128.5 | 10.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,235.4 | 8,581.0 | 10.52× faster |
| Output reuse: amax | 512 × 3, float64 | 19,244.6 | 1,820.6 | 10.57× faster |
| argwhere | 3 elements | 1,993.2 | 187.7 | 10.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,561.0 | 1,746.0 | 10.63× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,005.5 | 6,487.7 | 10.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,909.0 | 366.5 | 10.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,176.0 | 390.0 | 10.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,245.5 | 303.0 | 10.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,990.5 | 1,679.0 | 10.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,687.0 | 1,740.0 | 10.74× faster |
| linspace: retstep=True | 512 samples | 5,395.4 | 502.3 | 10.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,389.5 | 1,802.0 | 10.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,792.0 | 445.0 | 10.77× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,965.0 | 460.1 | 10.79× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 175,541.6 | 16,239.4 | 10.81× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,858,357.6 | 1,001,003.8 | 10.85× faster |
| in-place mod | 1,024 elements | 9,092.5 | 833.5 | 10.91× faster |
| 2D vector squared distance | pre-existing rows | 1,076.9 | 98.5 | 10.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,855.5 | 6,391.8 | 10.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,246.0 | 388.5 | 10.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,776.5 | 435.5 | 10.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,652.9 | 1,879.6 | 10.99× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,096.7 | 553.2 | 11.02× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,944.5 | 718.5 | 11.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,547.1 | 1,856.7 | 11.07× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,657.5 | 1,865.3 | 11.07× faster |
| linspace | 1,024 elements | 5,715.4 | 515.2 | 11.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,224.2 | 378.1 | 11.17× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,558,598.2 | 497,432.6 | 11.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,647.8 | 1,041.3 | 11.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,011.6 | 444.4 | 11.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,065.5 | 358.0 | 11.36× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,819.5 | 687.9 | 11.37× faster |
| linspace: endpoint=False | 8 samples | 4,168.9 | 364.2 | 11.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,568,616.6 | 1,003,461.4 | 11.53× faster |
| roll | 1,024 elements | 6,545.7 | 567.3 | 11.54× faster |
| Arguments: size axis | 512 × 3, float64 | 1,826.9 | 158.1 | 11.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,139.0 | 1,557.0 | 11.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 12,055.1 | 1,032.0 | 11.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,777.9 | 408.7 | 11.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,984.0 | 425.5 | 11.71× faster |
| linspace: dtype=float64 | 512 samples | 5,726.5 | 488.6 | 11.72× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,025.1 | 170.9 | 11.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,028.5 | 1,594.5 | 11.93× faster |
| Arguments: size axis | 8 × 3, float64 | 1,786.9 | 149.4 | 11.96× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,983.1 | 165.2 | 12.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,082.0 | 503.5 | 12.08× faster |
| amax | 3 elements | 1,382.6 | 114.5 | 12.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,520.5 | 455.0 | 12.13× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,963.0 | 2,304.7 | 12.13× faster |
| Output reuse: amin | 512 × 3, float64 | 19,295.2 | 1,582.7 | 12.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,786.0 | 391.0 | 12.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,970.5 | 487.0 | 12.26× faster |
| sum | 16,384 values, packed bool | 9,920.0 | 807.0 | 12.29× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,774.4 | 387.1 | 12.33× faster |
| linspace: retstep=True | 8 samples | 4,749.4 | 383.5 | 12.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,119.0 | 332.0 | 12.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,568.7 | 4,236.0 | 12.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,240.0 | 421.0 | 12.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,769.0 | 858.5 | 12.54× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,469.4 | 2,747.0 | 12.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,870.9 | 865.5 | 12.56× faster |
| amin | 3 elements | 1,427.3 | 113.6 | 12.57× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,675.7 | 4,178.3 | 12.61× faster |
| sum | 3 elements | 1,431.7 | 113.5 | 12.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,832.6 | 856.6 | 12.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,925.4 | 29,643.4 | 12.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,454.6 | 194.0 | 12.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,235.1 | 29,620.0 | 12.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,368.5 | 29,625.3 | 12.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 377,825.2 | 29,747.3 | 12.70× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 378,107.1 | 29,759.3 | 12.71× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 378,727.6 | 29,746.3 | 12.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,145.5 | 479.5 | 12.82× faster |
| any | 3 elements | 1,882.4 | 146.0 | 12.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 278,107.2 | 21,352.7 | 13.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,200.0 | 320.2 | 13.11× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,827.0 | 822.6 | 13.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,014.3 | 380.7 | 13.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,922.0 | 449.5 | 13.17× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,854.5 | 821.7 | 13.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,822.5 | 817.7 | 13.23× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,948.1 | 221.9 | 13.29× faster |
| roll | 3 elements | 5,996.6 | 451.0 | 13.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,593.5 | 417.5 | 13.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 155,324.7 | 11,591.3 | 13.40× faster |
| 2D vector distance | pre-existing rows | 1,591.3 | 118.7 | 13.40× faster |
| 3D vector distance | pre-existing rows | 1,607.9 | 119.8 | 13.42× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,205.0 | 908.2 | 13.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,186.5 | 385.0 | 13.47× faster |
| distance | 3 elements | 1,614.9 | 119.8 | 13.48× faster |
| 3D vector squared distance | pre-existing rows | 1,060.9 | 78.5 | 13.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,057.3 | 78.3 | 13.51× faster |
| unique: axis=0, return counts | 512 × 2 | 198,029.3 | 14,642.0 | 13.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,732.0 | 420.5 | 13.63× faster |
| linspace: dtype=float64 | 8 samples | 5,045.6 | 368.5 | 13.69× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 155,281.3 | 11,331.3 | 13.70× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,669.2 | 411.9 | 13.76× faster |
| linalg.norm | 3 elements | 1,070.8 | 77.7 | 13.77× faster |
| 2D vector length (norm) | pre-existing rows | 1,053.5 | 76.4 | 13.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 417,458.5 | 30,137.4 | 13.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 417,122.3 | 30,070.8 | 13.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 418,216.0 | 30,118.1 | 13.89× faster |
| squared distance | 3 elements | 1,088.4 | 78.3 | 13.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 416,663.9 | 29,893.6 | 13.94× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 417,347.9 | 29,906.1 | 13.96× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,735.8 | 910.9 | 13.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 418,223.9 | 29,888.4 | 13.99× faster |
| Arguments: unique equal nan | 8 elements | 8,955.8 | 638.9 | 14.02× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,168.0 | 368.5 | 14.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,545.0 | 395.0 | 14.04× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,729.5 | 905.4 | 14.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,920.0 | 348.5 | 14.12× faster |
| random.randint | 3 elements | 4,098.4 | 290.2 | 14.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,779.5 | 409.0 | 14.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,966.5 | 419.0 | 14.24× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,494.0 | 2,264.3 | 14.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,576.3 | 1,148.8 | 14.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,046.6 | 903.0 | 14.45× faster |
| unique: axis=0, return index | 512 × 2 | 209,225.9 | 14,465.9 | 14.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,559.0 | 384.0 | 14.48× faster |
| mean | 3 elements | 2,289.1 | 157.6 | 14.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,483.0 | 50,621.9 | 14.55× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 736,235.0 | 50,603.2 | 14.55× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 738,317.5 | 50,599.4 | 14.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 738,287.6 | 50,592.4 | 14.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 738,306.7 | 50,580.4 | 14.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 738,629.2 | 50,546.6 | 14.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,586.0 | 382.0 | 14.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,479.5 | 370.5 | 14.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,062.0 | 340.5 | 14.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,589.5 | 375.5 | 14.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,325.0 | 354.5 | 15.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,485.0 | 364.0 | 15.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,185.5 | 344.0 | 15.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,949.0 | 326.0 | 15.18× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 181,925.0 | 11,971.3 | 15.20× faster |
| normalize | 3 elements | 1,819.4 | 119.7 | 15.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,326.5 | 349.0 | 15.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,843.0 | 317.0 | 15.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,922.6 | 320.8 | 15.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,917.5 | 320.5 | 15.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,511.5 | 359.0 | 15.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,429.0 | 353.5 | 15.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,995.0 | 846.0 | 15.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 903,857.2 | 58,723.8 | 15.39× faster |
| Output reuse: mean | 8 × 3, float64 | 3,761.6 | 243.6 | 15.44× faster |
| any | 1,024 elements | 2,240.4 | 145.0 | 15.46× faster |
| 3D vector normalization | pre-existing rows | 1,844.2 | 119.1 | 15.49× faster |
| 2D vector normalization | pre-existing rows | 1,840.6 | 118.1 | 15.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,375.5 | 343.5 | 15.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,431.0 | 347.0 | 15.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,507.5 | 414.8 | 15.69× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,233.5 | 841.0 | 15.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,529.4 | 29,841.9 | 15.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 471,027.8 | 29,860.3 | 15.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 235,689.3 | 14,930.7 | 15.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 471,067.9 | 29,811.6 | 15.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 29,444.6 | 1,862.6 | 15.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,354.0 | 338.0 | 15.84× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,930.8 | 1,317.4 | 15.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 912,639.0 | 57,301.0 | 15.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,563.5 | 348.5 | 15.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,610.6 | 1,853.6 | 15.97× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 484,283.0 | 29,931.6 | 16.18× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 485,233.9 | 29,847.9 | 16.26× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 485,220.0 | 29,838.8 | 16.26× faster |
| linspace | 3 elements | 4,440.3 | 272.8 | 16.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,323.0 | 323.0 | 16.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,289.0 | 320.0 | 16.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,566.5 | 880.0 | 16.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 955,709.8 | 56,928.0 | 16.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,691.0 | 398.5 | 16.79× faster |
| all | 3 elements | 1,818.2 | 108.2 | 16.80× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,928.3 | 289.4 | 17.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,587.0 | 386.0 | 17.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,926.6 | 171.1 | 17.11× faster |
| Output reuse: var | 8 × 3, float64 | 9,859.6 | 570.4 | 17.28× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,217.0 | 861.0 | 17.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 83,807.3 | 4,708.7 | 17.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,738.5 | 659.0 | 17.81× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,837.5 | 1,270.7 | 17.97× faster |
| Output reuse: std | 8 × 3, float64 | 10,435.4 | 579.5 | 18.01× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,631.3 | 1,135.9 | 18.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,602.5 | 692.5 | 18.20× faster |
| var | 1,024 elements | 10,563.2 | 576.1 | 18.34× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,520.6 | 300.2 | 18.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,495.0 | 678.5 | 18.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,282.0 | 395.0 | 18.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 1,027,318.0 | 55,558.8 | 18.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,235.5 | 704.0 | 18.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,554.5 | 614.0 | 18.82× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 88,629.3 | 4,701.3 | 18.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,440.5 | 707.5 | 19.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,214.0 | 377.5 | 19.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,151.5 | 635.5 | 19.12× faster |
| unique: return counts | 8 elements | 9,595.6 | 501.6 | 19.13× faster |
| sum | 128 values, packed bool | 2,196.1 | 113.2 | 19.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,385.0 | 688.0 | 19.45× faster |
| Arguments: var correction | 8 × 3, float64 | 10,050.8 | 516.5 | 19.46× faster |
| random.seed | seed value | 1,497.1 | 76.6 | 19.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,584.0 | 641.0 | 19.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,132.8 | 515.9 | 19.64× faster |
| std | 1,024 elements | 11,316.4 | 575.5 | 19.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,308.0 | 726.5 | 19.69× faster |
| Array protocol: contains | 3 int64 elements | 1,448.9 | 72.5 | 19.98× faster |
| nansum | 1,024 elements, finite/NaN | 7,469.4 | 367.7 | 20.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,114.5 | 643.0 | 20.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,102.4 | 491.5 | 20.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,932.0 | 674.0 | 20.67× faster |
| Arguments: std correction | 8 × 3, float64 | 10,692.5 | 517.2 | 20.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,148.1 | 248.8 | 20.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,477.5 | 548.0 | 20.94× faster |
| Arguments: unique options | 8 elements | 18,689.2 | 889.9 | 21.00× faster |
| coplanar: integer points | 576 elements | 33,933.2 | 1,613.2 | 21.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.5 | 570.0 | 21.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,850.4 | 514.2 | 21.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,841.0 | 560.0 | 21.14× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,416.2 | 256.1 | 21.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,310.0 | 579.0 | 21.26× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,487.5 | 914.3 | 21.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,186.5 | 570.0 | 21.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,587.1 | 493.3 | 21.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,352.5 | 528.0 | 21.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 657,827.4 | 30,096.3 | 21.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,283.0 | 561.5 | 21.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 658,804.0 | 30,026.1 | 21.94× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 660,214.7 | 30,068.8 | 21.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,356.0 | 607.5 | 21.99× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 659,939.7 | 29,897.3 | 22.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 660,411.1 | 29,885.2 | 22.10× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 659,256.9 | 29,789.5 | 22.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,125.0 | 592.5 | 22.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,406.0 | 514.5 | 22.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,422.0 | 514.0 | 22.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,044.0 | 536.5 | 22.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,529.0 | 555.0 | 22.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,343.0 | 591.0 | 22.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,957.5 | 573.0 | 22.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,967.0 | 609.5 | 22.92× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,977.4 | 650.9 | 23.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,324.0 | 579.0 | 23.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,899.5 | 516.5 | 23.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,438.5 | 536.0 | 23.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,215.0 | 525.5 | 23.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.5 | 601.0 | 23.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,943.0 | 510.5 | 23.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,977.5 | 508.0 | 23.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,278.5 | 520.5 | 23.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,854.6 | 1,008.3 | 23.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,129.5 | 552.5 | 23.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,727.5 | 534.0 | 23.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,387.5 | 599.0 | 24.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,162.5 | 541.0 | 24.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,509.0 | 555.0 | 24.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,945.0 | 530.0 | 24.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,134.5 | 531.0 | 24.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,459.5 | 542.5 | 24.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,030.5 | 516.5 | 25.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,050.0 | 556.0 | 25.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,853.0 | 546.5 | 25.35× faster |
| nansum | 3 elements, finite/NaN | 3,934.7 | 155.2 | 25.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,033.0 | 553.0 | 25.38× faster |
| allclose | 3 elements | 15,738.8 | 544.0 | 28.93× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,959.0 | 618.2 | 29.05× faster |
| isclose | 3 elements | 13,720.9 | 421.9 | 32.52× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,105.5 | 494.7 | 32.56× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,223.2 | 488.7 | 33.20× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,305.2 | 489.4 | 33.32× faster |
| unique | 3 elements | 7,384.0 | 217.2 | 33.99× faster |
| var | 3 elements | 8,864.4 | 232.3 | 38.17× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,329.3 | 362.6 | 39.52× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,467.8 | 362.0 | 39.97× faster |
| std | 3 elements | 9,571.6 | 230.3 | 41.57× faster |
| unique: axis=0, return index | 8 × 2 | 33,999.6 | 777.5 | 43.73× faster |
| unique: axis=0, return counts | 8 × 2 | 40,921.8 | 866.3 | 47.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,558.9 | 897.2 | 49.66× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 123,091.0 | 2,406.4 | 51.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,364.0 | 1,032.5 | 52.65× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,494.4 | 248.5 | 126.73× faster |
| 3D vector cross product | pre-existing rows | 14,891.1 | 116.5 | 127.79× faster |
| cross | 3 elements | 14,983.2 | 115.9 | 129.33× faster |
| Array protocol: repr | 3 int64 elements | 21,225.7 | 108.2 | 196.12× faster |
| coplanar | 4 points | 21,018.8 | 100.9 | 208.32× faster |
| coplanar | 1,024 points | 1,220,739.7 | 1,743.8 | 700.06× faster |
| get vector math | Python setting | — | 62.0 | — |
| set vector math | Python setting | — | 51.3 | — |
| vector math | Python setting | — | 1,118.2 | — |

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

# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-30 18:04 MST on **george2**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4364/4936**
Output reuse at or above 2.0× NumPy: **784/1372**
Median nvarray vs NumPy: **2.51× faster** · Average nvarray vs NumPy: **4.09× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,375.7 | 42,717.8 | 4.12× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,427.0 | 33,998.2 | 3.26× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,637.3 | 37,775.7 | 3.25× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,241.0 | 51,470.7 | 2.54× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,271.0 | 13,101.0 | 2.49× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,222.1 | 21,261.9 | 2.31× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 794.0 | 1,790.9 | 2.26× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 781.4 | 1,760.0 | 2.25× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,466.3 | 25,476.7 | 2.22× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,756.6 | 46,782.6 | 2.15× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,652.6 | 46,227.2 | 2.13× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,461.2 | 5,189.9 | 2.11× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,190.5 | 10,923.8 | 2.10× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,205.3 | 42,413.3 | 2.10× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,578.7 | 7,507.5 | 2.10× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,971.4 | 186,044.0 | 2.09× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,434.6 | 48,955.2 | 2.09× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,306.8 | 46,599.2 | 2.09× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,604.2 | 49,211.0 | 2.08× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 32,993.8 | 68,122.6 | 2.06× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,980.0 | 61,771.8 | 2.06× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,303.4 | 43,879.8 | 2.06× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,926.2 | 61,563.4 | 2.06× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,932.4 | 20,255.1 | 2.04× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,707.8 | 44,202.8 | 2.04× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,643.0 | 3,283.0 | 2.00× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 788.5 | 1,562.9 | 1.98× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,204.6 | 43,918.6 | 1.98× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,157.6 | 45,720.8 | 1.97× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,512.4 | 45,806.0 | 1.95× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,624.5 | 80,920.6 | 1.94× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,018.2 | 48,281.4 | 1.93× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,599.5 | 18,324.8 | 1.91× slower |
| ceil **NumPy wins** | 1,024 elements | 630.8 | 1,195.1 | 1.89× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,543.3 | 21,711.3 | 1.88× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 23,356.5 | 43,900.0 | 1.88× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,322.8 | 17,448.2 | 1.87× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,005.0 | 35,422.0 | 1.86× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,653.8 | 53,342.2 | 1.86× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,608.8 | 53,240.0 | 1.86× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 5,023.4 | 9,341.8 | 1.86× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,922.5 | 18,418.5 | 1.86× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,553.8 | 17,681.8 | 1.85× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,073.6 | 18,640.4 | 1.85× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,040.8 | 35,156.4 | 1.85× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,028.0 | 48,052.8 | 1.85× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,125.4 | 46,013.6 | 1.83× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,929.8 | 48,741.8 | 1.81× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,723.7 | 24,817.2 | 1.81× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,677.7 | 24,709.7 | 1.81× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,658.0 | 268,278.3 | 1.80× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,458.3 | 268,828.7 | 1.80× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,685.0 | 46,121.0 | 1.80× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,284.0 | 267,776.3 | 1.79× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 103,490.2 | 185,088.8 | 1.79× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,377.0 | 268,271.7 | 1.78× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,182.9 | 18,120.0 | 1.78× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 385.3 | 685.6 | 1.78× slower |
| floor **NumPy wins** | 1,024 elements | 664.9 | 1,178.9 | 1.77× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,125.4 | 46,307.6 | 1.77× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,047.0 | 45,816.0 | 1.76× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 153,486.3 | 268,041.0 | 1.75× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 153,739.7 | 268,210.3 | 1.74× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,223.4 | 36,773.0 | 1.73× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,789.8 | 51,459.8 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 411.2 | 705.2 | 1.71× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,549.2 | 35,197.0 | 1.71× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,894.2 | 45,978.8 | 1.71× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 330,556.4 | 564,255.7 | 1.71× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,830.5 | 23,585.0 | 1.71× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,600.4 | 36,786.0 | 1.70× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,620.0 | 50,432.4 | 1.70× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,577.6 | 19,694.6 | 1.70× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,067.0 | 32,291.8 | 1.69× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,807.8 | 23,384.5 | 1.69× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,093.8 | 37,399.2 | 1.69× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,952.5 | 3,304.5 | 1.69× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,746.3 | 19,840.7 | 1.69× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,043.3 | 3,438.4 | 1.68× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,118.4 | 35,347.0 | 1.67× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,907.4 | 38,319.2 | 1.67× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,915.6 | 38,313.0 | 1.67× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,999.2 | 38,428.2 | 1.67× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,855.6 | 38,050.4 | 1.66× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,540.8 | 39,022.2 | 1.66× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,668.5 | 6,066.0 | 1.65× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,069.7 | 3,420.6 | 1.65× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,127.8 | 48,109.6 | 1.65× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,524.6 | 32,213.4 | 1.65× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,678.8 | 35,742.4 | 1.65× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,972.2 | 37,730.4 | 1.64× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 662,523.8 | 1,084,426.2 | 1.64× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,354.4 | 3,845.3 | 1.63× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,387.0 | 47,970.4 | 1.63× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,692.2 | 35,298.0 | 1.63× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,774.8 | 41,876.6 | 1.62× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,211.6 | 35,996.2 | 1.62× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 663,190.3 | 1,074,114.3 | 1.62× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,660.8 | 38,277.0 | 1.62× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,791.8 | 41,554.2 | 1.61× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 344,603.3 | 554,713.3 | 1.61× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,849.2 | 47,994.0 | 1.61× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 344,223.6 | 549,895.8 | 1.60× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 38,175.0 | 60,606.6 | 1.59× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,375.8 | 40,271.2 | 1.59× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 30,031.4 | 47,519.2 | 1.58× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,382.4 | 39,996.8 | 1.58× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,002.4 | 34,641.0 | 1.57× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,297.8 | 31,868.2 | 1.57× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,781.7 | 8,944.7 | 1.55× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,420.8 | 2,193.3 | 1.54× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,714.6 | 36,321.0 | 1.53× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,329.4 | 35,671.6 | 1.53× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 360,766.9 | 551,571.1 | 1.53× slower |
| trunc **NumPy wins** | 1,024 elements | 719.9 | 1,091.4 | 1.52× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,182.4 | 32,014.6 | 1.51× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 768.3 | 1,160.9 | 1.51× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,376.2 | 3,586.3 | 1.51× slower |
| interp **NumPy wins** | 1,024 elements | 7,451.5 | 11,154.9 | 1.50× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 832,185.1 | 1,244,976.4 | 1.50× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,096.0 | 34,534.6 | 1.50× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,412.4 | 43,964.2 | 1.49× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,515.4 | 14,216.6 | 1.49× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 844,911.2 | 1,253,007.2 | 1.48× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,190.0 | 34,329.0 | 1.48× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,596.6 | 14,104.3 | 1.47× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,640.8 | 34,735.8 | 1.47× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,982.8 | 38,103.4 | 1.47× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 30,023.0 | 44,019.4 | 1.47× slower |
| right shift **NumPy wins** | 1,024 elements | 791.3 | 1,158.0 | 1.46× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 856,669.1 | 1,248,098.9 | 1.46× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,163.2 | 38,042.6 | 1.45× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 362,120.2 | 519,844.2 | 1.44× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,313.4 | 10,494.9 | 1.44× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 69,650.0 | 99,937.3 | 1.43× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,816.5 | 14,050.4 | 1.43× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 850,474.5 | 1,214,824.1 | 1.43× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 121,341.4 | 173,137.0 | 1.43× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,852.6 | 14,050.6 | 1.43× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,764.6 | 33,645.6 | 1.42× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,050.0 | 42,513.0 | 1.41× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,956.4 | 15,460.8 | 1.41× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 52,723.6 | 74,341.0 | 1.41× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,194.1 | 10,112.1 | 1.41× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,110.4 | 15,610.2 | 1.41× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,566.4 | 7,794.0 | 1.40× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,936.5 | 15,270.7 | 1.40× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,418.3 | 1,980.2 | 1.40× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,838.7 | 9,528.8 | 1.39× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,195.5 | 9,992.7 | 1.39× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,070.2 | 15,357.1 | 1.39× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,828.0 | 49,658.7 | 1.39× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,109.3 | 15,374.2 | 1.38× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,944.9 | 15,143.6 | 1.38× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 69,725.3 | 96,465.3 | 1.38× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,310.0 | 37,782.0 | 1.38× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,139.3 | 15,368.6 | 1.38× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,282.0 | 29,355.4 | 1.38× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,126.6 | 15,346.7 | 1.38× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,147.8 | 15,367.6 | 1.38× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,658.7 | 16,071.0 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,139.2 | 44,275.2 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,632.0 | 40,816.2 | 1.38× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,408.6 | 19,842.5 | 1.38× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,719.6 | 38,172.4 | 1.38× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,593.0 | 40,714.2 | 1.38× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,805.6 | 42,339.4 | 1.37× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,756.6 | 7,900.1 | 1.37× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,753.1 | 7,890.1 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 690.6 | 944.9 | 1.37× slower |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,036.9 | 1,415.2 | 1.36× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,319.6 | 15,438.4 | 1.36× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,517.7 | 18,404.0 | 1.36× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,905.4 | 37,988.4 | 1.36× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,019.8 | 78,963.6 | 1.36× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 43,984.0 | 59,714.8 | 1.36× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,506.7 | 18,327.0 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 694.9 | 940.6 | 1.35× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,970.8 | 25,664.0 | 1.35× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,789.8 | 33,471.2 | 1.35× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,529.3 | 15,564.2 | 1.35× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,270.6 | 43,533.8 | 1.35× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,409.8 | 15,382.8 | 1.35× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,715.0 | 3,655.2 | 1.35× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,276.3 | 15,171.7 | 1.35× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,443.7 | 15,395.9 | 1.35× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,405.8 | 1,888.0 | 1.34× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,309.0 | 15,176.0 | 1.34× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,374.0 | 8,515.3 | 1.34× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,196.3 | 59,026.3 | 1.34× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 8,008.5 | 10,671.9 | 1.33× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,196.3 | 48,197.7 | 1.33× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,681.2 | 18,216.8 | 1.33× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,533.5 | 7,367.8 | 1.33× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,618.9 | 15,440.9 | 1.33× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,625.9 | 30,029.6 | 1.33× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,743.3 | 18,237.8 | 1.33× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,248.8 | 25,517.6 | 1.33× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,474.1 | 8,557.6 | 1.32× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,068.5 | 14,612.2 | 1.32× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,858.3 | 49,915.3 | 1.32× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 724.9 | 955.6 | 1.32× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,493.7 | 8,546.4 | 1.32× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,986.7 | 14,453.8 | 1.32× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,146.0 | 23,872.3 | 1.32× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,666.0 | 15,333.1 | 1.31× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,075.9 | 14,538.7 | 1.31× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,887.6 | 78,531.8 | 1.31× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,157.7 | 48,688.7 | 1.31× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,072.7 | 23,677.3 | 1.31× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,996.2 | 14,386.9 | 1.31× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,587.2 | 59,610.0 | 1.31× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,067.7 | 49,756.3 | 1.31× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,119.0 | 14,528.9 | 1.31× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,280.0 | 29,038.8 | 1.30× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,002.3 | 26,054.3 | 1.30× slower |
| fmin **NumPy wins** | 1,024 elements | 805.4 | 1,049.0 | 1.30× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,012.3 | 14,339.0 | 1.30× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,274.4 | 25,069.2 | 1.30× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,093.7 | 48,172.7 | 1.30× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 753.6 | 978.2 | 1.30× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,497.5 | 8,429.5 | 1.30× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 122,424.5 | 158,551.2 | 1.30× slower |
| fmin.different **NumPy wins** | 1,024 elements | 788.0 | 1,020.5 | 1.30× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,346.2 | 24,991.4 | 1.29× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,195.7 | 26,070.3 | 1.29× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,293.1 | 14,568.8 | 1.29× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,330.4 | 28,779.2 | 1.29× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,144.6 | 11,778.7 | 1.29× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,271.3 | 14,498.6 | 1.29× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 227,161.7 | 291,877.0 | 1.28× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,284.0 | 14,489.9 | 1.28× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 43,891.2 | 56,324.4 | 1.28× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 60,684.4 | 77,826.6 | 1.28× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,183.9 | 7,912.2 | 1.28× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,617.2 | 32,768.4 | 1.28× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,173.4 | 11,731.3 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 771.4 | 986.2 | 1.28× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,626.2 | 32,752.2 | 1.28× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,546.2 | 39,027.2 | 1.28× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,611.8 | 42,909.0 | 1.28× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,224.0 | 7,945.0 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,655.4 | 3,386.8 | 1.28× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,339.2 | 2,983.4 | 1.28× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,517.2 | 32,540.2 | 1.28× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 755.0 | 962.1 | 1.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 55,794.8 | 71,021.8 | 1.27× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,311.0 | 2,936.5 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 774.3 | 983.3 | 1.27× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,673.8 | 3,391.2 | 1.27× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,323.0 | 14,356.3 | 1.27× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,636.5 | 7,144.7 | 1.27× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 6,887.3 | 8,702.3 | 1.26× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,579.4 | 9,560.0 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 751.6 | 946.8 | 1.26× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 52,319.4 | 65,756.2 | 1.26× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,674.8 | 3,361.1 | 1.26× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,342.3 | 14,243.7 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 733.7 | 920.1 | 1.25× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,541.1 | 6,933.0 | 1.25× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,538.0 | 29,443.0 | 1.25× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 225,686.3 | 282,085.3 | 1.25× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 64,324.6 | 80,346.6 | 1.25× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,086.3 | 12,596.7 | 1.25× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,822.2 | 74,689.6 | 1.25× slower |
| rint **NumPy wins** | 1,024 elements | 689.5 | 860.6 | 1.25× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 127,023.4 | 158,333.1 | 1.25× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 71,526.3 | 89,101.0 | 1.25× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 125,661.3 | 156,482.9 | 1.25× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,392.6 | 73,917.6 | 1.24× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,146.4 | 28,777.0 | 1.24× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,067.2 | 56,007.2 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 734.3 | 909.9 | 1.24× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 73,137.3 | 90,584.0 | 1.24× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 126,089.1 | 156,055.4 | 1.24× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,805.0 | 28,199.0 | 1.24× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 779,683.8 | 962,361.9 | 1.23× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 126,023.3 | 155,524.2 | 1.23× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,358.2 | 2,901.1 | 1.23× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 126,359.2 | 155,295.9 | 1.23× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 539,020.6 | 662,086.2 | 1.23× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,536.6 | 1,884.2 | 1.23× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 954.6 | 1,170.2 | 1.23× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 939.8 | 1,151.1 | 1.22× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 543,130.4 | 665,109.3 | 1.22× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 56.4 | 69.1 | 1.22× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.3 | 68.9 | 1.22× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,080.4 | 4,989.4 | 1.22× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,991.3 | 12,184.3 | 1.22× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,652.2 | 12,984.4 | 1.22× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,076.8 | 28,118.0 | 1.22× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 767.9 | 933.8 | 1.22× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 768.0 | 933.8 | 1.22× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 542,192.8 | 658,814.6 | 1.22× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 128,356.3 | 155,784.2 | 1.21× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 794,970.3 | 964,645.4 | 1.21× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,979.3 | 12,096.3 | 1.21× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,342.5 | 2,836.4 | 1.21× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,966.6 | 77,408.6 | 1.21× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,724.4 | 12,973.1 | 1.21× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 779.9 | 943.3 | 1.21× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,925.3 | 11,985.7 | 1.21× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,802.0 | 13,039.3 | 1.21× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,808.4 | 13,044.2 | 1.21× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,831.8 | 27,539.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 749.9 | 904.4 | 1.21× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,858.6 | 11,886.7 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 762.6 | 917.3 | 1.20× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,494.6 | 24,585.6 | 1.20× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 751.3 | 901.0 | 1.20× slower |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,620.5 | 24,710.7 | 1.20× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,858.4 | 11,796.2 | 1.20× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 553,768.9 | 661,665.4 | 1.19× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,599.6 | 10,228.9 | 1.19× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,586.6 | 10,211.9 | 1.19× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,545.7 | 23,213.0 | 1.19× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 62,880.4 | 74,667.8 | 1.19× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,987.4 | 34,418.4 | 1.19× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,278.3 | 6,267.0 | 1.19× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,444.3 | 43,245.7 | 1.19× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,559.3 | 10,154.7 | 1.19× slower |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,720.4 | 24,575.7 | 1.19× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,062.3 | 4,816.5 | 1.19× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 56,335.2 | 66,756.2 | 1.18× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,058.3 | 11,912.4 | 1.18× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,561.8 | 10,132.8 | 1.18× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,569.6 | 10,136.5 | 1.18× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,561.0 | 10,119.5 | 1.18× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,438.3 | 43,025.3 | 1.18× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,604.7 | 10,158.4 | 1.18× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,512.3 | 17,128.8 | 1.18× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,582.9 | 10,129.2 | 1.18× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,583.1 | 10,121.7 | 1.18× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,387.1 | 6,350.1 | 1.18× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,623.9 | 10,154.2 | 1.18× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,587.9 | 10,109.7 | 1.18× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,648.4 | 32,509.2 | 1.18× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,609.4 | 10,115.4 | 1.17× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,051.7 | 51,710.0 | 1.17× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,429.2 | 6,368.3 | 1.17× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,300.7 | 6,217.2 | 1.17× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,481.4 | 9,945.6 | 1.17× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,529.9 | 1,793.2 | 1.17× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,346.2 | 27,336.0 | 1.17× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,155.8 | 34,132.0 | 1.17× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,745.7 | 23,101.7 | 1.17× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,382.0 | 23,839.0 | 1.17× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 30,100.4 | 35,190.4 | 1.17× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,800.9 | 3,266.6 | 1.17× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,007.0 | 24,489.6 | 1.17× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,097.8 | 11,759.2 | 1.16× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 719.0 | 835.5 | 1.16× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,772.1 | 17,122.2 | 1.16× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,762.0 | 17,106.1 | 1.16× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,872.5 | 17,189.2 | 1.16× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,016.8 | 3,481.4 | 1.15× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,655.6 | 27,296.6 | 1.15× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 30,368.8 | 35,001.8 | 1.15× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,816.6 | 57,344.8 | 1.15× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,011.1 | 3,465.7 | 1.15× slower |
| fmax **NumPy wins** | 1,024 elements | 800.5 | 920.8 | 1.15× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 125,755.8 | 144,410.9 | 1.15× slower |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,701.5 | 24,866.5 | 1.15× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,576.2 | 9,823.1 | 1.15× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,159.0 | 36,768.2 | 1.14× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,218.2 | 27,658.2 | 1.14× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,992.4 | 23,850.2 | 1.14× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,024.6 | 49,993.0 | 1.14× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,346.6 | 10,596.8 | 1.13× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,691.7 | 16,638.2 | 1.13× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,743.6 | 16,686.1 | 1.13× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 126,319.5 | 142,751.0 | 1.13× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,896.2 | 16,829.1 | 1.13× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,529.6 | 25,443.6 | 1.13× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 127,540.0 | 144,023.3 | 1.13× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,894.0 | 16,814.9 | 1.13× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,795.1 | 4,283.8 | 1.13× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,672.1 | 13,172.8 | 1.13× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,010.2 | 5,653.8 | 1.13× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 127,610.6 | 143,742.4 | 1.13× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,628.4 | 34,482.2 | 1.13× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,516.8 | 6,207.2 | 1.13× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,621.4 | 16,449.1 | 1.13× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,707.0 | 16,526.6 | 1.12× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 692.6 | 777.4 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 717.8 | 805.6 | 1.12× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,020.8 | 5,635.0 | 1.12× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,827.5 | 16,634.0 | 1.12× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,820.6 | 16,624.4 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 702.0 | 787.1 | 1.12× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,912.9 | 16,720.6 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 699.2 | 783.2 | 1.12× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,792.8 | 6,481.3 | 1.12× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,913.2 | 16,681.0 | 1.12× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,360.1 | 9,348.2 | 1.12× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 741.4 | 829.0 | 1.12× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,692.4 | 34,317.8 | 1.12× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,750.2 | 16,473.4 | 1.12× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 691.0 | 771.7 | 1.12× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,731.0 | 49,924.2 | 1.12× slower |
| count nonzero **NumPy wins** | 16,384 values, packed bool | 1,040.7 | 1,161.3 | 1.12× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, int64 | 2,063.6 | 2,298.2 | 1.11× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 129,825.7 | 144,484.9 | 1.11× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,177.6 | 65,845.4 | 1.11× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 45,033.2 | 50,051.9 | 1.11× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,269.7 | 12,515.3 | 1.11× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,805.5 | 16,440.1 | 1.11× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,521.8 | 50,488.8 | 1.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,206.2 | 26,840.4 | 1.11× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,908.2 | 16,527.1 | 1.11× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,595.4 | 9,515.5 | 1.11× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,174.7 | 12,363.7 | 1.11× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,588.8 | 9,499.5 | 1.11× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 716.9 | 792.9 | 1.11× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,543.2 | 6,127.0 | 1.11× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,153.4 | 65,310.2 | 1.10× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,066.3 | 11,114.0 | 1.10× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,937.4 | 26,409.2 | 1.10× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,477.5 | 10,451.0 | 1.10× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 50,140.0 | 55,273.8 | 1.10× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,978.1 | 16,479.8 | 1.10× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,787.8 | 64,624.4 | 1.10× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,084.3 | 11,069.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 70,387.3 | 77,202.0 | 1.10× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 34,105.4 | 37,375.2 | 1.10× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,153.3 | 3,453.1 | 1.10× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 45,461.4 | 49,766.6 | 1.09× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,189.5 | 3,489.8 | 1.09× slower |
| squared length **NumPy wins** | 16,384 values, stepped bool | 5,841.7 | 6,390.6 | 1.09× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,441.0 | 70,399.0 | 1.09× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,957.4 | 4,323.3 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,628.8 | 3,963.1 | 1.09× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 759.1 | 828.6 | 1.09× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,534.5 | 21,314.3 | 1.09× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,368.4 | 9,128.5 | 1.09× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 52,421.6 | 57,136.2 | 1.09× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,764.0 | 16,075.5 | 1.09× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,987.1 | 4,338.2 | 1.09× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 9,365.5 | 10,177.5 | 1.09× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,785.6 | 16,026.3 | 1.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 61,082.4 | 65,901.2 | 1.08× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 512 × 3 | 1,405.8 | 1,516.5 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,066.6 | 123,959.0 | 1.08× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,618.0 | 21,124.0 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,440.4 | 123,195.8 | 1.08× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 62,533.8 | 67,212.0 | 1.07× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,021.2 | 5,395.1 | 1.07× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 67,035.8 | 72,001.8 | 1.07× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,005.6 | 5,369.5 | 1.07× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 155,938.4 | 167,261.2 | 1.07× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,586.1 | 5,983.3 | 1.07× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,928.0 | 17,037.0 | 1.07× slower |
| in-place power **NumPy wins** | 1,024 elements | 819.0 | 876.0 | 1.07× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,756.0 | 15,752.9 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 4,315.1 | 4,603.4 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 68,074.0 | 72,611.8 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,439.0 | 24,998.5 | 1.07× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 750.5 | 799.9 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 72,452.3 | 77,215.7 | 1.07× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,254.4 | 9,840.4 | 1.06× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,718.9 | 15,613.6 | 1.06× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 769.0 | 815.0 | 1.06× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 748.2 | 792.5 | 1.06× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 75,386.7 | 79,834.3 | 1.06× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 4,343.6 | 4,597.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.3 | 89.1 | 1.06× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,632.4 | 10,166.6 | 1.06× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,777.2 | 15,594.7 | 1.06× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,784.2 | 15,592.5 | 1.05× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 162,104.9 | 170,829.8 | 1.05× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 171,034.2 | 179,966.4 | 1.05× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,628.5 | 2,764.8 | 1.05× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 501.3 | 526.7 | 1.05× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,575.9 | 2,704.6 | 1.05× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 171,551.6 | 180,074.1 | 1.05× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,941.2 | 9,383.8 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 711.8 | 746.7 | 1.05× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,149.0 | 8,545.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.5 | 88.5 | 1.05× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 56,298.0 | 58,960.4 | 1.05× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,803.0 | 15,495.6 | 1.05× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,739.0 | 15,428.6 | 1.05× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,188.9 | 8,571.9 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,524.2 | 119,874.6 | 1.05× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,124.7 | 16,860.2 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 697.6 | 729.1 | 1.05× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 617.6 | 645.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,240.0 | 76,372.7 | 1.04× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,117.9 | 5,336.5 | 1.04× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 127,364.0 | 132,717.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.9 | 87.4 | 1.04× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 165,972.0 | 172,865.8 | 1.04× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,296.2 | 3,432.5 | 1.04× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 168,889.6 | 175,780.1 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,405.0 | 17,071.5 | 1.04× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,207.9 | 8,539.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,122.0 | 77,083.0 | 1.04× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,636.1 | 4,820.2 | 1.04× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 103,655.3 | 107,689.7 | 1.04× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 181,089.5 | 188,052.4 | 1.04× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 163,110.7 | 169,367.3 | 1.04× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 167,429.0 | 173,667.4 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 126,294.6 | 130,975.8 | 1.04× slower |
| left shift **NumPy wins** | 1,024 elements | 767.6 | 795.3 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.9 | 86.9 | 1.04× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 761.9 | 788.7 | 1.04× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 759.6 | 786.4 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 215.1 | 222.6 | 1.03× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,791.6 | 15,296.0 | 1.03× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 179,024.4 | 185,077.4 | 1.03× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 755.0 | 780.2 | 1.03× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,948.4 | 9,244.5 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,463.3 | 75,885.0 | 1.03× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 9,657.4 | 9,968.3 | 1.03× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 243,621.7 | 251,383.3 | 1.03× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 56,860.3 | 58,669.0 | 1.03× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 241,661.0 | 249,328.0 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 36,720.7 | 37,836.3 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 114,430.6 | 117,523.6 | 1.03× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,193.3 | 15,598.8 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 164,169.7 | 168,441.0 | 1.03× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 759,855.0 | 779,264.8 | 1.03× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 1,245.6 | 1,275.3 | 1.02× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 3,758.5 | 3,847.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,697.0 | 75,359.3 | 1.02× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 770.1 | 787.4 | 1.02× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 756,247.6 | 773,189.2 | 1.02× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,181.3 | 5,291.2 | 1.02× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 36,681.3 | 37,442.0 | 1.02× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 243,916.8 | 248,973.6 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,196.7 | 75,713.3 | 1.02× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 102,452.0 | 104,492.3 | 1.02× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,308.4 | 13,571.7 | 1.02× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,313.0 | 13,570.7 | 1.02× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 166,704.8 | 169,755.3 | 1.02× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 503.2 | 512.4 | 1.02× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,318.9 | 13,558.0 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 5,657.3 | 5,757.1 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,330.8 | 13,566.0 | 1.02× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,101.0 | 72,284.6 | 1.02× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 501.8 | 510.1 | 1.02× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,876.6 | 10,036.0 | 1.02× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,112.3 | 40,638.0 | 1.01× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,416.6 | 5,483.0 | 1.01× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,536.5 | 7,627.5 | 1.01× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,168.7 | 83,149.0 | 1.01× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 185,566.5 | 187,757.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 52.0 | 1.01× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,137.7 | 40,523.7 | 1.01× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 163,464.9 | 164,995.8 | 1.01× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,062.7 | 10,150.0 | 1.01× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,797.3 | 40,128.7 | 1.01× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,129.3 | 40,426.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,560.7 | 75,106.3 | 1.01× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,736.7 | 82,323.7 | 1.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 169,679.0 | 170,881.7 | 1.01× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 37,590.3 | 37,768.0 | 1.00× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 114,172.8 | 114,686.0 | 1.00× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 46,445.3 | 46,648.3 | 1.00× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 819.4 | 822.4 | 1.00× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,511.0 | 8,542.2 | 1.00× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,048.0 | 40,162.7 | 1.00× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 167,573.7 | 167,988.0 | 1.00× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,106.3 | 40,203.7 | 1.00× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 46,580.7 | 46,685.0 | 1.00× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,028.0 | 40,104.0 | 1.00× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,941.9 | 9,958.3 | 1.00× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,495.1 | 8,509.0 | 1.00× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 242,895.2 | 243,072.6 | 1.00× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,421.5 | 5,423.8 | 1.00× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,477.9 | 7,479.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 57.4 | 57.4 | 1.00× slower |
| Contour: column slice add | 10,000 × 2, float64 | 3,742.8 | 3,740.1 | 1.00× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 826.1 | 824.8 | 1.00× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,539.3 | 37,460.7 | 1.00× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 90,296.0 | 90,073.7 | 1.00× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 167,979.3 | 167,497.3 | 1.00× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 168,276.2 | 167,707.8 | 1.00× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,668.7 | 2,653.1 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 189,236.1 | 188,031.7 | 1.01× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,718.8 | 2,699.7 | 1.01× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 83,291.0 | 82,689.0 | 1.01× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,078.9 | 10,003.5 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 126,796.4 | 125,737.0 | 1.01× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 73,568.3 | 72,883.0 | 1.01× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 832.8 | 823.1 | 1.01× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 168,513.1 | 166,483.4 | 1.01× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,761.7 | 64,950.3 | 1.01× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,318.8 | 7,225.5 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 24,982.9 | 24,663.6 | 1.01× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,382.8 | 7,287.9 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,858.4 | 24,538.2 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 189,376.5 | 186,831.8 | 1.01× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,440.0 | 3,392.3 | 1.01× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,714.2 | 2,674.3 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,533.0 | 45,840.0 | 1.02× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 83,766.3 | 82,500.3 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,917.4 | 24,540.0 | 1.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 90,806.3 | 89,422.3 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 127,525.4 | 125,546.2 | 1.02× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,430.7 | 64,400.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 23,300.5 | 22,932.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,273.0 | 36,635.5 | 1.02× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 819.2 | 804.6 | 1.02× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,000.7 | 40,262.0 | 1.02× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 17,270.9 | 16,959.8 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 19,268.7 | 18,921.1 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,513.0 | 13,259.0 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,541.5 | 13,273.2 | 1.02× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 103,959.3 | 101,891.0 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 674.7 | 661.1 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,531.6 | 13,250.8 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,561.9 | 13,279.8 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 167,006.4 | 163,454.2 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 103,654.3 | 101,286.7 | 1.02× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,522.0 | 1,486.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 115,894.0 | 113,011.2 | 1.03× faster |
| tan | 1,024 elements | 8,646.3 | 8,428.9 | 1.03× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,450.3 | 64,775.3 | 1.03× faster |
| Contour: read-only buffer | 12 × 2, float64 | 500.8 | 488.1 | 1.03× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 65,443.0 | 63,782.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 37,478.5 | 36,523.0 | 1.03× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 66,285.0 | 64,587.0 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,922.6 | 24,282.9 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 12,047.1 | 11,732.9 | 1.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,187.0 | 47,895.0 | 1.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,355,990.8 | 1,319,887.6 | 1.03× faster |
| Contour: read-only buffer | 36 × 2, float64 | 501.1 | 487.3 | 1.03× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 66,114.7 | 64,284.0 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 290,190.9 | 281,839.9 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,480.0 | 18,917.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 65,599.7 | 63,682.3 | 1.03× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,918.7 | 4,773.2 | 1.03× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,507.0 | 40,263.7 | 1.03× faster |
| arctan2 | 1,024 elements | 16,683.0 | 16,174.5 | 1.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,588.3 | 64,516.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 23,213.6 | 22,486.9 | 1.03× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,948.5 | 4,791.6 | 1.03× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,675.5 | 16,123.3 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 682.4 | 659.6 | 1.03× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,348,388.4 | 1,299,636.0 | 1.04× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,584.3 | 5,382.0 | 1.04× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,157.1 | 3,037.4 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,172.9 | 9,777.8 | 1.04× faster |
| ravel multi index | 3 elements | 1,021.1 | 977.8 | 1.04× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,174.4 | 3,038.3 | 1.04× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,503.2 | 1,438.3 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,360,973.0 | 1,301,392.4 | 1.05× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,237.6 | 22,198.0 | 1.05× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 66,477.0 | 63,480.3 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,412.7 | 47,168.3 | 1.05× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,163.1 | 4,927.5 | 1.05× faster |
| power | 1,024 elements | 16,958.1 | 16,172.4 | 1.05× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,329.3 | 2,218.9 | 1.05× faster |
| pow | 1,024 elements | 16,981.6 | 16,170.4 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 73,114.4 | 69,611.0 | 1.05× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,091.9 | 37,209.8 | 1.05× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,231.1 | 1,171.8 | 1.05× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,389,425.0 | 1,321,902.6 | 1.05× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 32,395.0 | 30,796.3 | 1.05× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 66,796.0 | 63,488.3 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,128.0 | 31,471.7 | 1.05× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 92,747.0 | 88,087.7 | 1.05× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,722.4 | 119,298.0 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,081.2 | 10,508.1 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,744.2 | 119,185.4 | 1.06× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,162.3 | 4,889.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 125,664.8 | 119,003.4 | 1.06× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 32,611.0 | 30,876.3 | 1.06× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,367,886.6 | 1,294,985.0 | 1.06× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,698.8 | 1,605.4 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,713.1 | 24,295.6 | 1.06× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,600.7 | 9,068.3 | 1.06× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 79,362.0 | 74,954.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,066.5 | 18,947.5 | 1.06× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,703.2 | 1,606.5 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 84,808.9 | 79,952.9 | 1.06× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,762.8 | 8,260.0 | 1.06× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,991.7 | 48,058.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,968.0 | 17,864.0 | 1.06× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 126,025.2 | 118,671.2 | 1.06× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,635.4 | 5,305.8 | 1.06× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,604.5 | 22,223.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,148.5 | 17,982.0 | 1.06× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,704.0 | 1,599.8 | 1.07× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,410.0 | 53,883.3 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 29,444.5 | 27,609.5 | 1.07× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 652.2 | 611.6 | 1.07× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,193.3 | 61,126.3 | 1.07× faster |
| sin | 1,024 elements | 6,797.3 | 6,367.7 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,581.3 | 31,448.7 | 1.07× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,168.8 | 2,029.9 | 1.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,370.5 | 21,864.9 | 1.07× faster |
| Arguments: tobytes order | 512 × 3, float64 | 954.4 | 892.0 | 1.07× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 80,302.7 | 75,047.7 | 1.07× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,640.0 | 5,266.9 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,233.0 | 17,950.0 | 1.07× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,466.3 | 48,030.3 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,137.0 | 17,855.0 | 1.07× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,557.5 | 4,250.3 | 1.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,254.0 | 20,751.0 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 845.0 | 787.6 | 1.07× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 92,457.0 | 86,065.0 | 1.07× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 85,029.6 | 79,115.7 | 1.07× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,712.6 | 9,029.9 | 1.08× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,610.6 | 21,949.5 | 1.08× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,166.2 | 2,013.1 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,518.8 | 3,267.8 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 29,902.5 | 27,735.5 | 1.08× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,477.7 | 53,306.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 14,566.7 | 13,498.1 | 1.08× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,320.2 | 2,149.7 | 1.08× faster |
| minimum | 1,024 elements | 721.3 | 668.1 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,523.6 | 3,263.3 | 1.08× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,692.0 | 61,754.7 | 1.08× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,704.8 | 8,984.1 | 1.08× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,389.0 | 3,136.8 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,864.5 | 8,199.6 | 1.08× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,812.0 | 8,148.1 | 1.08× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,903.3 | 52,590.7 | 1.08× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,122,894.6 | 1,036,962.6 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,197.2 | 24,176.6 | 1.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,127,245.6 | 1,040,144.6 | 1.08× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,468.7 | 37,332.3 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,543.0 | 3,266.2 | 1.08× faster |
| cos | 1,024 elements | 6,753.8 | 6,224.5 | 1.09× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 546,974.8 | 504,022.0 | 1.09× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,304.4 | 2,122.9 | 1.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 24,782.3 | 22,820.0 | 1.09× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,321.7 | 15,946.9 | 1.09× faster |
| arcsinh | 1,024 elements | 16,834.7 | 15,494.4 | 1.09× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,130.0 | 61,776.7 | 1.09× faster |
| arcsin | 1,024 elements | 6,444.3 | 5,928.2 | 1.09× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,424,256.0 | 1,309,200.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,513.5 | 17,935.0 | 1.09× faster |
| log1p | 1,024 elements | 7,351.0 | 6,755.8 | 1.09× faster |
| integer less equal | 1,024 elements, int64 | 707.6 | 649.8 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 862.0 | 791.5 | 1.09× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,465.3 | 61,935.7 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,621.5 | 18,011.5 | 1.09× faster |
| sinh | 1,024 elements | 13,476.8 | 12,360.6 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,030.0 | 29,376.3 | 1.09× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,573.7 | 37,188.3 | 1.09× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 737.9 | 676.2 | 1.09× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,349.5 | 2,152.8 | 1.09× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 14,957.9 | 13,698.4 | 1.09× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 546,800.0 | 500,272.4 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,838.3 | 30,037.7 | 1.09× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 738.8 | 675.7 | 1.09× faster |
| operator.left shift | 1,024 elements | 861.9 | 788.3 | 1.09× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,120,298.6 | 1,024,501.6 | 1.09× faster |
| signbit | 1,024 elements | 574.8 | 525.4 | 1.09× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,138,172.0 | 1,039,871.2 | 1.09× faster |
| Array method: tolist | 1,024 elements | 14,295.7 | 13,050.9 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,305.5 | 21,268.4 | 1.10× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 270.9 | 247.1 | 1.10× faster |
| log10 | 1,024 elements | 10,010.1 | 9,129.9 | 1.10× faster |
| integer greater equal | 1,024 elements, int64 | 709.8 | 647.3 | 1.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,104.9 | 2,831.4 | 1.10× faster |
| integer less | 1,024 elements, int64 | 711.9 | 648.7 | 1.10× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,460.0 | 5,882.3 | 1.10× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 22,638.0 | 20,611.7 | 1.10× faster |
| Contour: isfinite all | 10,000 elements | 3,216.9 | 2,928.5 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,229.5 | 15,683.5 | 1.10× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,109.1 | 24,671.1 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 3,995.5 | 3,634.8 | 1.10× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,752.0 | 4,321.1 | 1.10× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 867.6 | 788.4 | 1.10× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 18,593.0 | 16,866.0 | 1.10× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 737.3 | 668.8 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 23,085.6 | 20,938.9 | 1.10× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 736.2 | 667.8 | 1.10× faster |
| maximum | 1,024 elements | 737.6 | 668.9 | 1.10× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,248.0 | 2,038.6 | 1.10× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,011.6 | 1,824.2 | 1.10× faster |
| integer greater | 1,024 elements, int64 | 719.2 | 652.1 | 1.10× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,910.7 | 35,198.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.7 | 127.3 | 1.11× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,832.3 | 52,234.7 | 1.11× faster |
| Array method: transpose | 3 elements | 250.8 | 226.4 | 1.11× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,729.0 | 52,115.0 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 198,969.5 | 179,490.7 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,968.0 | 35,151.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,372.7 | 21,079.2 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,787.8 | 67,442.6 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,499.8 | 15,780.0 | 1.11× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 892.5 | 803.7 | 1.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,838.5 | 45,765.0 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,335.7 | 35,402.0 | 1.11× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 22,506.3 | 20,251.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,794.2 | 67,278.0 | 1.11× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 679.6 | 610.9 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 25,831.2 | 23,217.6 | 1.11× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,912.0 | 16,091.5 | 1.11× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,558.5 | 1,398.7 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,578.7 | 35,498.7 | 1.11× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,838.3 | 50,963.0 | 1.12× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 71,940.2 | 64,499.4 | 1.12× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,598.3 | 39,985.3 | 1.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,435.0 | 15,599.0 | 1.12× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 773.8 | 692.1 | 1.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,481.5 | 1,325.0 | 1.12× faster |
| Array method: tolist | 3 elements | 129.6 | 115.9 | 1.12× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,000.7 | 8,045.3 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.5 | 116.7 | 1.12× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,630.3 | 39,842.7 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,227.0 | 2,880.5 | 1.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,325.0 | 19,026.5 | 1.12× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,590.4 | 2,307.1 | 1.12× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,237.6 | 1,102.2 | 1.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,395.7 | 21,694.3 | 1.12× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 773.8 | 687.3 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,765.1 | 2,455.5 | 1.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,588.0 | 19,165.5 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 9,217.7 | 8,179.8 | 1.13× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,649.9 | 16,549.8 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,266.5 | 2,004.8 | 1.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,825.0 | 22,823.7 | 1.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,889.3 | 22,835.3 | 1.13× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,894.5 | 9,590.9 | 1.14× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,162.8 | 27,426.4 | 1.14× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 761.5 | 670.0 | 1.14× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,073.5 | 1,824.4 | 1.14× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,696.4 | 4,130.2 | 1.14× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,635.0 | 3,195.5 | 1.14× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,183,999.4 | 1,040,314.6 | 1.14× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 925.3 | 812.2 | 1.14× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 755.4 | 663.1 | 1.14× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 754.6 | 662.1 | 1.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,265.5 | 1,109.0 | 1.14× faster |
| isfinite | 3 elements | 384.2 | 336.6 | 1.14× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,215.0 | 64,120.0 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 18,429.5 | 16,137.0 | 1.14× faster |
| arccos | 1,024 elements | 7,299.4 | 6,389.5 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,205.6 | 22,932.8 | 1.14× faster |
| Array method: transpose | 1,024 elements | 242.5 | 212.2 | 1.14× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 757.4 | 661.9 | 1.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 130,167.2 | 113,735.2 | 1.14× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 841.5 | 735.2 | 1.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 733.9 | 641.0 | 1.15× faster |
| bincount | 1,024 elements | 1,391.4 | 1,214.9 | 1.15× faster |
| Arguments: identity dtype | 512 × 512, int64 | 43,730.0 | 38,169.8 | 1.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 735.0 | 641.2 | 1.15× faster |
| divmod | 1,024 elements | 10,311.1 | 8,990.8 | 1.15× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,751.7 | 23,321.9 | 1.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 26,346.3 | 22,940.7 | 1.15× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,504.6 | 2,180.3 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 133.1 | 115.8 | 1.15× faster |
| integer operator.greater | 1,024 elements, int64 | 738.3 | 641.8 | 1.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 24,989.7 | 21,682.3 | 1.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 24,973.3 | 21,668.0 | 1.15× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,629.3 | 49,117.7 | 1.15× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,532.1 | 11,736.8 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 280.1 | 242.8 | 1.15× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,285.9 | 1,981.7 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 144.5 | 125.2 | 1.15× faster |
| take | 1,024 elements | 2,312.4 | 2,002.6 | 1.15× faster |
| integer operator.less | 1,024 elements, int64 | 742.2 | 642.6 | 1.15× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 831.6 | 719.9 | 1.16× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,092.7 | 13,065.7 | 1.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 359.9 | 311.6 | 1.16× faster |
| Array method: reshape | 1,024 elements | 209.0 | 180.9 | 1.16× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,908.5 | 3,382.8 | 1.16× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,632.7 | 39,491.0 | 1.16× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,225,214.0 | 1,060,226.2 | 1.16× faster |
| log | 1,024 elements | 6,390.6 | 5,529.6 | 1.16× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,242.1 | 1,073.7 | 1.16× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,788.7 | 39,556.7 | 1.16× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,578.4 | 14,312.8 | 1.16× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,104.7 | 953.2 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,495.7 | 63,398.3 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,603.0 | 14,319.1 | 1.16× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 860.2 | 741.8 | 1.16× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 603,331.0 | 520,189.0 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,208,055.0 | 1,041,036.4 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 5,649.0 | 4,861.7 | 1.16× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,411.0 | 1,214.0 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,543.4 | 11,640.1 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,529.1 | 11,620.9 | 1.16× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,241.7 | 21,681.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,328.3 | 21,735.3 | 1.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,504.1 | 11,586.1 | 1.17× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 604,571.4 | 517,488.2 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,387.3 | 21,716.7 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.1 | 125.0 | 1.17× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,454.7 | 21,730.7 | 1.17× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 882.9 | 753.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 26,074.7 | 22,254.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 26,036.0 | 22,207.7 | 1.17× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,961.9 | 23,844.7 | 1.17× faster |
| isfinite | 1,024 elements | 653.7 | 557.2 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,443.9 | 4,639.9 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,749.7 | 21,942.7 | 1.17× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,972.0 | 3,383.5 | 1.17× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,408.6 | 1,199.9 | 1.17× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,240.6 | 1,908.5 | 1.17× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,589.6 | 6,461.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 25,526.0 | 21,730.7 | 1.17× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,517.7 | 34,493.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,443.4 | 4,632.3 | 1.18× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,004.6 | 12,756.7 | 1.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,624.0 | 20,916.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 26,271.0 | 22,288.3 | 1.18× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 744.9 | 631.7 | 1.18× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,824.8 | 4,090.0 | 1.18× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 212,288.9 | 179,942.7 | 1.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,048.1 | 12,751.5 | 1.18× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,230,992.0 | 1,043,102.4 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,087.5 | 920.5 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,796.8 | 14,207.0 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,815.6 | 14,221.9 | 1.18× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 728.1 | 615.7 | 1.18× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 728.1 | 615.6 | 1.18× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,268.2 | 1,917.0 | 1.18× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,245.8 | 11,190.9 | 1.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,185.9 | 2,691.7 | 1.18× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 853.8 | 721.2 | 1.18× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,688.6 | 6,486.2 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,605.0 | 3,041.0 | 1.19× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 585,605.6 | 493,903.4 | 1.19× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 735.7 | 620.5 | 1.19× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,701.7 | 34,314.0 | 1.19× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 547.8 | 461.7 | 1.19× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 731.8 | 616.6 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 181.9 | 153.2 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,842.5 | 1,551.5 | 1.19× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,425.5 | 12,984.3 | 1.19× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,713.4 | 6,490.5 | 1.19× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 730.6 | 614.7 | 1.19× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 73,308.4 | 61,677.0 | 1.19× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,956.4 | 8,370.4 | 1.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,788.4 | 2,344.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,463.7 | 21,398.0 | 1.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,919.6 | 8,334.0 | 1.19× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 733.9 | 616.5 | 1.19× faster |
| arctan | 1,024 elements | 7,292.9 | 6,118.5 | 1.19× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,272.8 | 1,905.6 | 1.19× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,166.6 | 8,521.1 | 1.19× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,125.8 | 8,469.5 | 1.20× faster |
| expm1 | 1,024 elements | 6,326.9 | 5,289.6 | 1.20× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,091.6 | 8,437.0 | 1.20× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,069.0 | 892.2 | 1.20× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 551.9 | 460.5 | 1.20× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,015.7 | 16,691.5 | 1.20× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 57,684.8 | 48,044.8 | 1.20× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,037.4 | 11,683.4 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 945.0 | 786.5 | 1.20× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 765.4 | 637.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 26,820.0 | 22,314.3 | 1.20× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,221.6 | 1,847.3 | 1.20× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,087.5 | 11,713.9 | 1.20× faster |
| Array method: tobytes | 3 elements | 109.6 | 91.2 | 1.20× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,614.0 | 1,341.9 | 1.20× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,006.0 | 16,631.8 | 1.20× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,658.8 | 16,342.3 | 1.20× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 737.5 | 612.8 | 1.20× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 743.2 | 617.3 | 1.20× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,852.7 | 10,669.2 | 1.20× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,538.0 | 2,936.9 | 1.20× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 691.2 | 573.4 | 1.21× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,577.0 | 5,454.3 | 1.21× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,136.2 | 8,398.4 | 1.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,000.5 | 11,597.8 | 1.21× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,365.7 | 2,786.2 | 1.21× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 763.9 | 632.2 | 1.21× faster |
| integer multiply | 1,024 elements, int64 | 731.2 | 605.1 | 1.21× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,390.3 | 2,804.0 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 805.2 | 666.0 | 1.21× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 905.8 | 749.1 | 1.21× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 738.8 | 610.9 | 1.21× faster |
| isclose | 128 × 128, strided int64, broadcast column | 73,736.3 | 60,951.0 | 1.21× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,371.7 | 1,133.8 | 1.21× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,418.0 | 2,824.4 | 1.21× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,993.2 | 11,554.5 | 1.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,666.7 | 21,178.7 | 1.21× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,220.5 | 1,832.2 | 1.21× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,154.0 | 8,361.5 | 1.21× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 744.5 | 612.9 | 1.21× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,330.4 | 11,798.4 | 1.21× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,813.0 | 87,826.1 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 963.0 | 791.5 | 1.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,933.3 | 9,800.9 | 1.22× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,860.3 | 8,914.3 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 810.1 | 664.8 | 1.22× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,327.0 | 8,470.0 | 1.22× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,310.9 | 2,715.3 | 1.22× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,852.3 | 87,563.4 | 1.22× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,374.9 | 1,126.7 | 1.22× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 222,762.0 | 182,480.1 | 1.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,934.0 | 7,316.6 | 1.22× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,395.0 | 11,785.6 | 1.22× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,584.4 | 29,103.0 | 1.22× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,259.4 | 11,659.8 | 1.22× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,212.5 | 16,522.2 | 1.22× faster |
| searchsorted | 1,024 elements | 13,669.4 | 11,168.5 | 1.22× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,044.7 | 851.3 | 1.23× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,384.4 | 5,198.8 | 1.23× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 597,869.4 | 486,628.4 | 1.23× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,122.6 | 9,866.9 | 1.23× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,228.0 | 20,530.0 | 1.23× faster |
| integer equal | 1,024 elements, int64 | 620.0 | 504.4 | 1.23× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,513.3 | 11,805.3 | 1.23× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,025.5 | 9,781.3 | 1.23× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,551.5 | 11,832.6 | 1.23× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,119.7 | 9,842.1 | 1.23× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 35,244.9 | 28,614.2 | 1.23× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,687.8 | 3,801.7 | 1.23× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 317,657.3 | 257,603.6 | 1.23× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,381.2 | 1,120.0 | 1.23× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,500.3 | 17,427.4 | 1.23× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 896.6 | 726.3 | 1.23× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,333.9 | 11,608.3 | 1.23× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 913.7 | 738.7 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,760.9 | 3,038.9 | 1.24× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 20,104.6 | 16,201.1 | 1.24× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,593.6 | 11,756.9 | 1.24× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 318,903.5 | 256,701.7 | 1.24× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,090.0 | 2,484.9 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 946.0 | 760.5 | 1.24× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 787.2 | 632.3 | 1.24× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,408.9 | 11,572.9 | 1.25× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,532.7 | 3,639.2 | 1.25× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 48,011.8 | 38,531.1 | 1.25× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,028.8 | 9,649.0 | 1.25× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,637.5 | 3,719.8 | 1.25× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,632.4 | 8,496.4 | 1.25× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,035.0 | 11,199.3 | 1.25× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 706.6 | 563.3 | 1.25× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,595.0 | 8,435.6 | 1.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,251.0 | 4,976.3 | 1.26× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,789.0 | 15,748.8 | 1.26× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,949.2 | 15,872.0 | 1.26× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,820.7 | 11,777.3 | 1.26× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,435.8 | 1,140.8 | 1.26× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,176.1 | 16,027.7 | 1.26× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,634.7 | 3,680.5 | 1.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,574.3 | 6,013.0 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 994.5 | 789.0 | 1.26× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,694.7 | 6,104.1 | 1.26× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,770.0 | 5,369.0 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,467.5 | 8,300.0 | 1.26× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,743.5 | 11,687.7 | 1.26× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,633.1 | 6,048.6 | 1.26× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,609.6 | 70,967.7 | 1.26× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,022.5 | 809.7 | 1.26× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 554.7 | 438.7 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,454.5 | 9,844.8 | 1.27× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,457.0 | 11,417.7 | 1.27× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,361.2 | 1,074.2 | 1.27× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,407.2 | 1,899.5 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,527.4 | 8,306.9 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 908.5 | 716.5 | 1.27× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,959.4 | 9,419.3 | 1.27× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,463.5 | 123,215.0 | 1.27× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,065.8 | 15,772.5 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 3,154.1 | 2,478.7 | 1.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,188.2 | 29,221.2 | 1.27× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,289.4 | 11,225.9 | 1.27× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 318,805.4 | 250,303.5 | 1.27× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 318,252.7 | 249,805.4 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,173.2 | 51,883.9 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,934.0 | 7,000.5 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,694.8 | 6,028.5 | 1.28× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,795.9 | 11,586.3 | 1.28× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,674.4 | 5,223.8 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,179.4 | 2,485.4 | 1.28× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 653.5 | 510.8 | 1.28× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,089.4 | 122,668.9 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,812.4 | 5,319.3 | 1.28× faster |
| squared length | 16,384 values, packed bool | 1,036.7 | 808.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,616.4 | 9,831.2 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,354.4 | 8,063.8 | 1.28× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 567.8 | 441.6 | 1.29× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,833.7 | 32,511.3 | 1.29× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 41,805.7 | 32,479.7 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,366.1 | 8,050.8 | 1.29× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,080.0 | 3,166.8 | 1.29× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 862.3 | 669.2 | 1.29× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,884.7 | 3,012.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,671.4 | 8,263.6 | 1.29× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,832.6 | 5,288.7 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,022.5 | 790.0 | 1.29× faster |
| integer pow | 1,024 elements, int64 | 2,423.3 | 1,870.6 | 1.30× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,728.0 | 10,595.8 | 1.30× faster |
| integer power | 1,024 elements, int64 | 2,422.5 | 1,869.5 | 1.30× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,357.8 | 14,935.2 | 1.30× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,639.4 | 10,516.1 | 1.30× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,329.8 | 11,041.1 | 1.30× faster |
| integer absolute | 1,024 elements, int64 | 631.0 | 486.2 | 1.30× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,631.6 | 9,728.1 | 1.30× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 271.0 | 208.7 | 1.30× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,834.1 | 8,335.1 | 1.30× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,108.8 | 852.4 | 1.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,699.0 | 8,193.9 | 1.31× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,328.9 | 10,970.7 | 1.31× faster |
| Arguments: empty dtype | 8 × 3, int64 | 268.9 | 205.7 | 1.31× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,917.4 | 8,346.6 | 1.31× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 740.4 | 565.7 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,381.2 | 2,582.0 | 1.31× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 861.2 | 657.2 | 1.31× faster |
| Array method: ravel | 1,024 elements | 141.2 | 107.7 | 1.31× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,927.1 | 8,332.5 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,026.8 | 9,166.3 | 1.31× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,281.6 | 2,500.9 | 1.31× faster |
| argmax | 1,024 elements | 1,175.7 | 895.7 | 1.31× faster |
| Array method: ravel | 3 elements | 141.2 | 107.5 | 1.31× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,544.7 | 14,872.3 | 1.31× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,465.1 | 1,875.8 | 1.31× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 681.4 | 518.4 | 1.31× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 477.8 | 363.5 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.2 | 121.9 | 1.31× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,946.4 | 8,320.1 | 1.32× faster |
| Array method: reshape | 3 elements | 211.2 | 160.5 | 1.32× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,580.1 | 15,637.8 | 1.32× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,381.3 | 15,484.9 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,050.3 | 9,151.3 | 1.32× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 859.5 | 652.5 | 1.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 555,211.0 | 421,481.2 | 1.32× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 552,672.6 | 418,610.2 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,140.5 | 6,164.1 | 1.32× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,694.1 | 4,311.1 | 1.32× faster |
| Arguments: bincount minlength | 512 elements | 931.5 | 705.3 | 1.32× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 890.0 | 673.6 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 643.0 | 486.6 | 1.32× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 554,498.2 | 419,369.2 | 1.32× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,052.9 | 17,426.4 | 1.32× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,104.5 | 834.0 | 1.32× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 747.7 | 564.6 | 1.32× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 767.4 | 579.3 | 1.32× faster |
| integer not equal | 1,024 elements, int64 | 674.1 | 508.8 | 1.32× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 748.2 | 564.2 | 1.33× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 582.0 | 438.8 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,987.4 | 6,021.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,333.0 | 2,508.2 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 19,445.5 | 14,632.5 | 1.33× faster |
| Arguments: ravel multi index modes | 8 elements | 970.1 | 729.9 | 1.33× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,649.0 | 8,761.6 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 751.2 | 564.8 | 1.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,565.0 | 56,742.7 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,120.0 | 1,591.0 | 1.33× faster |
| sqrt | 1,024 elements | 1,199.5 | 899.2 | 1.33× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 753.9 | 564.9 | 1.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,464.2 | 7,833.3 | 1.34× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,440.3 | 57,192.0 | 1.34× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 615.8 | 460.1 | 1.34× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,323.3 | 56,941.0 | 1.34× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 753.5 | 561.9 | 1.34× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 782.0 | 582.8 | 1.34× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 545,191.4 | 406,274.6 | 1.34× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 56,459.4 | 42,057.6 | 1.34× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 576.7 | 429.4 | 1.34× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,785.3 | 56,391.3 | 1.34× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,068.2 | 794.5 | 1.34× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,818.6 | 8,788.1 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,854.3 | 51,923.3 | 1.35× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,738.5 | 4,264.3 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,194.6 | 6,827.4 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,196.7 | 6,819.8 | 1.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,486.5 | 7,775.7 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 149.5 | 110.8 | 1.35× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 9,984.6 | 7,395.3 | 1.35× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 490.1 | 362.9 | 1.35× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,001.9 | 2,958.3 | 1.35× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 70,064.7 | 51,732.7 | 1.35× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,084.0 | 800.1 | 1.35× faster |
| integer operator.power | 1,024 elements, int64 | 2,675.0 | 1,973.8 | 1.36× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 239,893.0 | 176,984.6 | 1.36× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,069.9 | 789.1 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,874.0 | 3,594.8 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,876.5 | 3,596.2 | 1.36× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,705.0 | 52,131.3 | 1.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 19,954.0 | 14,704.0 | 1.36× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 682.4 | 502.5 | 1.36× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,732.7 | 7,897.0 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,579.8 | 7,782.1 | 1.36× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 593.4 | 436.2 | 1.36× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,054.5 | 775.0 | 1.36× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 593.8 | 436.2 | 1.36× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 70,804.3 | 51,982.7 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,150.9 | 6,716.8 | 1.36× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 705.4 | 517.4 | 1.36× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 101,440.0 | 74,384.7 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,570.0 | 7,745.0 | 1.36× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 341.3 | 250.0 | 1.37× faster |
| Array method: totuples | 1,024 × 3 float64 | 75,148.6 | 55,022.7 | 1.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,856.5 | 1,358.0 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,054.3 | 770.9 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,813.5 | 7,904.7 | 1.37× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,862.7 | 5,016.3 | 1.37× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,853.8 | 9,394.9 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,760.6 | 2,017.2 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,197.6 | 6,713.8 | 1.37× faster |
| isclose | 128 × 128, strided float64, broadcast column | 68,545.8 | 50,015.3 | 1.37× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 948.4 | 691.8 | 1.37× faster |
| Contour: isfinite all | 4,096 elements | 1,955.1 | 1,426.0 | 1.37× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,479.5 | 4,721.5 | 1.37× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,876.6 | 1,366.7 | 1.37× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,292.4 | 8,952.5 | 1.37× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 783.4 | 570.0 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,709.0 | 7,784.2 | 1.38× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,665.3 | 3,390.4 | 1.38× faster |
| zeros | 1,024 elements | 273.7 | 198.9 | 1.38× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,707.9 | 7,772.8 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 952.0 | 691.0 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,893.4 | 9,356.9 | 1.38× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,417.2 | 1,752.6 | 1.38× faster |
| log2 | 1,024 elements | 6,924.2 | 5,017.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 103,651.3 | 75,090.7 | 1.38× faster |
| integer operator.equal | 1,024 elements, int64 | 685.8 | 496.7 | 1.38× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 694.3 | 502.8 | 1.38× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 26,026.0 | 18,845.9 | 1.38× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,425.9 | 51,567.9 | 1.39× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,706.7 | 3,392.5 | 1.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 698.1 | 502.9 | 1.39× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,900.3 | 5,690.1 | 1.39× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,505.7 | 4,681.9 | 1.39× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,029.8 | 9,373.4 | 1.39× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,133.2 | 9,447.2 | 1.39× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 102,247.7 | 73,509.3 | 1.39× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,805.3 | 9,924.1 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 152,834.3 | 109,857.7 | 1.39× faster |
| Array method: prod | 1,024 elements | 1,722.8 | 1,237.2 | 1.39× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,825.0 | 1,310.5 | 1.39× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,794.5 | 3,439.5 | 1.39× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 333,598.0 | 239,035.6 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 151,694.0 | 108,680.0 | 1.40× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 103,683.0 | 74,229.7 | 1.40× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 659.1 | 471.6 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,441.1 | 1,030.8 | 1.40× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 681.9 | 487.5 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,734.4 | 1,954.2 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 656.3 | 468.4 | 1.40× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,067.3 | 761.6 | 1.40× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,322.7 | 2,369.7 | 1.40× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,159.2 | 2,964.5 | 1.40× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,856.6 | 4,883.2 | 1.40× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 372,524.4 | 265,292.3 | 1.40× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,530.6 | 2,513.5 | 1.40× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,070.4 | 761.8 | 1.41× faster |
| hypot | 1,024 elements | 9,666.6 | 6,873.9 | 1.41× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 687.6 | 488.3 | 1.41× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,179.0 | 2,963.1 | 1.41× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,084.4 | 768.6 | 1.41× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,956.7 | 5,634.2 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 152,286.0 | 107,834.7 | 1.41× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 615.4 | 435.5 | 1.41× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,366.6 | 8,743.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,926.3 | 2,067.4 | 1.42× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 442.7 | 312.7 | 1.42× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,906.2 | 4,876.5 | 1.42× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,185.4 | 1,542.7 | 1.42× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,363.8 | 10,843.7 | 1.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 842.9 | 593.6 | 1.42× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,808.8 | 5,498.1 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,998.9 | 2,110.2 | 1.42× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 338,004.8 | 237,792.8 | 1.42× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,656.0 | 3,274.0 | 1.42× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,049.5 | 13,391.8 | 1.42× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 327.5 | 230.1 | 1.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,227.1 | 2,970.3 | 1.42× faster |
| float64 | scalar 3 | 131.1 | 92.1 | 1.42× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 900.3 | 632.3 | 1.42× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,028.4 | 13,360.5 | 1.42× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,014.4 | 1,412.7 | 1.43× faster |
| float64 | scalar 1,024 | 132.3 | 92.8 | 1.43× faster |
| isnan | 1,024 elements | 609.9 | 427.0 | 1.43× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 484.5 | 339.1 | 1.43× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,012.6 | 1,407.7 | 1.43× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,069.9 | 748.2 | 1.43× faster |
| Array method: astype | 1,024 elements | 839.5 | 587.0 | 1.43× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,453.9 | 10,783.9 | 1.43× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,796.2 | 5,437.9 | 1.43× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,383.8 | 964.4 | 1.43× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,346.6 | 5,814.6 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,195.9 | 13,357.2 | 1.44× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,900.4 | 4,801.5 | 1.44× faster |
| minimum | 512 × 1, float64 | 648.2 | 450.3 | 1.44× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,034.9 | 5,578.2 | 1.44× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,436.7 | 5,848.0 | 1.44× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,380.9 | 3,729.8 | 1.44× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,446.8 | 5,852.9 | 1.44× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 50,073.0 | 34,694.7 | 1.44× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,392.4 | 3,735.4 | 1.44× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 440.6 | 305.1 | 1.44× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 887.2 | 614.0 | 1.44× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,947.8 | 4,803.3 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,456.0 | 3,078.7 | 1.45× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 50,131.3 | 34,549.0 | 1.45× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,519.7 | 5,181.7 | 1.45× faster |
| where(condition): 1d | 8 elements | 373.0 | 256.9 | 1.45× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 896.6 | 617.5 | 1.45× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,523.4 | 1,048.0 | 1.45× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 919.8 | 632.5 | 1.45× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 638.4 | 438.9 | 1.45× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,854.0 | 217,034.0 | 1.46× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,289.8 | 3,632.4 | 1.46× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,398.8 | 23,604.1 | 1.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,203.4 | 2,883.9 | 1.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,132.5 | 4,205.5 | 1.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,401.5 | 50,311.0 | 1.46× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 858,866.4 | 588,622.4 | 1.46× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,053.5 | 8,929.0 | 1.46× faster |
| isinf | 1,024 elements | 629.2 | 430.3 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 18,962.4 | 12,967.0 | 1.46× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,345.2 | 3,649.1 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,644.0 | 1,121.5 | 1.47× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 870.2 | 593.6 | 1.47× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 778.8 | 530.7 | 1.47× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,776.6 | 215,126.8 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,013.6 | 6,138.9 | 1.47× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 880.3 | 598.9 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,487.0 | 1,011.0 | 1.47× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 667.0 | 452.9 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,081.4 | 8,877.3 | 1.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,340.0 | 5,651.1 | 1.48× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 599.8 | 406.2 | 1.48× faster |
| Contour: bound column add | 1,000 × 2, float64 | 788.8 | 533.6 | 1.48× faster |
| equal | 1,024 elements | 569.7 | 385.0 | 1.48× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 872.2 | 589.4 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,196.9 | 6,206.5 | 1.48× faster |
| not equal | 1,024 elements | 573.1 | 386.7 | 1.48× faster |
| round.decimals | 1,024 elements | 3,670.6 | 2,475.1 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,312.2 | 882.8 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,342.3 | 2,921.4 | 1.49× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,606.7 | 5,789.1 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,328.3 | 2,909.3 | 1.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 154,165.0 | 103,589.3 | 1.49× faster |
| Arguments: empty dtype | 512 × 3, int64 | 324.5 | 218.0 | 1.49× faster |
| divide | 1,024 elements | 984.3 | 661.1 | 1.49× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,303.5 | 5,570.4 | 1.49× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 720.4 | 482.5 | 1.49× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,346,196.4 | 6,922,872.8 | 1.49× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 676.9 | 452.9 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.9 | 938.6 | 1.50× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,568.2 | 3,054.1 | 1.50× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,271,733.7 | 849,866.0 | 1.50× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,664.4 | 1,111.7 | 1.50× faster |
| around.decimals | 1,024 elements | 3,690.5 | 2,461.7 | 1.50× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,577.1 | 3,052.0 | 1.50× faster |
| where(condition): 2d | 8 × 2 | 659.9 | 439.7 | 1.50× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 13,033.4 | 8,675.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,456.8 | 2,964.7 | 1.50× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 757.2 | 503.6 | 1.50× faster |
| less equal | 1,024 elements | 571.2 | 379.9 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,050.0 | 33,265.0 | 1.50× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,095.3 | 727.9 | 1.50× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,579.7 | 1,049.1 | 1.51× faster |
| arange: bool | 1 elements | 319.9 | 212.4 | 1.51× faster |
| greater | 1,024 elements | 568.7 | 377.2 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,787.7 | 98,688.7 | 1.51× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 757.6 | 502.5 | 1.51× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,227.0 | 813.5 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,313.5 | 6,174.6 | 1.51× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 160,683.2 | 106,473.3 | 1.51× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 758.1 | 502.2 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,848.7 | 33,010.7 | 1.51× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,014.3 | 671.6 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,927.3 | 33,057.3 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 147,542.0 | 97,672.7 | 1.51× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 663.3 | 438.9 | 1.51× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,377.1 | 910.8 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 8,952.3 | 5,917.1 | 1.51× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,010.7 | 667.9 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,093.0 | 33,092.7 | 1.51× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 781.1 | 515.9 | 1.51× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,663.0 | 3,078.7 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,465.1 | 6,242.9 | 1.52× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 771.4 | 508.7 | 1.52× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 515.4 | 339.6 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,164.7 | 33,036.0 | 1.52× faster |
| true divide | 1,024 elements | 1,002.7 | 660.4 | 1.52× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 768.9 | 505.8 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,245.0 | 97,481.3 | 1.52× faster |
| less | 1,024 elements | 575.8 | 378.6 | 1.52× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,686.8 | 3,077.7 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,044.8 | 5,938.0 | 1.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,650.8 | 3,052.0 | 1.52× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,697.7 | 3,077.0 | 1.53× faster |
| sqrt out **Below 2.0×** | 512 elements | 834.9 | 546.4 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,553.7 | 33,081.3 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,463.9 | 2,920.8 | 1.53× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 899.1 | 588.1 | 1.53× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,865.0 | 3,835.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,586.0 | 97,769.3 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,076.3 | 5,928.8 | 1.53× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,414.2 | 5,495.8 | 1.53× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 817.4 | 533.5 | 1.53× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 826.9 | 539.0 | 1.53× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,430.1 | 931.5 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,098.5 | 2,017.5 | 1.54× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 857.1 | 557.8 | 1.54× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,647.5 | 1,071.4 | 1.54× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,529.2 | 53,650.6 | 1.54× faster |
| determinant | 32 × 32 | 9,703.3 | 6,307.5 | 1.54× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 752.9 | 488.8 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,981.3 | 33,096.3 | 1.54× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 770.6 | 500.2 | 1.54× faster |
| linalg.det | 32 × 32 | 9,785.2 | 6,350.3 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,760.9 | 1,142.5 | 1.54× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 753.2 | 488.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,906.3 | 33,007.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,123.6 | 2,025.2 | 1.54× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 651.4 | 422.2 | 1.54× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 629.4 | 407.9 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,038.1 | 1,967.9 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,108.0 | 2,011.6 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,769.1 | 1,144.6 | 1.55× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,276,753.7 | 825,972.0 | 1.55× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 489.8 | 316.8 | 1.55× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 5,922.0 | 3,830.5 | 1.55× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,762.2 | 3,077.8 | 1.55× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,716.4 | 3,047.0 | 1.55× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 103,472.0 | 66,842.0 | 1.55× faster |
| where | 1,024 elements | 1,749.0 | 1,129.7 | 1.55× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,658.8 | 4,299.9 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,071.5 | 1,982.8 | 1.55× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,388.5 | 896.2 | 1.55× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,128.1 | 2,018.9 | 1.55× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 546.1 | 352.4 | 1.55× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 758.3 | 488.8 | 1.55× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 825.4 | 531.8 | 1.55× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,264.9 | 3,391.0 | 1.55× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,359.1 | 235,958.4 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,989.3 | 94,579.3 | 1.55× faster |
| arange: bool | 2 elements | 328.2 | 211.2 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,613.0 | 2,324.0 | 1.55× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,139.8 | 2,018.8 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,614.7 | 94,252.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,491.7 | 94,155.7 | 1.56× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 820.4 | 527.0 | 1.56× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 765.8 | 491.9 | 1.56× faster |
| integer add | 1,024 elements, int64 | 667.4 | 428.6 | 1.56× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,267.4 | 3,381.4 | 1.56× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 623.2 | 399.6 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,812.3 | 94,113.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,626.7 | 93,988.7 | 1.56× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 608.3 | 389.9 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 147,081.3 | 94,254.7 | 1.56× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 527.3 | 337.9 | 1.56× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,142.0 | 7,778.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,432.2 | 6,039.1 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 147,151.3 | 94,126.0 | 1.56× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,452.6 | 928.1 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,856.3 | 12,685.9 | 1.57× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,039.0 | 13,432.4 | 1.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,378.1 | 233,905.3 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,945.3 | 31,883.0 | 1.57× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,027.2 | 13,421.3 | 1.57× faster |
| nvarray | 3 elements | 171.5 | 109.5 | 1.57× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,123.8 | 7,730.6 | 1.57× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 102,048.3 | 65,068.3 | 1.57× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 102,022.3 | 65,041.3 | 1.57× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 104,170.7 | 66,378.7 | 1.57× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,511.0 | 962.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,826.4 | 12,626.3 | 1.57× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 394,687.3 | 251,244.8 | 1.57× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 491.3 | 312.7 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,091.0 | 31,873.7 | 1.57× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,276.1 | 3,993.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,749.0 | 93,347.0 | 1.57× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,102.3 | 13,422.2 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,994.6 | 12,693.9 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,863.0 | 31,640.3 | 1.58× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,738.5 | 166,662.8 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,334.5 | 7,821.1 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,438.3 | 31,958.3 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,112.2 | 7,674.3 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,179.3 | 31,784.3 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,174.0 | 31,779.7 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,555.7 | 32,004.0 | 1.58× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,963,565.4 | 6,938,532.2 | 1.58× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 866.1 | 547.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,150.9 | 12,743.4 | 1.58× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,395.4 | 1,514.6 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,266.0 | 31,781.3 | 1.58× faster |
| iterable | 1,024 elements | 132.4 | 83.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,149.7 | 12,735.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,028.0 | 12,652.7 | 1.58× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,308.7 | 3,353.1 | 1.58× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,177.0 | 743.3 | 1.58× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,252.9 | 231,232.2 | 1.58× faster |
| arange: integer step float dtype | 576 elements | 786.0 | 495.7 | 1.59× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,055.5 | 665.0 | 1.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,509.0 | 950.5 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,139.7 | 1,977.6 | 1.59× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,535.1 | 165,172.4 | 1.59× faster |
| iterable | 3 elements | 133.6 | 84.0 | 1.59× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 15,064.8 | 9,472.0 | 1.59× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,316,646.6 | 3,338,377.4 | 1.59× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 812.2 | 509.8 | 1.59× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,293.1 | 3,943.0 | 1.60× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 818.5 | 512.8 | 1.60× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,442.2 | 16,565.8 | 1.60× faster |
| in-place true divide | 1,024 elements | 1,568.0 | 981.5 | 1.60× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,792.4 | 3,622.0 | 1.60× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 930.0 | 581.3 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,369.7 | 12,730.7 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,511.7 | 12,819.1 | 1.60× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,064.6 | 228,698.0 | 1.60× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,019.6 | 1,261.7 | 1.60× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 815.2 | 509.3 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,307.5 | 816.5 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,974.7 | 8,726.6 | 1.60× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 639.0 | 398.7 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,869.1 | 8,650.0 | 1.60× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,347.7 | 3,333.9 | 1.60× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,790.0 | 107,079.3 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.5 | 944.0 | 1.60× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 815.5 | 508.1 | 1.61× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,045.1 | 650.6 | 1.61× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 816.3 | 507.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,064.9 | 8,748.1 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,317.0 | 3,929.0 | 1.61× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,950.2 | 3,700.8 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 685.7 | 426.3 | 1.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 383.8 | 238.2 | 1.61× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,824.3 | 164,338.7 | 1.61× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 819.3 | 508.2 | 1.61× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 507.5 | 314.7 | 1.61× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,817.5 | 3,607.3 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,761.0 | 1,710.8 | 1.61× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,895.8 | 2,414.0 | 1.61× faster |
| clip | 1,024 elements | 2,704.5 | 1,674.5 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,272.7 | 8,832.0 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 520.3 | 321.7 | 1.62× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,822.2 | 3,599.5 | 1.62× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,352.0 | 835.5 | 1.62× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 265,148.7 | 163,758.3 | 1.62× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,415.4 | 874.1 | 1.62× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,210.8 | 747.7 | 1.62× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,973.0 | 3,685.9 | 1.62× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,484.8 | 915.1 | 1.62× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 743.8 | 458.3 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,458.0 | 898.0 | 1.62× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,802.2 | 3,573.7 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,137.4 | 699.7 | 1.63× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 735.5 | 452.3 | 1.63× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 756.2 | 465.0 | 1.63× faster |
| Array method: astype | 3 elements | 317.9 | 195.4 | 1.63× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,821.5 | 3,578.1 | 1.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,461,341.4 | 3,355,762.8 | 1.63× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,201.0 | 2,580.8 | 1.63× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 263,504.3 | 161,869.0 | 1.63× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,815.8 | 3,571.8 | 1.63× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,799.2 | 3,560.8 | 1.63× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,144.0 | 45,524.6 | 1.63× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 739.1 | 453.6 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,714.4 | 12,091.0 | 1.63× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,411.1 | 865.0 | 1.63× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 122,165.7 | 74,875.3 | 1.63× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 917.1 | 561.9 | 1.63× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 489.3 | 299.6 | 1.63× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,840.2 | 3,574.6 | 1.63× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 954.2 | 583.9 | 1.63× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 122,367.3 | 74,821.0 | 1.64× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,551.4 | 4,000.4 | 1.64× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,823.6 | 3,554.5 | 1.64× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 741.9 | 452.5 | 1.64× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 366,537.8 | 223,495.3 | 1.64× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 907.7 | 553.4 | 1.64× faster |
| unique | 1,024 elements | 11,012.0 | 6,711.6 | 1.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,591.3 | 53,975.2 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,417.2 | 4,517.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,758.0 | 8,378.3 | 1.64× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,961.1 | 2,412.2 | 1.64× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 507.0 | 308.7 | 1.64× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,636.2 | 16,203.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,160.3 | 12,261.9 | 1.64× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 363,573.9 | 220,752.8 | 1.65× faster |
| in-place power | 3 elements | 456.5 | 277.0 | 1.65× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,253.0 | 2,579.7 | 1.65× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 899.9 | 545.7 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,930.4 | 12,074.7 | 1.65× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,755.0 | 7,723.5 | 1.65× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,377.7 | 834.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,957.4 | 12,079.6 | 1.65× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 263,550.0 | 159,513.7 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,858.6 | 8,387.3 | 1.65× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,365.5 | 825.5 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,783.7 | 11,957.9 | 1.65× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 756.8 | 457.3 | 1.65× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,434.1 | 4,491.2 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,522.9 | 4,543.9 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,833.0 | 11,971.1 | 1.66× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,533.0 | 925.0 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,687.1 | 7,653.7 | 1.66× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,784.1 | 7,711.2 | 1.66× faster |
| greater equal | 1,024 elements | 623.3 | 375.9 | 1.66× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 750.9 | 452.8 | 1.66× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,400.9 | 3,857.7 | 1.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,840.0 | 1,710.5 | 1.66× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,889.2 | 3,546.5 | 1.66× faster |
| around | 1,024 elements | 1,454.3 | 875.4 | 1.66× faster |
| in-place left shift | 1,024 elements | 1,182.0 | 710.5 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,972.9 | 11,996.3 | 1.66× faster |
| where(condition): 2d | 512 × 2 | 5,467.5 | 3,283.8 | 1.66× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,904.0 | 157,816.0 | 1.67× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,713.2 | 7,628.8 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,504.3 | 4,498.7 | 1.67× faster |
| sign | 1,024 elements | 1,241.6 | 744.2 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,364.4 | 3,812.3 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,029.0 | 8,403.3 | 1.67× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,768.6 | 3,454.2 | 1.67× faster |
| bitwise and | 1,024 elements | 729.0 | 436.5 | 1.67× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 532.0 | 318.2 | 1.67× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,282.7 | 1,963.5 | 1.67× faster |
| in-place floor divide | 1,024 elements | 1,967.5 | 1,175.5 | 1.67× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 736.3 | 439.9 | 1.67× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 743.0 | 443.9 | 1.67× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 736.3 | 439.0 | 1.68× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,807.1 | 3,461.2 | 1.68× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 789.4 | 470.5 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,347.5 | 1,994.2 | 1.68× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 172,496.5 | 102,744.7 | 1.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 734.4 | 437.3 | 1.68× faster |
| empty | 3 elements | 184.3 | 109.7 | 1.68× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 974.0 | 579.8 | 1.68× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,290.5 | 767.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,263.7 | 12,040.1 | 1.68× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,323.0 | 3,161.5 | 1.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 735.5 | 436.6 | 1.68× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,351.2 | 1,988.3 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,219.1 | 8,432.9 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,657.5 | 4,540.0 | 1.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,648.6 | 7,482.9 | 1.69× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,423,276.0 | 3,208,385.8 | 1.69× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 529.1 | 312.9 | 1.69× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,446.6 | 2,630.0 | 1.69× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,830.8 | 155,293.8 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,334.0 | 4,331.6 | 1.69× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,446.3 | 2,625.7 | 1.69× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,085.3 | 3,002.1 | 1.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,372.0 | 809.5 | 1.69× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 123,069.7 | 72,587.0 | 1.70× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,343.0 | 3,739.4 | 1.70× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 494.8 | 291.2 | 1.70× faster |
| integer operator.add | 1,024 elements, int64 | 710.1 | 417.9 | 1.70× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 470.1 | 276.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,799.3 | 4,587.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,618.4 | 4,478.1 | 1.70× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,382.4 | 3,750.8 | 1.70× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 360,811.8 | 211,954.2 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,403.0 | 4,348.8 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,044,272.8 | 6,486,282.8 | 1.70× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,360.1 | 3,147.9 | 1.70× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 471.4 | 276.7 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,328.0 | 3,707.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,154.4 | 675.9 | 1.71× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,179.3 | 87,919.7 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,292.2 | 51,580.9 | 1.71× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,610.5 | 940.0 | 1.71× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,393.6 | 1,979.4 | 1.71× faster |
| zeros | 3 elements | 187.1 | 109.1 | 1.72× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,214.5 | 708.0 | 1.72× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 123,555.3 | 71,977.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 718.9 | 418.7 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,305.9 | 760.1 | 1.72× faster |
| nonzero | 1,024 elements | 2,932.1 | 1,704.8 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,602.8 | 3,835.9 | 1.72× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 936.1 | 543.3 | 1.72× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,419.5 | 823.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 722.5 | 418.7 | 1.73× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 154,472.0 | 89,514.3 | 1.73× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 555,243.4 | 321,493.8 | 1.73× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 553,412.6 | 320,328.2 | 1.73× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 26,267.2 | 15,200.7 | 1.73× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,591.5 | 1,499.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,861.0 | 4,548.6 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,142.4 | 660.9 | 1.73× faster |
| integer operator.negative | 1,024 elements, int64 | 563.8 | 326.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,485.0 | 4,326.3 | 1.73× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,989.4 | 1,149.2 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.8 | 196.2 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 727.8 | 420.0 | 1.73× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 26,294.5 | 15,171.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,504.0 | 4,329.1 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,548.0 | 4,353.8 | 1.73× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 751.0 | 433.1 | 1.73× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 154,454.3 | 88,989.3 | 1.74× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,368.7 | 1,940.3 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,533.6 | 4,339.0 | 1.74× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 956.5 | 550.0 | 1.74× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,014.3 | 1,155.8 | 1.74× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,849.7 | 1,061.1 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 854.5 | 490.0 | 1.74× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 61,502.0 | 35,234.0 | 1.75× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,138.6 | 57,923.4 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,156.5 | 662.3 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,746.9 | 4,432.8 | 1.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 720.4 | 412.1 | 1.75× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 61,675.3 | 35,234.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,123.3 | 641.3 | 1.75× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,640.5 | 936.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 515.1 | 293.9 | 1.75× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,304.1 | 1,884.5 | 1.75× faster |
| arcsinh | 3 elements | 408.6 | 233.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 515.0 | 293.4 | 1.76× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,852.2 | 1,055.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,781.0 | 4,431.6 | 1.76× faster |
| integer power | 3 elements, int64 | 371.0 | 211.1 | 1.76× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,810.1 | 3,871.5 | 1.76× faster |
| integer pow | 3 elements, int64 | 372.1 | 211.5 | 1.76× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 758.9 | 431.3 | 1.76× faster |
| size | 1,024 elements | 228.5 | 129.8 | 1.76× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 570,190.2 | 323,596.6 | 1.76× faster |
| arcsin | 3 elements | 380.0 | 215.6 | 1.76× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 323,329.7 | 183,372.6 | 1.76× faster |
| negative | 1,024 elements | 615.3 | 349.0 | 1.76× faster |
| squeeze | 1 × 16 × 64 | 312.0 | 176.7 | 1.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,618.3 | 21,847.4 | 1.77× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,609.3 | 21,836.1 | 1.77× faster |
| sinh | 3 elements | 402.7 | 227.7 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,324.5 | 1,312.5 | 1.77× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 469.0 | 264.6 | 1.77× faster |
| arange: integer step | 10,000 elements | 3,401.6 | 1,918.7 | 1.77× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 563,776.0 | 317,910.0 | 1.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 807.5 | 454.5 | 1.78× faster |
| empty | 1,024 elements | 237.5 | 133.7 | 1.78× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,281.3 | 719.2 | 1.78× faster |
| round | 1,024 elements | 1,471.2 | 825.6 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,268.5 | 1,833.0 | 1.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 808.2 | 452.9 | 1.78× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 119,102.3 | 66,734.0 | 1.78× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,662,535.0 | 931,321.0 | 1.79× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,260.0 | 705.8 | 1.79× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,885.9 | 1,056.3 | 1.79× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,253.2 | 701.7 | 1.79× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 154,806.3 | 86,570.3 | 1.79× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.1 | 2,321.3 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,317.1 | 1,854.2 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 383.2 | 214.1 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 807.4 | 451.0 | 1.79× faster |
| integer negative | 1,024 elements, int64 | 595.0 | 332.2 | 1.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 531.1 | 296.5 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,137.2 | 634.7 | 1.79× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,310.2 | 730.8 | 1.79× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,656,333.7 | 923,419.3 | 1.79× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,265.0 | 4,604.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 812.7 | 452.7 | 1.80× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 338.3 | 188.2 | 1.80× faster |
| log1p | 3 elements | 383.0 | 212.7 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 493.8 | 274.2 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,105.0 | 2,832.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,316.0 | 729.0 | 1.81× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 506.4 | 280.4 | 1.81× faster |
| arange: integer step | 576 elements | 648.3 | 358.7 | 1.81× faster |
| square | 1,024 elements | 718.6 | 397.6 | 1.81× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 354,985.2 | 196,147.9 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 818.1 | 451.9 | 1.81× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,469.0 | 67,074.7 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,900.2 | 1,600.5 | 1.81× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 119,309.3 | 65,840.0 | 1.81× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 934.3 | 515.3 | 1.81× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,310.9 | 3,478.4 | 1.81× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 39,987.5 | 22,037.4 | 1.81× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 354,292.7 | 195,226.2 | 1.81× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,019.4 | 3,867.5 | 1.81× faster |
| squared length | 128 values, stepped bool | 281.7 | 155.2 | 1.82× faster |
| size | 3 elements | 221.5 | 121.7 | 1.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,275.4 | 22,115.7 | 1.82× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,446.1 | 3,539.3 | 1.82× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,898.0 | 1,041.8 | 1.82× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,397.1 | 3,508.8 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,339.6 | 734.5 | 1.82× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 122,771.3 | 67,292.3 | 1.82× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,054.1 | 3,865.8 | 1.82× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,015.4 | 1,103.5 | 1.83× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,460.4 | 2,440.0 | 1.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,814.5 | 14,667.3 | 1.83× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 4,042.3 | 2,210.8 | 1.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,263.5 | 691.0 | 1.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,204.5 | 658.0 | 1.83× faster |
| arange: float stop | 576 elements | 731.5 | 398.9 | 1.83× faster |
| nonzero | 3 elements | 507.0 | 275.9 | 1.84× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 609,372.7 | 331,612.3 | 1.84× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,948.5 | 2,692.2 | 1.84× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,876.7 | 21,143.3 | 1.84× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,171.8 | 3,898.1 | 1.84× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,513.9 | 822.7 | 1.84× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,108.5 | 2,231.9 | 1.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,605.3 | 20,963.3 | 1.84× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,036.1 | 192,634.6 | 1.84× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,248.2 | 21,292.0 | 1.84× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,253.4 | 679.5 | 1.84× faster |
| mod | 1,024 elements | 8,119.9 | 4,401.6 | 1.84× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,476.8 | 2,967.2 | 1.85× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,473.1 | 2,962.9 | 1.85× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,300.0 | 3,410.4 | 1.85× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,584.1 | 6,267.5 | 1.85× faster |
| remainder | 1,024 elements | 8,134.2 | 4,400.6 | 1.85× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,402.3 | 1,296.9 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,111.7 | 1,139.8 | 1.85× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,200.4 | 647.9 | 1.85× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 33,997.4 | 18,332.9 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,335.5 | 2,874.5 | 1.86× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 343,610.2 | 185,108.0 | 1.86× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,445.3 | 33,626.7 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,309.5 | 2,857.5 | 1.86× faster |
| count nonzero | 3 elements | 271.9 | 146.3 | 1.86× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 611,542.0 | 328,824.0 | 1.86× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 343,289.0 | 184,565.7 | 1.86× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 550,116.0 | 295,405.7 | 1.86× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,676.9 | 1,973.0 | 1.86× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 486.0 | 260.6 | 1.86× faster |
| log10 | 3 elements | 388.8 | 208.5 | 1.86× faster |
| Array protocol: iter | 1,024 int64 elements | 26,973.3 | 14,461.8 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,924.3 | 1,567.8 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,382.5 | 2,883.0 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 814.0 | 435.7 | 1.87× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,634.0 | 33,517.3 | 1.87× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 315,419.3 | 168,616.5 | 1.87× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 316,566.2 | 168,779.2 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 821.9 | 437.9 | 1.88× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,708.0 | 1,974.2 | 1.88× faster |
| expm1 | 3 elements | 378.7 | 201.5 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 409.1 | 217.6 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 270.7 | 143.9 | 1.88× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 4,947.5 | 2,627.6 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 411.2 | 218.3 | 1.88× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 34,100.3 | 18,105.7 | 1.88× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,276.4 | 677.6 | 1.88× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 575,910.0 | 305,300.3 | 1.89× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 124,312.0 | 65,812.3 | 1.89× faster |
| arctan | 3 elements | 380.8 | 201.4 | 1.89× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,960.7 | 194,081.0 | 1.89× faster |
| nvarray | 1,024 elements | 348.0 | 184.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,379.4 | 728.3 | 1.89× faster |
| concatenate | 1,024 elements | 1,104.7 | 583.2 | 1.89× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,339.3 | 3,873.0 | 1.89× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 549,633.0 | 289,926.7 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 495.5 | 261.2 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,148.7 | 605.1 | 1.90× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 551,142.7 | 290,049.0 | 1.90× faster |
| arctan2 | 3 elements | 406.2 | 213.5 | 1.90× faster |
| exp | 3 elements | 380.5 | 199.9 | 1.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 354,107.2 | 185,879.5 | 1.91× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 12,098.1 | 6,350.0 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 831.2 | 435.8 | 1.91× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,392.1 | 1,253.0 | 1.91× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 5,056.6 | 2,647.0 | 1.91× faster |
| pow | 3 elements | 427.7 | 223.8 | 1.91× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 264,548.7 | 138,434.8 | 1.91× faster |
| add | 1,024 elements | 686.1 | 358.9 | 1.91× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,119.5 | 1,631.2 | 1.91× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 124,447.7 | 64,813.0 | 1.92× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 354,894.5 | 184,725.0 | 1.92× faster |
| log | 3 elements | 378.6 | 197.0 | 1.92× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 124,134.0 | 64,522.7 | 1.92× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,605.0 | 63,102.3 | 1.93× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,418.6 | 1,254.8 | 1.93× faster |
| log2 | 3 elements | 377.9 | 195.8 | 1.93× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 727.2 | 376.5 | 1.93× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,617.1 | 183,992.9 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 484.7 | 250.6 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,758.0 | 3,491.5 | 1.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,050.3 | 183,342.3 | 1.94× faster |
| frombuffer.writable | 3 elements | 263.0 | 135.7 | 1.94× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,143.8 | 1,106.4 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,765.5 | 3,490.5 | 1.94× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 304,220.6 | 156,823.4 | 1.94× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 124,141.0 | 63,973.3 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,752.0 | 3,478.0 | 1.94× faster |
| Contour: isfinite all | 2,048 elements | 1,550.9 | 798.2 | 1.94× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 581.2 | 298.9 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,148.4 | 590.6 | 1.94× faster |
| integer remainder | 3 elements, int64 | 390.2 | 200.7 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,441.4 | 2,283.6 | 1.94× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 905.1 | 464.8 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,407.1 | 2,260.6 | 1.95× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,178.8 | 1,629.8 | 1.95× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,919.4 | 2,521.1 | 1.95× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,662.2 | 2,388.2 | 1.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,114.5 | 3,129.0 | 1.95× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,260.1 | 644.8 | 1.95× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,853.7 | 62,336.7 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 127,480.7 | 65,187.3 | 1.96× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 129,737.7 | 66,298.0 | 1.96× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,619.3 | 65,700.0 | 1.96× faster |
| floor divide | 1,024 elements | 9,103.8 | 4,649.3 | 1.96× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,503.3 | 2,298.7 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,794.0 | 8,570.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,304.9 | 2,196.7 | 1.96× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,066.7 | 65,334.3 | 1.96× faster |
| vecdot | 1,024 elements | 893.8 | 455.8 | 1.96× faster |
| mod | 3 elements | 388.5 | 198.1 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 391.5 | 199.6 | 1.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,253.5 | 2,677.6 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,861.3 | 8,585.0 | 1.96× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,984.2 | 132,844.8 | 1.96× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 260,757.1 | 132,683.4 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 459.9 | 234.0 | 1.97× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,345.9 | 1,700.5 | 1.97× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,105.3 | 60,438.3 | 1.97× faster |
| power | 3 elements | 440.7 | 223.6 | 1.97× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,467.3 | 60,614.3 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,244.2 | 2,658.4 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,117,415.0 | 1,072,560.6 | 1.97× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,251,727.3 | 633,310.0 | 1.98× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 296,177.0 | 149,729.3 | 1.98× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,088.1 | 1,559.8 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 448.8 | 226.6 | 1.98× faster |
| frombuffer | 1,024 elements | 271.8 | 137.0 | 1.98× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,930.0 | 3,492.0 | 1.98× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,802.7 | 73,970.3 | 1.98× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 296,517.8 | 149,312.4 | 1.99× faster |
| empty like | 3 elements | 283.5 | 142.7 | 1.99× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,321.2 | 3,685.9 | 1.99× faster |
| Array method: flatten | 3 elements | 248.0 | 124.8 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,314.2 | 2,168.5 | 1.99× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 596.5 | 299.5 | 1.99× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,390.9 | 1,699.5 | 2.00× faster |
| flatnonzero | 1,024 elements | 3,475.2 | 1,741.6 | 2.00× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,867.0 | 73,556.7 | 2.00× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 273,854.7 | 137,093.3 | 2.00× faster |
| Contour: same column | 10,000 × 2, float64 | 245.3 | 122.7 | 2.00× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,767.9 | 2,385.8 | 2.00× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,150,351.0 | 1,075,927.8 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,583.5 | 791.1 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,703.2 | 1,350.4 | 2.00× faster |
| bitwise not | 1,024 elements | 612.1 | 305.4 | 2.00× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 562,096.7 | 280,318.0 | 2.01× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,108,447.8 | 552,660.4 | 2.01× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,250,507.0 | 623,485.0 | 2.01× faster |
| invert | 1,024 elements | 612.0 | 305.1 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,353.2 | 2,668.2 | 2.01× faster |
| Output reuse: assign float to bool | 10,000 elements | 604.3 | 301.2 | 2.01× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,281,206.3 | 638,484.7 | 2.01× faster |
| integer mod | 3 elements, int64 | 402.7 | 200.6 | 2.01× faster |
| integer operator.power | 3 elements, int64 | 418.3 | 208.2 | 2.01× faster |
| sin out | 8 elements | 458.9 | 228.4 | 2.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,994.2 | 2,480.8 | 2.01× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 405.7 | 201.5 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,480.1 | 2,223.4 | 2.02× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,276,154.3 | 633,096.0 | 2.02× faster |
| random.rand | 1,024 elements | 6,314.0 | 3,129.9 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 793.5 | 393.3 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 924.4 | 458.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,115.4 | 552.5 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.1 | 1,663.6 | 2.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,326.3 | 9,064.4 | 2.02× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 505.1 | 249.7 | 2.02× faster |
| bitwise invert | 1,024 elements | 618.7 | 305.8 | 2.02× faster |
| Array method: copy | 3 elements | 244.0 | 120.6 | 2.02× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 553,663.3 | 273,384.3 | 2.03× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 480,182.8 | 237,080.0 | 2.03× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,375.1 | 236,446.1 | 2.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,656.6 | 6,734.6 | 2.03× faster |
| remainder | 3 elements | 401.9 | 198.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,646.8 | 1,303.7 | 2.03× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,884.3 | 3,388.1 | 2.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,375.1 | 2,643.3 | 2.03× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,514.3 | 65,586.0 | 2.04× faster |
| arange: fractional step | 576 elements | 791.7 | 388.7 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,517.8 | 2,217.6 | 2.04× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 458.2 | 224.8 | 2.04× faster |
| Output reuse: multiply | 512 × 3, float64 | 938.4 | 460.3 | 2.04× faster |
| Arguments: bincount minlength | 8 elements | 450.3 | 220.8 | 2.04× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,850.1 | 3,358.2 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,414.2 | 2,653.8 | 2.04× faster |
| Array method: min | 1,024 elements | 763.4 | 373.8 | 2.04× faster |
| rint | 3 elements | 365.7 | 179.0 | 2.04× faster |
| interp.periodic | 1,024 elements | 39,412.8 | 19,275.7 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 556.1 | 271.9 | 2.05× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 668.0 | 326.4 | 2.05× faster |
| bitwise xor | 1,024 elements | 722.0 | 352.7 | 2.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,466.9 | 2,669.5 | 2.05× faster |
| Array method: max | 1,024 elements | 768.3 | 375.1 | 2.05× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 554,422.7 | 270,632.7 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,538.8 | 750.8 | 2.05× faster |
| floor divide | 3 elements | 404.0 | 197.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.1 | 2,232.2 | 2.05× faster |
| bitwise or | 1,024 elements | 727.6 | 354.7 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 960.6 | 467.9 | 2.05× faster |
| ravel multi index | 1,024 elements | 6,010.4 | 2,926.0 | 2.05× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,973.2 | 1,933.5 | 2.05× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,391,192.8 | 1,162,988.8 | 2.06× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,978.4 | 1,933.1 | 2.06× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,882.5 | 2,371.7 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,950.9 | 1,432.4 | 2.06× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 489,551.3 | 237,623.9 | 2.06× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,060.6 | 1,483.8 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 748.4 | 362.5 | 2.06× faster |
| arange: descending float | 576 elements | 799.3 | 387.0 | 2.07× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 440.2 | 213.1 | 2.07× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 899,934.2 | 435,415.4 | 2.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 488,669.8 | 236,424.3 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 436.8 | 211.2 | 2.07× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,091.8 | 207,009.3 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,653.6 | 2,733.2 | 2.07× faster |
| square | 3 elements | 384.4 | 185.7 | 2.07× faster |
| tan | 3 elements | 344.2 | 166.2 | 2.07× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,919.2 | 1,891.9 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 751.7 | 362.9 | 2.07× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,952.8 | 1,907.6 | 2.07× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 552,689.7 | 266,703.0 | 2.07× faster |
| ndim | 3 elements | 183.3 | 88.4 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,635.0 | 2,717.6 | 2.07× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,597.3 | 64,428.3 | 2.07× faster |
| ndim | 1,024 elements | 183.8 | 88.6 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 374.2 | 180.2 | 2.08× faster |
| Contour: fill rows | 40 × 2, float64 | 687.8 | 331.3 | 2.08× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 442.0 | 212.8 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,428.5 | 2,131.7 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,066.5 | 1,957.4 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,585.4 | 2,206.9 | 2.08× faster |
| unravel index | 3 elements | 826.8 | 397.5 | 2.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,606.4 | 146,929.6 | 2.08× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,358.7 | 64,083.3 | 2.08× faster |
| integer divide | 1,024 elements, int64 | 2,420.2 | 1,162.9 | 2.08× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 456.7 | 219.2 | 2.08× faster |
| fabs | 3 elements | 370.3 | 177.6 | 2.09× faster |
| Output reuse: floor | 8 × 3, float64 | 375.2 | 179.8 | 2.09× faster |
| copysign | 3 elements | 404.0 | 193.5 | 2.09× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,134.7 | 543.3 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,451.1 | 2,130.7 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,230.0 | 2,024.7 | 2.09× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,733.6 | 147,282.6 | 2.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,230.0 | 207,067.9 | 2.09× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 307,250.2 | 146,777.4 | 2.09× faster |
| abs | 1,024 elements | 642.8 | 307.1 | 2.09× faster |
| signbit | 3 elements | 370.0 | 176.7 | 2.09× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,474.8 | 146,836.4 | 2.09× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,565.2 | 1,224.7 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,455.3 | 2,126.7 | 2.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,146.8 | 3,885.6 | 2.10× faster |
| Arguments: unique equal nan | 512 elements | 11,453.0 | 5,461.6 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 372.8 | 177.7 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,472.6 | 2,132.0 | 2.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,182.5 | 3,899.3 | 2.10× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,957.1 | 1,885.6 | 2.10× faster |
| argmin | 1,024 elements | 1,176.8 | 560.5 | 2.10× faster |
| integer true divide | 1,024 elements, int64 | 2,446.2 | 1,164.5 | 2.10× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.9 | 224.7 | 2.10× faster |
| Array method: totuples | 3 × 3 float64 | 357.4 | 170.0 | 2.10× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 694,409.0 | 330,029.0 | 2.10× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,026.0 | 2,863.3 | 2.10× faster |
| integer operator.invert | 1,024 elements, int64 | 630.1 | 299.1 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,261.3 | 2,022.6 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,446.1 | 2,584.2 | 2.11× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,252.5 | 1,542.5 | 2.11× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,580.6 | 1,223.6 | 2.11× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,014.3 | 2,851.6 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 488.0 | 231.3 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,369.7 | 2,543.8 | 2.11× faster |
| cumprod | 1,024 elements | 5,303.3 | 2,508.1 | 2.11× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 273,449.3 | 129,321.7 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,491.2 | 2,123.5 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 961.9 | 454.7 | 2.12× faster |
| Output reuse: trunc | 8 × 3, float64 | 372.6 | 176.0 | 2.12× faster |
| Output reuse: assign bool to float | 576 elements | 610.7 | 288.2 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,359.6 | 8,191.6 | 2.12× faster |
| arange: integer step float dtype | 10,000 elements | 5,585.3 | 2,634.9 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,365.9 | 8,190.5 | 2.12× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 452.8 | 213.5 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 750.1 | 353.6 | 2.12× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,556.8 | 15,819.6 | 2.12× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,944.3 | 202,204.5 | 2.12× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,100.2 | 1,931.5 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,402.4 | 2,543.0 | 2.12× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,263.7 | 27,892.4 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,632.0 | 2,650.5 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,007.8 | 474.0 | 2.13× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,440.5 | 677.5 | 2.13× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,347.8 | 1,574.5 | 2.13× faster |
| Output reuse: assign int to float | 576 elements | 611.1 | 287.3 | 2.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,231.3 | 8,569.2 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,192.4 | 8,546.4 | 2.13× faster |
| Contour: same column | 1,000 × 2, float64 | 237.4 | 111.5 | 2.13× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,936.3 | 908.7 | 2.13× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,817.7 | 852.4 | 2.13× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,973,863.4 | 4,676,888.2 | 2.13× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 928.0 | 435.0 | 2.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,472.3 | 3,497.9 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,716.5 | 2,207.5 | 2.14× faster |
| Output reuse: assign bool to int | 576 elements | 604.6 | 282.9 | 2.14× faster |
| absolute | 1,024 elements | 657.3 | 307.3 | 2.14× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 403.7 | 188.6 | 2.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,222.5 | 7,106.0 | 2.14× faster |
| Array method: flatten | 1,024 elements | 435.0 | 203.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,950.0 | 2,308.0 | 2.14× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,509.1 | 1,636.1 | 2.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,503.4 | 2,099.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,643.0 | 2,629.0 | 2.15× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,065.0 | 3,757.0 | 2.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,293.2 | 3,393.1 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 760.3 | 353.7 | 2.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,320.7 | 201,422.4 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,854.1 | 2,256.2 | 2.15× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 708,954.0 | 329,463.3 | 2.15× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,351.2 | 1,557.0 | 2.15× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,454.6 | 1,604.8 | 2.15× faster |
| Output reuse: assign int to int | 576 elements | 597.0 | 277.0 | 2.15× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,855.5 | 1,788.9 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,830.2 | 2,240.7 | 2.16× faster |
| copysign | 1,024 elements | 1,327.0 | 615.2 | 2.16× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,540.4 | 2,568.5 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,576.0 | 2,583.5 | 2.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,485.0 | 2,541.0 | 2.16× faster |
| arccos | 3 elements | 338.3 | 156.7 | 2.16× faster |
| array | 3 elements | 340.1 | 157.5 | 2.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,984.6 | 918.9 | 2.16× faster |
| hypot | 3 elements | 377.4 | 174.6 | 2.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,838.9 | 1,776.1 | 2.16× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,130.8 | 1,910.9 | 2.16× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 140,067.3 | 64,784.7 | 2.16× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 478.5 | 221.3 | 2.16× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 478.5 | 221.2 | 2.16× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,957.3 | 904.5 | 2.16× faster |
| frombuffer | 3 elements | 272.1 | 125.7 | 2.16× faster |
| Arguments: fromiter count | 8 Python integers | 719.8 | 332.4 | 2.17× faster |
| isnan | 3 elements | 386.3 | 178.3 | 2.17× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 994.5 | 458.7 | 2.17× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,512.0 | 1,619.8 | 2.17× faster |
| in-place right shift | 1,024 elements | 1,229.0 | 566.5 | 2.17× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,092.8 | 503.5 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,858.0 | 2,238.0 | 2.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,510.4 | 2,537.4 | 2.17× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,297.4 | 3,820.2 | 2.17× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,174.4 | 1,921.3 | 2.17× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,992.3 | 1,837.2 | 2.17× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,288.7 | 3,814.1 | 2.17× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,057.4 | 1,406.7 | 2.17× faster |
| isinf | 3 elements | 382.6 | 176.0 | 2.17× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 471.4 | 216.7 | 2.18× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 468.5 | 215.3 | 2.18× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,554.1 | 1,173.5 | 2.18× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 481.7 | 221.2 | 2.18× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,516.9 | 1,155.7 | 2.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,641.2 | 9,016.2 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,356.0 | 1,081.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,104.5 | 2,340.0 | 2.18× faster |
| trunc | 3 elements | 384.2 | 175.9 | 2.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,543.1 | 2,537.2 | 2.18× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,971.4 | 902.0 | 2.19× faster |
| Arguments: bincount weights | 8 elements | 522.8 | 239.1 | 2.19× faster |
| fmin | 3 elements | 436.3 | 199.6 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,999.0 | 2,286.0 | 2.19× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,929.9 | 1,797.1 | 2.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,560.7 | 2,540.7 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,855.0 | 2,217.7 | 2.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,467.7 | 3,410.9 | 2.19× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,600.1 | 1,187.5 | 2.19× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,974.5 | 901.7 | 2.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,438.4 | 1,569.8 | 2.19× faster |
| rad2deg | 3 elements | 332.0 | 151.6 | 2.19× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 470.3 | 214.6 | 2.19× faster |
| deg2rad | 3 elements | 331.7 | 151.3 | 2.19× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,494.0 | 681.5 | 2.19× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,839.9 | 8,592.3 | 2.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,743.8 | 2,619.5 | 2.19× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,994.0 | 1,821.0 | 2.19× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,274.7 | 580.9 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,341.4 | 2,433.6 | 2.19× faster |
| Output reuse: assign float to int | 576 elements | 621.2 | 283.0 | 2.19× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,338.5 | 6,986.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 619.6 | 282.2 | 2.20× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,713.6 | 1,690.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,781.5 | 2,632.0 | 2.20× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 155,373.1 | 70,717.6 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,808.4 | 2,187.4 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,957.5 | 1,344.9 | 2.20× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,989.4 | 904.5 | 2.20× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,311.3 | 1,050.5 | 2.20× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,300.6 | 3,317.4 | 2.20× faster |
| radians | 3 elements | 332.8 | 151.1 | 2.20× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 273,153.3 | 124,027.7 | 2.20× faster |
| Contour: same column | 40 × 2, float64 | 236.2 | 107.1 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,357.4 | 1,976.1 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,858.0 | 2,654.5 | 2.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,761.1 | 2,610.1 | 2.21× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 478.8 | 216.9 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,348.1 | 2,416.1 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 612.0 | 276.5 | 2.21× faster |
| empty like | 1,024 elements | 341.8 | 154.3 | 2.22× faster |
| sin | 3 elements | 354.8 | 160.1 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 388.6 | 175.3 | 2.22× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,947.0 | 1,780.3 | 2.22× faster |
| Output reuse: assign float to bool | 576 elements | 500.9 | 225.9 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,353.1 | 2,413.4 | 2.22× faster |
| squared length | 128 values, packed bool | 247.0 | 111.2 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 363.8 | 163.8 | 2.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,032.8 | 1,816.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 379.8 | 171.0 | 2.22× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,999.5 | 1,800.6 | 2.22× faster |
| arange: float stop | 10,000 elements | 5,501.1 | 2,475.8 | 2.22× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,326.5 | 35,679.2 | 2.22× faster |
| cos | 3 elements | 358.6 | 161.3 | 2.22× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 466.0 | 209.5 | 2.22× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,313.3 | 118,361.7 | 2.22× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,553.0 | 118,434.3 | 2.23× faster |
| Output reuse: assign float to float | 576 elements | 609.5 | 273.8 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,402.0 | 1,977.2 | 2.23× faster |
| Contour: readonly view | 36 × 2, float64 | 269.6 | 121.1 | 2.23× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,947.2 | 1,771.8 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,179.0 | 2,324.5 | 2.23× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 477.8 | 214.3 | 2.23× faster |
| Output reuse: radians | 8 × 3, float64 | 389.1 | 174.5 | 2.23× faster |
| Contour: readonly view | 12 × 2, float64 | 269.0 | 120.5 | 2.23× faster |
| Output reuse: assign int to bool | 576 elements | 504.9 | 226.3 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,095.8 | 1,387.2 | 2.23× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,629.0 | 7,001.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 617.3 | 276.5 | 2.23× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 476.4 | 213.4 | 2.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,214.9 | 6,810.9 | 2.23× faster |
| Arguments: full array fill | 8 × 3, float64 | 685.0 | 306.5 | 2.23× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 262,776.7 | 117,547.0 | 2.24× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,992.2 | 1,785.3 | 2.24× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,070.4 | 1,820.1 | 2.24× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,127,516.8 | 951,328.4 | 2.24× faster |
| Output reuse: signbit | 8 × 3, float64 | 367.3 | 164.2 | 2.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,749.0 | 2,122.5 | 2.24× faster |
| multiply | 1,024 elements | 794.8 | 355.2 | 2.24× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,715.3 | 1,659.8 | 2.24× faster |
| column stack | 1,024 elements | 2,669.7 | 1,192.3 | 2.24× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,493.1 | 84,607.5 | 2.24× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,967.4 | 1,771.4 | 2.24× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,067.4 | 1,815.4 | 2.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,214.4 | 6,790.2 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 443.3 | 197.8 | 2.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,924.4 | 1,750.4 | 2.24× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,748.0 | 7,022.5 | 2.24× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,480.3 | 84,484.4 | 2.24× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,067.2 | 1,813.4 | 2.24× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,053.5 | 1,807.0 | 2.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,242.9 | 553.6 | 2.24× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,664.9 | 84,456.3 | 2.25× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,442.4 | 84,334.2 | 2.25× faster |
| Output reuse: assign bool to bool | 576 elements | 502.2 | 223.5 | 2.25× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,064.5 | 3,588.0 | 2.25× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,653.1 | 734.8 | 2.25× faster |
| arange: descending float | 10,000 elements | 5,569.9 | 2,475.0 | 2.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,916.6 | 7,513.6 | 2.25× faster |
| Array method: readonly_view | 1,024 elements | 258.9 | 115.0 | 2.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 271,081.7 | 120,360.7 | 2.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,974.6 | 1,764.6 | 2.25× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,704.6 | 1,644.6 | 2.25× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,208.7 | 116,794.3 | 2.25× faster |
| arange: fractional step | 10,000 elements | 5,565.8 | 2,469.5 | 2.25× faster |
| sqrt | 3 elements | 326.8 | 145.0 | 2.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,138.4 | 3,161.6 | 2.26× faster |
| Array method: copy | 1,024 elements | 436.7 | 193.4 | 2.26× faster |
| Contour: readonly view | 1,000 × 2, float64 | 272.9 | 120.9 | 2.26× faster |
| Output reuse: add | 1,024 elements, packed float64 | 769.3 | 340.6 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,507.1 | 1,991.9 | 2.26× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 425.0 | 187.8 | 2.26× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,022,341.8 | 2,215,616.2 | 2.27× faster |
| Contour: readonly view | 100 × 2, float64 | 273.6 | 120.7 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,236.2 | 545.2 | 2.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,116.2 | 1,815.3 | 2.27× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,872.5 | 825.0 | 2.27× faster |
| arange | 1,024 elements | 694.6 | 305.6 | 2.27× faster |
| prod | 1,024 elements | 2,572.9 | 1,132.1 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,006.4 | 442.6 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,237.4 | 544.2 | 2.27× faster |
| dot | 1,024 elements | 665.2 | 292.4 | 2.28× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,282.7 | 9,787.3 | 2.28× faster |
| fromiter | 3 elements | 580.1 | 254.5 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,534.4 | 1,985.0 | 2.28× faster |
| arange: float dtype | 10,000 elements | 5,540.6 | 2,421.8 | 2.29× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 435.2 | 190.1 | 2.29× faster |
| atleast 1d | 3 elements | 248.2 | 108.4 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,639.6 | 716.1 | 2.29× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,668.3 | 3,347.1 | 2.29× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 493.0 | 215.1 | 2.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 383.4 | 167.1 | 2.29× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 438.3 | 191.1 | 2.29× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,629.3 | 1,581.4 | 2.29× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,437.7 | 9,774.6 | 2.30× faster |
| Output reuse: sign | 8 × 3, float64 | 391.6 | 170.4 | 2.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,010.0 | 9,575.9 | 2.30× faster |
| subtract | 1,024 elements | 813.8 | 353.9 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,573.8 | 683.5 | 2.30× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 491.1 | 213.0 | 2.31× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 440.9 | 191.2 | 2.31× faster |
| Array method: readonly_view | 3 elements | 264.3 | 114.5 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,486.1 | 643.3 | 2.31× faster |
| fmax | 3 elements | 454.8 | 196.8 | 2.31× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 440.2 | 190.1 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,270.2 | 548.3 | 2.32× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 492.0 | 212.3 | 2.32× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 484.0 | 208.6 | 2.32× faster |
| arange: float dtype | 576 elements | 765.8 | 330.0 | 2.32× faster |
| operator.floordiv | 3 elements | 452.4 | 194.9 | 2.32× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,896.3 | 12,446.1 | 2.32× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 492.5 | 212.1 | 2.32× faster |
| Output reuse: isfinite | 8 × 3, float64 | 382.9 | 164.8 | 2.32× faster |
| Output reuse: isnan | 8 × 3, float64 | 379.5 | 163.3 | 2.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,611.3 | 693.1 | 2.32× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,103.3 | 904.6 | 2.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,227.4 | 9,550.2 | 2.33× faster |
| atleast 1d | 1,024 elements | 249.0 | 106.9 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,180.2 | 506.7 | 2.33× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,103.8 | 473.9 | 2.33× faster |
| count nonzero | 128 values, packed bool | 247.2 | 106.1 | 2.33× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 981.9 | 421.1 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 385.9 | 165.5 | 2.33× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 491.3 | 210.6 | 2.33× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,754.9 | 2,466.0 | 2.33× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 485.5 | 207.9 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,170.4 | 500.8 | 2.34× faster |
| Output reuse: positive | 8 × 3, float64 | 376.3 | 161.0 | 2.34× faster |
| concatenate | 3 elements | 614.2 | 262.7 | 2.34× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,922.1 | 8,086.7 | 2.34× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 486.1 | 207.7 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,004.6 | 1,282.0 | 2.34× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,864.5 | 12,312.5 | 2.34× faster |
| reshape | 1,024 elements | 680.9 | 290.3 | 2.35× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,813.1 | 2,476.6 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,191.8 | 507.4 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,172.6 | 499.0 | 2.35× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,704.0 | 3,278.4 | 2.35× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 735.5 | 313.0 | 2.35× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,051.9 | 3,425.9 | 2.35× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,771.8 | 2,454.7 | 2.35× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,227.1 | 2,221.7 | 2.35× faster |
| logical not | 3 elements | 335.8 | 142.6 | 2.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,937.6 | 7,190.1 | 2.36× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 496.2 | 210.5 | 2.36× faster |
| transpose | 16 × 64 | 382.6 | 162.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,223.8 | 518.2 | 2.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,002.6 | 8,045.3 | 2.36× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,780.9 | 2,447.3 | 2.36× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,861.2 | 2,057.0 | 2.36× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 191,539.8 | 80,909.6 | 2.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,105.7 | 9,749.2 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 620.6 | 261.8 | 2.37× faster |
| isscalar | 3 elements | 705.8 | 297.6 | 2.37× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 487.6 | 205.6 | 2.37× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,687.1 | 1,553.5 | 2.37× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,577.1 | 664.3 | 2.37× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,944.1 | 1,660.6 | 2.38× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 595.0 | 250.3 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,201.5 | 505.4 | 2.38× faster |
| Output reuse: positive | 512 × 3, float64 | 1,032.4 | 434.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,472.1 | 618.5 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,224.1 | 513.9 | 2.38× faster |
| isscalar | 1,024 elements | 707.5 | 296.8 | 2.38× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 192,697.9 | 80,826.5 | 2.38× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,958.6 | 1,659.5 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 906.3 | 379.7 | 2.39× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 493.2 | 206.4 | 2.39× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,265.5 | 9,737.0 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,223.9 | 512.1 | 2.39× faster |
| transpose | 1 × 3 | 383.0 | 160.2 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 388.2 | 162.2 | 2.39× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,106.8 | 880.2 | 2.39× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,795.3 | 1,585.2 | 2.39× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,817.7 | 4,935.3 | 2.39× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,629.0 | 10,701.0 | 2.40× faster |
| sqrt out | 8 elements | 409.1 | 170.6 | 2.40× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,612.8 | 1,505.9 | 2.40× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 497.6 | 207.4 | 2.40× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 699.3 | 291.5 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,223.3 | 508.9 | 2.40× faster |
| fmin.different | 3 elements | 420.9 | 175.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,148.1 | 477.1 | 2.41× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,785.2 | 2,402.7 | 2.41× faster |
| Output reuse: invert | 8 × 3, int64 | 365.4 | 151.7 | 2.41× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 628,484.0 | 260,929.8 | 2.41× faster |
| divide | 3 elements | 356.4 | 147.9 | 2.41× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,801.0 | 1,577.7 | 2.41× faster |
| shape | 3 elements | 208.5 | 86.5 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,613.6 | 2,328.3 | 2.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,261.9 | 7,154.5 | 2.41× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,749.4 | 1,553.8 | 2.41× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 536,130.2 | 222,162.4 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,160.0 | 480.6 | 2.41× faster |
| atleast 2d | 1,024 elements | 480.6 | 199.1 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,772.8 | 1,974.6 | 2.42× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 310.0 | 2.42× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 539,055.3 | 222,717.0 | 2.42× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,035.4 | 1,667.2 | 2.42× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,888.7 | 191,108.7 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,217.2 | 502.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.8 | 480.6 | 2.42× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,733.9 | 3,190.2 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,153.5 | 475.4 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,119.7 | 1,285.3 | 2.43× faster |
| integer mod | 1,024 elements, int64 | 8,424.0 | 3,470.3 | 2.43× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,826.4 | 3,633.7 | 2.43× faster |
| integer remainder | 1,024 elements, int64 | 8,419.4 | 3,465.9 | 2.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,526.4 | 8,037.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,806.9 | 1,978.4 | 2.43× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 667.3 | 274.6 | 2.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,089.6 | 448.3 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,444.9 | 2,239.2 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,261.2 | 518.3 | 2.43× faster |
| integer divmod | 1,024 elements, int64 | 10,187.8 | 4,186.1 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.1 | 473.4 | 2.43× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,108,217.6 | 455,163.2 | 2.43× faster |
| result type | 3 elements | 192.2 | 78.8 | 2.44× faster |
| operator.divmod | 1,024 elements | 10,236.7 | 4,197.6 | 2.44× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 635,698.9 | 260,475.8 | 2.44× faster |
| result type | 1,024 elements | 192.2 | 78.7 | 2.44× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 593.0 | 242.8 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,707.1 | 220,931.8 | 2.44× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,286.9 | 220,643.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.2 | 531.6 | 2.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,246.2 | 7,042.9 | 2.45× faster |
| operator.divmod | 3 elements | 968.5 | 395.5 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,187.5 | 484.6 | 2.45× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 575.5 | 234.6 | 2.45× faster |
| Output reuse: abs | 8 × 3, float64 | 378.0 | 154.0 | 2.45× faster |
| integer positive | 3 elements, int64 | 328.3 | 133.7 | 2.46× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,831.5 | 3,186.7 | 2.46× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,774.9 | 3,570.0 | 2.46× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,086.5 | 6,949.4 | 2.46× faster |
| logical or | 3 elements | 374.2 | 152.1 | 2.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 911.1 | 370.4 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 962.7 | 391.3 | 2.46× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,745.1 | 1,521.2 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 567.3 | 230.4 | 2.46× faster |
| degrees | 3 elements | 373.5 | 151.6 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 687.2 | 278.7 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.4 | 2,230.9 | 2.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,113.9 | 451.8 | 2.47× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,654.5 | 2,697.7 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,512.2 | 2,232.7 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,216.7 | 492.7 | 2.47× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,236.4 | 905.6 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 688.7 | 278.9 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 653.5 | 264.6 | 2.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,101.5 | 445.9 | 2.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,162.7 | 2,493.8 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,648.6 | 1,476.2 | 2.47× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,229.0 | 497.1 | 2.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,457.9 | 3,418.9 | 2.47× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 627,501.0 | 253,624.4 | 2.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,558.7 | 6,287.4 | 2.47× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 762,719.2 | 307,951.0 | 2.48× faster |
| random.uniform | 1,024 elements | 7,964.3 | 3,215.1 | 2.48× faster |
| Arguments: searchsorted right | 512 elements | 980.7 | 395.7 | 2.48× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 590.5 | 238.2 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,176.8 | 474.4 | 2.48× faster |
| add | 3 elements | 368.1 | 148.3 | 2.48× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 770,788.4 | 310,345.2 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 966.3 | 389.0 | 2.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,011.1 | 1,614.3 | 2.48× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,179.3 | 474.6 | 2.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,745.4 | 7,139.5 | 2.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,814.5 | 7,167.3 | 2.49× faster |
| subtract | 3 elements | 367.6 | 147.8 | 2.49× faster |
| true divide | 3 elements | 369.1 | 148.4 | 2.49× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,371,424.7 | 1,355,326.3 | 2.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 146,041.7 | 58,699.7 | 2.49× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,462.0 | 3,401.0 | 2.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,402.3 | 58,433.7 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,161.3 | 466.5 | 2.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 988.1 | 396.8 | 2.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,529.5 | 2,219.5 | 2.49× faster |
| Output reuse: floor divide | 8 × 3, float64 | 773.7 | 310.5 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 997.1 | 400.0 | 2.49× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,217.8 | 8,110.1 | 2.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,273.8 | 8,128.9 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,216.7 | 487.7 | 2.49× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,584.3 | 1,837.6 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 967.0 | 387.5 | 2.50× faster |
| maximum | 3 elements | 381.7 | 152.9 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,193.6 | 478.2 | 2.50× faster |
| atleast 2d | 3 elements | 478.8 | 191.8 | 2.50× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 589.7 | 236.2 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.6 | 2,219.7 | 2.50× faster |
| shape | 1,024 elements | 216.8 | 86.7 | 2.50× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 244,108.6 | 97,564.6 | 2.50× faster |
| minimum | 3 elements | 381.5 | 152.3 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 776.2 | 309.8 | 2.51× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 627,105.4 | 250,173.3 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,182.1 | 3,662.4 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,251.8 | 499.2 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,699.7 | 1,873.7 | 2.51× faster |
| positive | 3 elements | 334.9 | 133.4 | 2.51× faster |
| integer maximum | 3 elements, int64 | 383.9 | 152.9 | 2.51× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 626.2 | 249.4 | 2.51× faster |
| arange | 3 elements | 371.6 | 148.0 | 2.51× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,478.5 | 8,152.8 | 2.51× faster |
| integer minimum | 3 elements, int64 | 385.4 | 153.4 | 2.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 940.1 | 374.1 | 2.51× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,074.0 | 6,393.6 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,701.7 | 1,869.9 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,181.4 | 469.3 | 2.52× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 510.6 | 202.8 | 2.52× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,422.6 | 8,112.2 | 2.52× faster |
| right shift | 3 elements | 362.2 | 143.7 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.4 | 500.0 | 2.52× faster |
| integer subtract | 3 elements, int64 | 360.4 | 142.9 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,231.1 | 488.0 | 2.52× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,803.8 | 2,694.3 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,217.0 | 481.8 | 2.53× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,592.0 | 3,005.5 | 2.53× faster |
| bitwise or | 3 elements | 362.0 | 143.3 | 2.53× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,016.5 | 401.9 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,198.9 | 473.9 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,142.6 | 451.5 | 2.53× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,982,963.4 | 1,178,198.4 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 500.4 | 2.53× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,710.5 | 1,070.4 | 2.53× faster |
| squared length | 1,024 elements | 701.3 | 276.7 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,257.7 | 2,074.1 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.5 | 1,440.1 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,681.5 | 1,845.3 | 2.54× faster |
| count nonzero | 1,024 elements | 796.3 | 313.8 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 952.6 | 375.4 | 2.54× faster |
| operator.xor | 1,024 elements | 869.8 | 342.7 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,238.7 | 2,062.8 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 710.8 | 279.7 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 711.3 | 279.8 | 2.54× faster |
| integer multiply | 3 elements, int64 | 362.8 | 142.7 | 2.54× faster |
| logical and | 3 elements | 389.2 | 153.0 | 2.54× faster |
| integer add | 3 elements, int64 | 362.9 | 142.6 | 2.54× faster |
| bitwise xor | 3 elements | 363.4 | 142.8 | 2.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,409,162.4 | 553,438.4 | 2.55× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 149,573.7 | 58,743.7 | 2.55× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,095.9 | 3,571.0 | 2.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,095.4 | 3,565.4 | 2.55× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,849.5 | 9,725.5 | 2.56× faster |
| left shift | 3 elements | 365.7 | 143.1 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 525.0 | 205.4 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,004.1 | 1,564.9 | 2.56× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 716.1 | 279.9 | 2.56× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,159.1 | 2,405.6 | 2.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,006.9 | 393.2 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,287.6 | 502.7 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 779.6 | 304.4 | 2.56× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,118.9 | 2,388.5 | 2.56× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,153.5 | 450.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,693.8 | 1,830.2 | 2.56× faster |
| in-place multiply | 1,024 elements | 1,267.0 | 494.0 | 2.56× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,491.7 | 3,700.1 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 312.9 | 122.0 | 2.57× faster |
| logical xor | 3 elements | 373.3 | 145.4 | 2.57× faster |
| Array protocol: pickle | 3 int64 elements | 4,347.8 | 1,693.7 | 2.57× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,204.8 | 3,195.6 | 2.57× faster |
| bitwise invert | 3 elements | 329.3 | 128.2 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 964.0 | 375.2 | 2.57× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 478,286.2 | 186,053.2 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.9 | 373.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,209.0 | 1,636.5 | 2.57× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,455.0 | 565.5 | 2.57× faster |
| bitwise not | 3 elements | 330.3 | 128.3 | 2.57× faster |
| ceil | 3 elements | 363.8 | 141.2 | 2.58× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 316.3 | 122.7 | 2.58× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,190.9 | 2,014.1 | 2.58× faster |
| multiply | 3 elements | 384.3 | 149.1 | 2.58× faster |
| Arguments: searchsorted right | 8 elements | 934.2 | 362.4 | 2.58× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,939.3 | 1,139.5 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,181.2 | 457.7 | 2.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,991.5 | 9,674.5 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,677.8 | 186,073.9 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,155.7 | 446.8 | 2.59× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 242,003.5 | 93,495.6 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.2 | 128.0 | 2.59× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 315.0 | 121.6 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,606.3 | 20,312.7 | 2.59× faster |
| floor | 3 elements | 364.1 | 140.5 | 2.59× faster |
| integer divmod | 3 elements, int64 | 967.2 | 373.1 | 2.59× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,745.7 | 20,340.0 | 2.59× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 482,637.1 | 185,887.3 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.0 | 508.9 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 977.9 | 376.4 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,518.7 | 59,831.7 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,606.0 | 1,772.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,258.4 | 1,638.0 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,648.7 | 7,942.3 | 2.60× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 318.6 | 122.5 | 2.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 155,482.7 | 59,757.7 | 2.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,642.0 | 20,226.3 | 2.60× faster |
| Output reuse: negative | 8 × 3, float64 | 401.1 | 154.1 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 242,332.2 | 93,042.8 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.1 | 446.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,164.8 | 447.0 | 2.61× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,704.0 | 7,945.0 | 2.61× faster |
| divmod | 3 elements | 950.3 | 364.6 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,768.4 | 1,829.6 | 2.61× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,066.6 | 409.0 | 2.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,832.3 | 10,672.6 | 2.61× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,597.3 | 2,910.3 | 2.61× faster |
| squared distance | 1,024 elements | 1,745.0 | 668.4 | 2.61× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,414.0 | 189,538.9 | 2.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,129.1 | 6,935.3 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 483,666.9 | 184,949.2 | 2.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,672.3 | 20,141.3 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,465.5 | 1,706.5 | 2.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,436.0 | 10,095.7 | 2.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,593.1 | 2,898.8 | 2.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,870.5 | 11,021.5 | 2.62× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,579.3 | 2,893.3 | 2.62× faster |
| bitwise and | 3 elements | 375.9 | 143.5 | 2.62× faster |
| sign | 3 elements | 364.5 | 139.1 | 2.62× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 155,401.0 | 59,293.3 | 2.62× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 576,031.9 | 219,723.9 | 2.62× faster |
| bincount | 3 elements | 383.8 | 146.4 | 2.62× faster |
| integer negative | 3 elements, int64 | 335.5 | 127.9 | 2.62× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 716.4 | 272.9 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 969.4 | 369.3 | 2.62× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,663.7 | 7,871.6 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 984.0 | 374.7 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,178.3 | 448.6 | 2.63× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 155,589.0 | 59,213.7 | 2.63× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 308.3 | 117.3 | 2.63× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,689.0 | 7,866.4 | 2.63× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,623.0 | 2,897.8 | 2.63× faster |
| fliplr | 1,024 elements | 377.8 | 143.6 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 974.7 | 370.4 | 2.63× faster |
| integer abs | 3 elements, int64 | 334.7 | 127.2 | 2.63× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 575,661.3 | 218,743.2 | 2.63× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,705.1 | 78,843.0 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.6 | 440.5 | 2.64× faster |
| round.decimals | 3 elements | 2,246.5 | 850.7 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,544.6 | 10,050.4 | 2.64× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 611.7 | 231.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,254.5 | 474.4 | 2.64× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,241.0 | 40,540.3 | 2.65× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,390.1 | 3,170.0 | 2.65× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 715.0 | 270.2 | 2.65× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,117.1 | 421.8 | 2.65× faster |
| frombuffer.offset | 3 elements | 511.2 | 192.9 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,264.7 | 477.1 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,234.9 | 465.7 | 2.65× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,557.7 | 8,124.5 | 2.65× faster |
| interp.unordered | 3 elements | 906.1 | 341.4 | 2.65× faster |
| diagonal | 1 × 3 | 629.1 | 237.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,651.5 | 1,751.5 | 2.66× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,374.7 | 8,421.0 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 725.2 | 272.9 | 2.66× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 582,114.0 | 218,914.2 | 2.66× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 581,894.9 | 218,649.5 | 2.66× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,253.1 | 1,972.8 | 2.66× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 712.4 | 267.5 | 2.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 19,364.2 | 7,270.6 | 2.66× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,641.2 | 8,125.5 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,263.0 | 474.0 | 2.66× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,325.9 | 8,377.7 | 2.66× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,556.3 | 40,354.3 | 2.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 314.0 | 117.8 | 2.67× faster |
| reshape | 3 elements | 697.9 | 261.6 | 2.67× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,228.4 | 3,084.4 | 2.67× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,416,623.2 | 530,670.6 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 692.0 | 259.0 | 2.67× faster |
| inner | 1,024 elements | 889.9 | 333.1 | 2.67× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,927.9 | 4,831.9 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,223.5 | 457.1 | 2.68× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,528.5 | 571.0 | 2.68× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,318,657.7 | 1,238,740.7 | 2.68× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,098.4 | 1,156.4 | 2.68× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,413.3 | 77,298.8 | 2.68× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 633,336.1 | 235,925.4 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,343.3 | 500.4 | 2.68× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,243.7 | 77,153.3 | 2.69× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,086.3 | 776.1 | 2.69× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,287.1 | 3,082.4 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,345.4 | 500.2 | 2.69× faster |
| invert | 3 elements | 344.7 | 128.1 | 2.69× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,756.4 | 8,081.2 | 2.69× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,847.5 | 45,251.2 | 2.69× faster |
| around.decimals | 3 elements | 2,255.5 | 837.6 | 2.69× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 240,672,488.5 | 89,362,639.0 | 2.69× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,737.7 | 8,068.3 | 2.69× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 207,000.6 | 76,815.8 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,005.7 | 373.2 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,558.1 | 2,060.8 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 8,418.2 | 3,119.6 | 2.70× faster |
| Array method: prod | 3 elements | 648.4 | 240.3 | 2.70× faster |
| squeeze | 1 × 3 | 307.1 | 113.7 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,210.9 | 448.4 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.1 | 467.6 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.9 | 468.0 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,564.5 | 76,566.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,144.3 | 422.0 | 2.71× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,980.4 | 76,230.7 | 2.72× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,112.4 | 777.7 | 2.72× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,124.1 | 413.7 | 2.72× faster |
| ptp | 1,024 elements | 2,510.6 | 923.5 | 2.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,246.6 | 76,187.3 | 2.72× faster |
| interp | 3 elements | 917.8 | 337.3 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,580.5 | 1,682.5 | 2.72× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,506.0 | 553.0 | 2.72× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 870.2 | 319.3 | 2.72× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,497.2 | 916.1 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,000.8 | 367.1 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,477.7 | 907.5 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,476.4 | 906.4 | 2.73× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,864.4 | 1,047.0 | 2.74× faster |
| Arguments: repeat counts | 8 × 3, float64 | 838.8 | 306.5 | 2.74× faster |
| operator.floordiv | 1,024 elements | 8,401.5 | 3,070.2 | 2.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.9 | 505.4 | 2.74× faster |
| absolute | 3 elements | 352.0 | 128.5 | 2.74× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,245.1 | 819.4 | 2.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 997.0 | 363.7 | 2.74× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,252.5 | 456.7 | 2.74× faster |
| integer equal | 3 elements, int64 | 365.2 | 132.9 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 351.6 | 127.9 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,188.1 | 432.0 | 2.75× faster |
| abs | 3 elements | 351.9 | 127.9 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,140.9 | 414.6 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 967.4 | 351.4 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 987.9 | 358.5 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 350.0 | 127.0 | 2.76× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 937.3 | 340.2 | 2.76× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.2 | 479.3 | 2.76× faster |
| diagonal | 32 × 32 | 654.0 | 237.3 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 949.4 | 344.4 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,979.8 | 1,440.7 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,067.2 | 386.0 | 2.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 980.5 | 354.0 | 2.77× faster |
| Arguments: interp boundaries | 8 elements | 1,453.9 | 524.3 | 2.77× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,971.3 | 2,874.0 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.7 | 386.6 | 2.77× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 13,038.1 | 4,697.9 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,191.3 | 5,463.0 | 2.78× faster |
| flip | 3 elements | 447.3 | 160.8 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 988.3 | 355.2 | 2.78× faster |
| integer greater | 3 elements, int64 | 370.7 | 133.2 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,920.2 | 16,488.7 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 978.4 | 351.2 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 977.6 | 350.8 | 2.79× faster |
| Arguments: argsort axis | 512 × 3, float64 | 27,216.6 | 9,765.3 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,059.4 | 380.1 | 2.79× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,129.3 | 4,709.1 | 2.79× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,524.3 | 905.3 | 2.79× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,337.6 | 15,895.8 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 989.2 | 354.6 | 2.79× faster |
| array equal | 1,024 elements | 1,736.1 | 622.3 | 2.79× faster |
| flip | 1,024 elements | 448.6 | 160.8 | 2.79× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,227.0 | 1,156.0 | 2.79× faster |
| integer less | 3 elements, int64 | 370.0 | 132.5 | 2.79× faster |
| integer less equal | 3 elements, int64 | 370.2 | 132.4 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 978.6 | 350.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,083.3 | 386.9 | 2.80× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,169.9 | 4,701.9 | 2.80× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,152.9 | 1,482.6 | 2.80× faster |
| equal | 3 elements | 378.0 | 134.9 | 2.80× faster |
| not equal | 3 elements | 381.1 | 136.0 | 2.80× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 39,999.4 | 14,266.1 | 2.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,222.5 | 8,634.5 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 956.7 | 341.0 | 2.81× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,143.5 | 1,119.5 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 984.5 | 350.5 | 2.81× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,386.7 | 1,205.2 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,703.2 | 1,317.1 | 2.81× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 434,194.2 | 154,413.1 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 997.3 | 354.5 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,258.8 | 447.2 | 2.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,149.4 | 408.4 | 2.81× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 435,145.4 | 154,444.8 | 2.82× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,139.8 | 1,469.1 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,196.8 | 1,132.2 | 2.82× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,297.5 | 1,167.5 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,732.7 | 1,321.5 | 2.82× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,347.5 | 14,281.9 | 2.83× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,270.5 | 1,157.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 979.2 | 346.2 | 2.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,595.6 | 917.6 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,492.9 | 527.4 | 2.83× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,109.2 | 3,216.5 | 2.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,513.5 | 533.6 | 2.84× faster |
| Arguments: take clip | 8 × 3, float64 | 994.7 | 350.5 | 2.84× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,055.5 | 195,177.4 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,360.0 | 195,567.6 | 2.84× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,217.5 | 1,133.0 | 2.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,493.0 | 877.4 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 975.1 | 343.0 | 2.84× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,103.0 | 14,104.5 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.8 | 381.5 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 976.0 | 342.6 | 2.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,930.5 | 1,730.5 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 957.6 | 335.8 | 2.85× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,462.2 | 863.3 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,860.0 | 1,702.5 | 2.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,587.1 | 905.9 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,002.6 | 351.0 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 977.2 | 342.0 | 2.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,232.4 | 5,330.1 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,011.8 | 353.8 | 2.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 49,478.9 | 17,294.6 | 2.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 40,635.2 | 14,202.2 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,001.8 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,971.5 | 1,736.5 | 2.86× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,633.0 | 2,664.8 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 468.7 | 2.86× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,423.6 | 14,094.5 | 2.87× faster |
| fromiter | 1,024 elements | 26,378.5 | 9,191.9 | 2.87× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,458.3 | 3,642.6 | 2.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,010.1 | 351.5 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 971.4 | 338.0 | 2.87× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,531.3 | 6,084.0 | 2.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.3 | 467.0 | 2.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,403.5 | 192,210.5 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,101.0 | 2,115.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,026.0 | 355.7 | 2.88× faster |
| normalize | 1,024 elements | 2,814.3 | 975.6 | 2.88× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 595,794.2 | 206,510.4 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,011.9 | 350.7 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 724.4 | 250.9 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,013.8 | 351.1 | 2.89× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,216.3 | 1,460.2 | 2.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,841.2 | 982.2 | 2.89× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,889.9 | 191,767.0 | 2.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,983.5 | 191,725.5 | 2.89× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,473.6 | 191,477.6 | 2.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,660.2 | 918.2 | 2.90× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,145.6 | 63,163.1 | 2.90× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 426,188.6 | 146,949.0 | 2.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,570.6 | 62,918.7 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.5 | 475.2 | 2.90× faster |
| integer greater equal | 3 elements, int64 | 387.1 | 133.2 | 2.91× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,186.4 | 146,289.4 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,719.5 | 1,278.9 | 2.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,864.8 | 983.7 | 2.91× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 421.6 | 144.7 | 2.91× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,976.5 | 6,168.7 | 2.91× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,376.3 | 471.6 | 2.92× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,161.5 | 397.5 | 2.92× faster |
| greater | 3 elements | 391.9 | 134.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,014.5 | 1,713.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 823.2 | 281.2 | 2.93× faster |
| fliplr | 3 elements | 390.3 | 133.3 | 2.93× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,076.9 | 1,390.2 | 2.93× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,964.0 | 1,692.0 | 2.93× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,507.8 | 513.7 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 352.5 | 120.1 | 2.94× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,924.1 | 1,336.4 | 2.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,658.4 | 904.9 | 2.94× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,080.5 | 707.5 | 2.94× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,487.1 | 3,225.2 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.2 | 387.0 | 2.94× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,960,589.2 | 666,014.0 | 2.94× faster |
| negative | 3 elements | 378.9 | 128.7 | 2.94× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,170.6 | 3,113.5 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,612.7 | 1,226.2 | 2.95× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,086.4 | 1,386.3 | 2.95× faster |
| searchsorted | 3 elements | 919.9 | 311.7 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,563.6 | 2,561.5 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,617.3 | 1,222.9 | 2.96× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,323.0 | 1,122.0 | 2.96× faster |
| logical not | 1,024 elements | 1,111.6 | 375.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,292.5 | 2,122.0 | 2.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,912.7 | 644.9 | 2.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,289.4 | 71,236.1 | 2.97× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,700.2 | 2,594.7 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.9 | 357.4 | 2.97× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,748.3 | 1,599.1 | 2.97× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,821.9 | 71,329.4 | 2.97× faster |
| less | 3 elements | 395.2 | 133.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,984.5 | 3,020.0 | 2.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,923.5 | 1,653.0 | 2.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,657.0 | 1,562.6 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 357.0 | 119.7 | 2.98× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,308.6 | 438.8 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,088.8 | 364.9 | 2.98× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,989,522.4 | 666,413.2 | 2.99× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 884.4 | 296.0 | 2.99× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,115.5 | 1,042.5 | 2.99× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,672.8 | 1,228.0 | 2.99× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,094.6 | 1,033.5 | 2.99× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,170.5 | 3,060.1 | 3.00× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 436,799.5 | 145,722.4 | 3.00× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 437,078.5 | 145,803.4 | 3.00× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 627,074.8 | 209,060.4 | 3.00× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,172.0 | 3,056.9 | 3.00× faster |
| 2D vector unary plus | pre-existing rows | 355.2 | 118.4 | 3.00× faster |
| Array method: sum | 1,024 elements | 807.0 | 268.7 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,159.9 | 386.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,246.0 | 3,075.0 | 3.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,197,150.6 | 1,062,393.2 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 954.6 | 317.1 | 3.01× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,077.2 | 3,012.4 | 3.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,385.6 | 57,868.3 | 3.01× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,069.5 | 354.8 | 3.01× faster |
| operator.matmul | 1,024 elements | 859.7 | 284.7 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,611.5 | 1,526.7 | 3.02× faster |
| positive | 1,024 elements | 860.6 | 284.7 | 3.02× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,147.7 | 379.5 | 3.02× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,725.7 | 8,834.7 | 3.03× faster |
| random.rand | 3 elements | 589.6 | 194.6 | 3.03× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,213.3 | 1,390.1 | 3.03× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,528.6 | 57,535.7 | 3.03× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,859.6 | 612.9 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,071.2 | 353.1 | 3.03× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,640.2 | 8,119.3 | 3.03× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,055.8 | 347.7 | 3.04× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,320.6 | 434.6 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,693.2 | 1,215.0 | 3.04× faster |
| integer not equal | 3 elements, int64 | 408.3 | 134.3 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,108.7 | 364.6 | 3.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.1 | 379.2 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.4 | 379.2 | 3.04× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,019.1 | 991.4 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 428.4 | 140.6 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,707.1 | 1,215.8 | 3.05× faster |
| less equal | 3 elements | 402.8 | 131.8 | 3.06× faster |
| Arguments: fromiter count | 512 Python integers | 12,414.1 | 4,062.3 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 971.4 | 317.6 | 3.06× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,286.4 | 56,958.7 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.6 | 356.9 | 3.06× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,498.9 | 1,793.9 | 3.07× faster |
| integer operator.positive | 3 elements, int64 | 366.1 | 119.3 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.7 | 353.2 | 3.07× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,432.0 | 56,795.1 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 988.6 | 321.9 | 3.07× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 748.0 | 243.5 | 3.07× faster |
| integer operator.invert | 3 elements, int64 | 366.2 | 119.2 | 3.07× faster |
| array equiv | 1,024 elements | 1,942.6 | 631.7 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 973.5 | 316.5 | 3.08× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,603.1 | 2,470.4 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,103.2 | 358.3 | 3.08× faster |
| operator.xor | 3 elements | 418.6 | 135.9 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,208.7 | 4,938.5 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 975.2 | 316.5 | 3.08× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,290.8 | 4,958.6 | 3.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,104.0 | 681.5 | 3.09× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 981,164.6 | 317,799.5 | 3.09× faster |
| bool | scalar 1,024 | 259.5 | 84.1 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.7 | 356.3 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 977.0 | 316.3 | 3.09× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,951.4 | 2,250.1 | 3.09× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,617.8 | 2,464.6 | 3.09× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,065.2 | 991.6 | 3.09× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,335.6 | 29,207.8 | 3.09× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,105.5 | 2,941.9 | 3.10× faster |
| in-place subtract | 1,024 elements | 1,125.0 | 363.0 | 3.10× faster |
| 3D vector component-wise multiplication | pre-existing rows | 431.4 | 139.2 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,245.7 | 401.9 | 3.10× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,113.6 | 2,940.1 | 3.10× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 56,865.2 | 18,342.8 | 3.10× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 66,956,464.8 | 21,562,920.0 | 3.11× faster |
| copy | 3 elements | 443.1 | 142.6 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 995.8 | 319.9 | 3.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 446.7 | 143.5 | 3.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,400.4 | 24,528.2 | 3.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.9 | 399.0 | 3.12× faster |
| ix | 1,024 elements | 1,986.0 | 637.0 | 3.12× faster |
| bool | scalar 3 | 257.9 | 82.7 | 3.12× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 714.5 | 229.0 | 3.12× faster |
| operator.right shift | 3 elements | 423.4 | 135.7 | 3.12× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,804.2 | 2,500.8 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,208.4 | 387.2 | 3.12× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,449.4 | 464.3 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 387.7 | 3.12× faster |
| copy | 1,024 elements | 727.7 | 232.9 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,324.1 | 1,384.1 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 986.9 | 315.8 | 3.12× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,781.9 | 890.0 | 3.13× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.2 | 354.6 | 3.13× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 744.5 | 238.0 | 3.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 434.7 | 138.9 | 3.13× faster |
| 2D vector addition | pre-existing rows | 434.5 | 138.7 | 3.13× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,798.8 | 893.3 | 3.13× faster |
| in-place bitwise and | 1,024 elements | 1,153.0 | 368.0 | 3.13× faster |
| 3D vector addition | pre-existing rows | 436.8 | 139.3 | 3.13× faster |
| 2D vector subtraction | pre-existing rows | 440.0 | 140.3 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 371.1 | 118.3 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,094.8 | 349.0 | 3.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 993.8 | 316.6 | 3.14× faster |
| 2D vector component-wise division | pre-existing rows | 433.6 | 138.1 | 3.14× faster |
| 3D vector component-wise division | pre-existing rows | 434.9 | 138.4 | 3.14× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,700.3 | 46,337.7 | 3.14× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,636.3 | 4,652.5 | 3.15× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,976.2 | 24,468.2 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,995.0 | 1,905.5 | 3.15× faster |
| integer operator.add | 3 elements, int64 | 421.2 | 133.9 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.1 | 1,250.3 | 3.15× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 62,517.6 | 19,845.2 | 3.15× faster |
| integer operator.subtract | 3 elements, int64 | 422.0 | 133.9 | 3.15× faster |
| integer operator.multiply | 3 elements, int64 | 424.3 | 134.6 | 3.15× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,573.1 | 9,061.4 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,001.9 | 317.6 | 3.16× faster |
| trace | 32 × 32 | 1,036.7 | 328.6 | 3.16× faster |
| Arguments: sort axis | 512 × 3, float64 | 29,058.3 | 9,209.2 | 3.16× faster |
| trace | 1 × 3 | 1,012.7 | 320.9 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,115.0 | 353.2 | 3.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,262.5 | 399.9 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,012.2 | 320.4 | 3.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,216.1 | 1,967.3 | 3.16× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,573.5 | 19,795.0 | 3.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 424.5 | 134.2 | 3.16× faster |
| where | 3 elements | 822.2 | 259.7 | 3.17× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,634.8 | 2,407.2 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.9 | 396.7 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,010.2 | 317.5 | 3.18× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,829.0 | 4,346.3 | 3.18× faster |
| in-place add | 1,024 elements | 1,152.0 | 362.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,936.8 | 1,235.5 | 3.19× faster |
| matmul | 1,024 elements | 918.1 | 288.0 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,168.9 | 366.6 | 3.19× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,113.9 | 20,716.9 | 3.19× faster |
| operator.left shift | 3 elements | 432.0 | 135.3 | 3.19× faster |
| greater equal | 3 elements | 425.3 | 133.2 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,960.5 | 1,240.0 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 395,493.7 | 123,737.3 | 3.20× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,539.6 | 1,107.0 | 3.20× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,560.2 | 1,113.4 | 3.20× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,649.5 | 2,704.4 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 613.2 | 191.7 | 3.20× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,929.4 | 4,348.3 | 3.20× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,916.1 | 2,158.9 | 3.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 395,865.3 | 123,351.3 | 3.21× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,175.1 | 987.4 | 3.22× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,700.3 | 838.4 | 3.22× faster |
| argwhere | 1,024 elements | 5,228.2 | 1,622.9 | 3.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,181.9 | 366.6 | 3.22× faster |
| in-place bitwise xor | 1,024 elements | 1,146.5 | 355.5 | 3.23× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,629.8 | 3,605.1 | 3.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 356.3 | 3.23× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,814.7 | 2,419.6 | 3.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,199.5 | 1,919.0 | 3.23× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 14,054.9 | 4,342.0 | 3.24× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 738.5 | 228.0 | 3.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,438.6 | 1,678.0 | 3.24× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,962.3 | 4,304.7 | 3.24× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,745.4 | 4,237.0 | 3.24× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,273.9 | 58,014.4 | 3.25× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 407,100.8 | 125,428.5 | 3.25× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 593,121.4 | 182,569.6 | 3.25× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,854,608.0 | 570,529.0 | 3.25× faster |
| rollaxis | 1 × 3 | 666.7 | 205.1 | 3.25× faster |
| Contour: assign row | 40 × 2, float64 | 281.6 | 86.6 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 984.6 | 302.7 | 3.25× faster |
| 2D vector negation | pre-existing rows | 389.5 | 119.6 | 3.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,155.0 | 1,582.0 | 3.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 572,016.2 | 175,488.0 | 3.26× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,846,713.8 | 566,441.0 | 3.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 605,306.0 | 185,600.4 | 3.26× faster |
| Arguments: diag offset | 512 × 3, float64 | 914.9 | 280.5 | 3.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,112.7 | 954.2 | 3.26× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,026.2 | 2,153.5 | 3.26× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,370.0 | 419.9 | 3.26× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 368,619.8 | 112,960.4 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 979.2 | 300.0 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,357.0 | 415.7 | 3.26× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 759,233.8 | 232,467.4 | 3.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,128.4 | 345.5 | 3.27× faster |
| diag | 32 elements | 1,399.7 | 428.4 | 3.27× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,900.8 | 581.7 | 3.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.9 | 352.1 | 3.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 619.4 | 189.5 | 3.27× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 580,325.8 | 177,528.8 | 3.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,080.6 | 330.3 | 3.27× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,173.8 | 358.6 | 3.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,546.1 | 1,692.5 | 3.28× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,927.1 | 10,043.8 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 984.7 | 300.2 | 3.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,766.6 | 842.8 | 3.28× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,915.9 | 4,238.1 | 3.28× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,798.2 | 547.5 | 3.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 40,176.9 | 12,230.6 | 3.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 40,086.0 | 12,193.0 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,699.6 | 1,125.0 | 3.29× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,020.3 | 10,039.9 | 3.29× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,490.0 | 57,285.3 | 3.29× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,751.5 | 2,657.9 | 3.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 392.5 | 3.30× faster |
| vstack | 1,024 elements | 2,333.3 | 708.0 | 3.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,144.2 | 347.1 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.7 | 391.9 | 3.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,911.0 | 15,140.3 | 3.30× faster |
| cumsum | 1,024 elements | 3,906.5 | 1,184.7 | 3.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,495.0 | 41,369.0 | 3.30× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,848.3 | 560.1 | 3.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 645.7 | 195.6 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,794.5 | 6,898.4 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,178.1 | 356.4 | 3.31× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,786.4 | 129,014.8 | 3.31× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,842.6 | 57,081.1 | 3.31× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,115.8 | 2,452.8 | 3.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,823.7 | 61,561.7 | 3.31× faster |
| Output reuse: maximum | 8 × 3, float64 | 624.1 | 188.5 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,940.5 | 1,491.6 | 3.31× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,697.3 | 814.1 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,284.0 | 1,292.9 | 3.31× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,033.9 | 4,234.3 | 3.31× faster |
| flatnonzero | 3 elements | 958.1 | 289.1 | 3.31× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,111.3 | 2,446.4 | 3.32× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,532.8 | 763.7 | 3.32× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,705.5 | 815.4 | 3.32× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,547.4 | 767.7 | 3.32× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,603.1 | 784.5 | 3.32× faster |
| Output reuse: any | 512 × 3, float64 | 7,631.6 | 2,299.7 | 3.32× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 38,916.5 | 11,721.6 | 3.32× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 38,931.5 | 11,720.7 | 3.32× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,898.2 | 1,173.1 | 3.32× faster |
| hstack | 1,024 elements | 1,991.5 | 599.2 | 3.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,556.0 | 1,970.9 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.3 | 110.9 | 3.33× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,628.1 | 789.3 | 3.33× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,926.3 | 4,182.4 | 3.33× faster |
| ix | 3 elements | 2,005.1 | 602.1 | 3.33× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 38,975.8 | 11,702.1 | 3.33× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,610.0 | 783.6 | 3.33× faster |
| integer operator.not equal | 3 elements, int64 | 424.2 | 127.3 | 3.33× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 759.5 | 228.0 | 3.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,702.5 | 61,128.0 | 3.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 673,893.4 | 202,179.8 | 3.33× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 39,051.7 | 11,713.5 | 3.33× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,821.8 | 846.3 | 3.33× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,613.6 | 783.6 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,977.2 | 1,491.6 | 3.34× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,167.1 | 349.7 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 5,006.6 | 1,499.6 | 3.34× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,914.9 | 1,172.6 | 3.34× faster |
| in-place bitwise or | 1,024 elements | 1,122.0 | 336.0 | 3.34× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 392,573.0 | 117,535.3 | 3.34× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,510.5 | 1,350.2 | 3.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,411.0 | 1,619.7 | 3.34× faster |
| Arguments: diag offset | 8 × 3, float64 | 906.1 | 271.1 | 3.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,104.6 | 330.4 | 3.34× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,768.0 | 60,926.3 | 3.34× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,837.9 | 60,935.2 | 3.35× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,678.9 | 60,878.3 | 3.35× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 461,013.2 | 137,786.1 | 3.35× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 577,856.0 | 172,692.6 | 3.35× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,422.7 | 425.2 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.5 | 1,539.0 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 599.9 | 179.2 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,043.3 | 1,506.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,615.3 | 1,079.9 | 3.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,388.6 | 5,487.4 | 3.35× faster |
| rollaxis | 16 × 64 | 667.3 | 199.1 | 3.35× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 39,218.5 | 11,700.9 | 3.35× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,902.6 | 567.5 | 3.35× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 393,344.6 | 117,310.3 | 3.35× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,946.9 | 2,070.3 | 3.36× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,192.6 | 2,142.7 | 3.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,087.5 | 323.9 | 3.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,316.0 | 2,476.0 | 3.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,196.9 | 356.0 | 3.36× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,532.6 | 1,049.6 | 3.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,092.0 | 324.4 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,052.9 | 1,500.5 | 3.37× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,039,254.4 | 1,199,391.6 | 3.37× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 137,364.0 | 40,764.3 | 3.37× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,251.8 | 11,644.2 | 3.37× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,568.6 | 761.8 | 3.37× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,123.0 | 1,221.7 | 3.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.9 | 353.0 | 3.38× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 39,564.9 | 11,713.9 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,194.0 | 1,537.5 | 3.38× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,774.6 | 60,319.2 | 3.38× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,690.9 | 60,290.6 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,572.5 | 2,537.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,239.7 | 366.8 | 3.38× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,511.4 | 1,038.6 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 622,682.0 | 184,168.0 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,175.6 | 347.7 | 3.38× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,919.4 | 1,159.1 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,236.9 | 365.7 | 3.38× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.3 | 363.5 | 3.38× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 365,915.8 | 108,171.6 | 3.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 146,861.0 | 43,355.0 | 3.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,134.9 | 11,548.6 | 3.39× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 137,501.7 | 40,571.0 | 3.39× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,852.4 | 11,454.2 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,087.8 | 1,499.9 | 3.39× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,589.4 | 763.3 | 3.39× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,349.2 | 1,870.7 | 3.39× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,146.3 | 2,399.9 | 3.39× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,895.0 | 40,324.3 | 3.39× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,951.2 | 574.4 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,125.3 | 1,508.1 | 3.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,894.9 | 1,145.9 | 3.40× faster |
| 3D vector negation | pre-existing rows | 407.2 | 119.7 | 3.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,899.4 | 1,145.3 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,293.0 | 1,554.5 | 3.40× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,872.3 | 549.6 | 3.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,183.5 | 1,227.0 | 3.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,684.6 | 1,080.5 | 3.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,089.5 | 1,492.1 | 3.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.7 | 322.6 | 3.41× faster |
| broadcast arrays | 3 elements | 1,214.7 | 356.0 | 3.41× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,997.4 | 11,428.0 | 3.41× faster |
| interp.unordered | 1,024 elements | 61,589.4 | 18,042.3 | 3.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,297.0 | 1,551.2 | 3.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,121.6 | 1,499.5 | 3.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,365.8 | 2,156.1 | 3.42× faster |
| Output reuse: divide | 8 × 3, float64 | 600.4 | 175.7 | 3.42× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,097.8 | 321.1 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,598.8 | 3,684.2 | 3.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,244.0 | 363.8 | 3.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,198.8 | 1,520.0 | 3.42× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,126.1 | 60,229.2 | 3.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,194.5 | 1,225.5 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,733.7 | 2,258.8 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,592.3 | 3,677.6 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,746.9 | 2,260.4 | 3.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.1 | 352.8 | 3.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,157.2 | 1,503.6 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,050.8 | 1,180.7 | 3.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,345.6 | 2,140.4 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,050.2 | 1,179.6 | 3.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,292.7 | 14,646.0 | 3.43× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 378,646.2 | 110,075.4 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,944.3 | 14,517.3 | 3.44× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,957.3 | 42,409.0 | 3.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,159.6 | 1,498.9 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,370.3 | 14,632.3 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,992.5 | 1,159.0 | 3.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,037.6 | 11,621.4 | 3.45× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,657.5 | 3,673.1 | 3.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,008.3 | 14,509.3 | 3.45× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,548.1 | 9,440.3 | 3.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,821.6 | 102,616.7 | 3.45× faster |
| Arguments: full like array fill | 8 × 3, float64 | 850.7 | 246.6 | 3.45× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,148.1 | 102,007.1 | 3.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,456.0 | 2,159.4 | 3.45× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,146.1 | 331.8 | 3.45× faster |
| broadcast arrays | 1,024 elements | 1,234.6 | 357.3 | 3.46× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 743.0 | 215.0 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,041.3 | 14,478.0 | 3.46× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,078.0 | 18,248.0 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,775.7 | 3,693.9 | 3.46× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,518.5 | 101,883.0 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,698.4 | 2,224.6 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,419.3 | 26,112.0 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,462.9 | 2,155.0 | 3.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 639.0 | 184.5 | 3.46× faster |
| integer operator.equal | 3 elements, int64 | 438.2 | 126.5 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,654.7 | 3,651.4 | 3.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,185.3 | 14,479.3 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 13,090.9 | 3,776.0 | 3.47× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,340.0 | 2,117.1 | 3.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,186.3 | 14,470.7 | 3.47× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,997.2 | 16,432.2 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,117.5 | 1,187.0 | 3.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,152.2 | 332.0 | 3.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,387.9 | 1,552.5 | 3.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 612.6 | 176.4 | 3.47× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,103.6 | 11,546.6 | 3.47× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,836,181.8 | 1,391,055.0 | 3.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,610.3 | 42,155.7 | 3.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 613.0 | 176.2 | 3.48× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,339,249.4 | 672,085.2 | 3.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 661.9 | 190.0 | 3.48× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,191,736.4 | 1,203,239.0 | 3.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,723.5 | 3,648.3 | 3.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,522.6 | 2,156.6 | 3.49× faster |
| integer operator.greater equal | 3 elements, int64 | 443.8 | 127.2 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,727.3 | 26,004.3 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,791.3 | 26,020.7 | 3.49× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,531.1 | 9,322.2 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,106.0 | 26,100.3 | 3.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,336,595.4 | 669,147.4 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,327.3 | 26,149.0 | 3.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,513.2 | 2,149.9 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,448.3 | 25,877.3 | 3.50× faster |
| integer operator.less equal | 3 elements, int64 | 444.9 | 127.2 | 3.50× faster |
| Output reuse: add | 8 × 3, float64 | 615.5 | 175.8 | 3.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,786.3 | 509.7 | 3.50× faster |
| diag | 3 elements | 1,112.2 | 317.3 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,848.3 | 25,915.3 | 3.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 57,670.0 | 16,448.5 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,199.3 | 26,003.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,278.5 | 1,219.5 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,565.6 | 3,581.5 | 3.51× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,552.2 | 1,012.0 | 3.51× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,786.9 | 2,217.6 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 13,050.9 | 3,716.5 | 3.51× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,668.9 | 475.1 | 3.51× faster |
| integer operator.less | 3 elements, int64 | 444.6 | 126.6 | 3.51× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,885,809.4 | 1,390,047.6 | 3.51× faster |
| Contour: column slice add | 40 × 2, float64 | 967.5 | 275.1 | 3.52× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,507.0 | 428.5 | 3.52× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 147,841.3 | 42,026.7 | 3.52× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,691.8 | 765.0 | 3.52× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,501.0 | 710.4 | 3.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,001.8 | 11,359.4 | 3.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,708.0 | 41,654.3 | 3.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,754.7 | 41,665.7 | 3.52× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,442.5 | 11,480.1 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,512.8 | 3,550.3 | 3.52× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,219.8 | 2,047.9 | 3.53× faster |
| full | 1,024 elements | 1,059.1 | 300.3 | 3.53× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,564.9 | 1,010.2 | 3.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,148.8 | 325.5 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,694.5 | 1,046.6 | 3.53× faster |
| Array method: all | 1,024 elements | 1,355.7 | 384.0 | 3.53× faster |
| integer operator.greater | 3 elements, int64 | 447.9 | 126.7 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,118.5 | 1,163.0 | 3.54× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,955.7 | 552.2 | 3.54× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,093.9 | 1,155.8 | 3.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,511.6 | 426.7 | 3.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 147,084.0 | 41,448.7 | 3.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,966.7 | 6,187.0 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,859.5 | 3,620.3 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,565.4 | 1,003.6 | 3.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,847.0 | 5,582.6 | 3.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,662.3 | 41,242.0 | 3.56× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,008.3 | 1,126.9 | 3.56× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,955.5 | 6,171.8 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,631.6 | 3,550.7 | 3.56× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,731.8 | 767.3 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,666.7 | 3,554.7 | 3.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,042,338.6 | 1,414,143.0 | 3.57× faster |
| int64 | scalar 1,024 | 294.8 | 82.7 | 3.57× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,639.8 | 1,861.9 | 3.57× faster |
| intp | scalar 1,024 | 294.6 | 82.6 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,437.3 | 1,524.5 | 3.57× faster |
| Contour: multiply row | 31 × 3, float64 | 1,063.8 | 298.2 | 3.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,276.4 | 357.8 | 3.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,721.1 | 3,564.5 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,928.0 | 8,946.2 | 3.57× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,571.6 | 440.3 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,431.2 | 8,806.2 | 3.57× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,938.7 | 1,943.5 | 3.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,156.0 | 323.8 | 3.57× faster |
| unique: return index | 512 elements | 14,509.4 | 4,063.8 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,552.4 | 8,836.1 | 3.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,684.4 | 3,551.0 | 3.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,766.2 | 2,453.3 | 3.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,810.7 | 2,463.9 | 3.58× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,459.9 | 966.9 | 3.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,835.6 | 5,543.0 | 3.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,158.8 | 323.6 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,428.0 | 1,515.2 | 3.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,699.8 | 6,049.5 | 3.59× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,104.5 | 1,143.9 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,591.9 | 8,800.4 | 3.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,900.2 | 8,885.0 | 3.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,384.5 | 8,740.9 | 3.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,546.1 | 987.6 | 3.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,997.8 | 3,619.3 | 3.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,158.0 | 322.1 | 3.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,929.3 | 5,541.6 | 3.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,456.4 | 8,745.1 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,024.5 | 1,674.2 | 3.60× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,839.9 | 6,069.1 | 3.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,312.9 | 5,643.4 | 3.60× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,820.2 | 783.4 | 3.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,801.5 | 1,332.5 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,242.5 | 1,177.3 | 3.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 19,991.7 | 5,544.9 | 3.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,026.4 | 1,671.3 | 3.61× faster |
| logical and | 1,024 elements | 1,642.2 | 455.3 | 3.61× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,915.5 | 808.3 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,589.7 | 8,755.3 | 3.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,660.6 | 1,845.4 | 3.61× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 297,214.4 | 82,338.2 | 3.61× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 298,394.2 | 82,599.6 | 3.61× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 296,811.8 | 82,152.8 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.2 | 357.6 | 3.61× faster |
| diff | 1,024 elements | 2,453.3 | 678.9 | 3.61× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,082.6 | 2,236.4 | 3.61× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 30,141.7 | 8,334.0 | 3.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,853.9 | 6,316.9 | 3.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,833.1 | 6,307.4 | 3.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,953.1 | 2,196.7 | 3.62× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,204.3 | 8,335.4 | 3.62× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,090.3 | 1,127.8 | 3.63× faster |
| intp | scalar 3 | 293.1 | 80.8 | 3.63× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,540.3 | 699.9 | 3.63× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 389.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,259.0 | 2,275.0 | 3.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,104,884.4 | 1,405,503.6 | 3.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,853.5 | 1,335.0 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,299.0 | 24,832.3 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,272.5 | 1,174.5 | 3.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,134.5 | 2,236.0 | 3.64× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,460.6 | 401.4 | 3.64× faster |
| logical or | 1,024 elements | 1,659.5 | 455.7 | 3.64× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,280.6 | 626.1 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,404.0 | 24,815.3 | 3.64× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,433.2 | 942.4 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,428.0 | 24,819.3 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,963.3 | 24,955.3 | 3.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,976.6 | 1,090.4 | 3.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,716.1 | 2,657.7 | 3.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,720.6 | 142,707.2 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,061.4 | 290.2 | 3.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,832.6 | 142,114.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,947.0 | 1,352.0 | 3.66× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,010.7 | 5,467.1 | 3.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,267.0 | 102,738.0 | 3.66× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,010.2 | 1,367.7 | 3.66× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,822.4 | 770.5 | 3.66× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,857.7 | 779.7 | 3.67× faster |
| Contour: multiply row | 32 × 3, float64 | 1,098.0 | 299.5 | 3.67× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,554.6 | 424.1 | 3.67× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,422.2 | 660.3 | 3.67× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 296,172.4 | 80,678.2 | 3.67× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,060.1 | 1,378.4 | 3.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,071.8 | 2,198.0 | 3.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 522,789.0 | 142,312.6 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,346.5 | 366.1 | 3.68× faster |
| Arguments: interp period | 512 elements | 17,305.4 | 4,702.0 | 3.68× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,970.2 | 19,819.9 | 3.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,346.3 | 5,525.9 | 3.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,523.5 | 142,428.4 | 3.68× faster |
| array equal | 3 elements | 1,276.1 | 346.5 | 3.68× faster |
| Output reuse: all | 512 × 3, float64 | 8,612.3 | 2,337.1 | 3.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,792.3 | 24,624.7 | 3.69× faster |
| logical xor | 1,024 elements | 1,648.8 | 447.1 | 3.69× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,178.0 | 24,449.0 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,777.2 | 2,377.9 | 3.69× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,031.9 | 5,426.4 | 3.69× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 518,621.7 | 140,487.2 | 3.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,805.4 | 1,571.9 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,863.1 | 142,082.2 | 3.69× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 710.9 | 192.2 | 3.70× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,069.2 | 1,369.5 | 3.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 710.1 | 191.8 | 3.70× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,577.0 | 24,462.7 | 3.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,836.3 | 24,521.3 | 3.70× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,197.9 | 54,024.5 | 3.71× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,516.6 | 3,105.2 | 3.71× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,427.9 | 3,617.9 | 3.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,385.0 | 373.0 | 3.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,130.2 | 2,458.5 | 3.71× faster |
| Output reuse: left shift | 8 × 3, int64 | 686.6 | 184.8 | 3.72× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,200.3 | 53,849.8 | 3.72× faster |
| eye | 2 × 2 | 1,039.0 | 279.4 | 3.72× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 595,395.6 | 159,995.4 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,036.5 | 1,352.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 865.5 | 232.2 | 3.73× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 74,022.1 | 19,858.0 | 3.73× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,773.9 | 744.0 | 3.73× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 528,114.1 | 141,532.5 | 3.73× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,565.4 | 3,097.4 | 3.73× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,654,179.0 | 978,637.7 | 3.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 523,342.0 | 140,070.0 | 3.74× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,906.2 | 1,846.0 | 3.74× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,526.6 | 6,283.3 | 3.74× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,832,911.8 | 489,364.6 | 3.75× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,810.6 | 1,550.7 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,383.0 | 1,169.6 | 3.75× faster |
| repeat | 1,024 elements | 2,943.5 | 785.3 | 3.75× faster |
| Arguments: full dtype | 8 × 3, int64 | 924.0 | 246.4 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 716.4 | 190.9 | 3.75× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,838,745.6 | 489,946.2 | 3.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,557.1 | 946.9 | 3.76× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,819.6 | 750.1 | 3.76× faster |
| ones | 1,024 elements | 1,093.8 | 290.9 | 3.76× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 958,307.6 | 254,631.0 | 3.76× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,809.3 | 746.3 | 3.76× faster |
| Contour: multiply row | 36 × 2, float64 | 1,100.3 | 292.0 | 3.77× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 22,996.0 | 6,097.6 | 3.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,582.1 | 1,479.8 | 3.77× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,823.3 | 748.4 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,907.7 | 1,564.6 | 3.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,990.9 | 2,115.8 | 3.78× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,911.0 | 770.7 | 3.78× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,074.5 | 2,134.3 | 3.78× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,835.4 | 749.4 | 3.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 725.6 | 191.7 | 3.78× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,777.0 | 733.7 | 3.79× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 382,862.2 | 101,123.2 | 3.79× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,197.4 | 1,636.8 | 3.79× faster |
| int64 | scalar 3 | 311.0 | 82.1 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 875.6 | 231.1 | 3.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,968.6 | 1,574.5 | 3.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,372.7 | 8,274.4 | 3.79× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 726.8 | 191.7 | 3.79× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,082.4 | 285.3 | 3.79× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,013.5 | 1,057.2 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,615.6 | 951.8 | 3.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,254.6 | 1,120.0 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,244.1 | 8,223.3 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,756.4 | 988.1 | 3.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,444.7 | 3,536.5 | 3.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,786.6 | 8,359.6 | 3.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,383.6 | 8,249.9 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,033.7 | 271.7 | 3.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 729.5 | 191.7 | 3.80× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,463.0 | 646.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,408.5 | 8,237.6 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,861.3 | 8,354.7 | 3.81× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 562,821.8 | 147,558.4 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 892.8 | 234.0 | 3.82× faster |
| Contour: multiply row | 48 × 2, float64 | 1,152.6 | 302.1 | 3.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,440.1 | 8,238.4 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,023.8 | 268.3 | 3.82× faster |
| Output reuse: right shift | 8 × 3, int64 | 684.9 | 179.4 | 3.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,768.3 | 1,772.3 | 3.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,594.3 | 8,269.9 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,027.6 | 268.9 | 3.82× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,572.8 | 51,423.9 | 3.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,771.5 | 1,770.6 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 899.4 | 235.0 | 3.83× faster |
| Contour: multiply row | 40 × 2, float64 | 1,119.0 | 292.4 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,040.4 | 271.8 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,265.0 | 1,114.0 | 3.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,539.2 | 10,059.3 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,572.6 | 3,541.9 | 3.83× faster |
| Contour: multiply row | 47 × 2, float64 | 1,153.1 | 300.6 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 898.1 | 234.0 | 3.84× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,770.8 | 721.4 | 3.84× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,440.4 | 15,734.2 | 3.84× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,856.9 | 743.6 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 898.4 | 233.8 | 3.84× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,499.2 | 650.2 | 3.84× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,649.9 | 949.3 | 3.84× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,497.8 | 8,452.1 | 3.84× faster |
| vecdot | 3 elements | 757.8 | 197.1 | 3.85× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,796.2 | 726.5 | 3.85× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,787.6 | 10,075.1 | 3.85× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,877.3 | 3,602.1 | 3.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,074.0 | 6,507.5 | 3.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,412.5 | 6,593.0 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,524.8 | 2,470.6 | 3.86× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 828.9 | 214.9 | 3.86× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,805.0 | 726.5 | 3.86× faster |
| argmax | 3 elements | 952.9 | 246.8 | 3.86× faster |
| mean: empty rows | 10,000 elements | 13,776.9 | 3,566.7 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 895.9 | 231.8 | 3.86× faster |
| Output reuse: equal | 8 × 3, float64 | 627.4 | 162.3 | 3.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 626.7 | 162.1 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,031.6 | 266.7 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,322.0 | 1,115.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 911.4 | 235.1 | 3.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,085.8 | 537.8 | 3.88× faster |
| 2D vector cross product | pre-existing rows | 470.6 | 121.3 | 3.88× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 94,927.5 | 24,469.3 | 3.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,567.6 | 69,990.9 | 3.88× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,818.3 | 725.8 | 3.88× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 94,561.0 | 24,334.7 | 3.89× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,119.3 | 287.9 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 925.2 | 237.9 | 3.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,483.6 | 895.7 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,657.9 | 1,454.4 | 3.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,857.7 | 1,762.7 | 3.89× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,887.0 | 69,883.2 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,037.6 | 266.7 | 3.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,335.7 | 15,754.9 | 3.89× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,404.2 | 69,675.6 | 3.90× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,452.9 | 69,630.5 | 3.90× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,711.1 | 69,640.2 | 3.90× faster |
| Output reuse: greater | 8 × 3, float64 | 627.4 | 160.8 | 3.90× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,988.3 | 69,690.5 | 3.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,414.1 | 874.7 | 3.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,790.0 | 6,606.0 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,036.8 | 265.4 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 905.9 | 231.7 | 3.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 929.2 | 237.5 | 3.91× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,613.5 | 15,997.0 | 3.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,721.8 | 950.6 | 3.91× faster |
| Output reuse: less | 8 × 3, float64 | 625.3 | 159.7 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,268.0 | 1,345.0 | 3.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 627.4 | 160.1 | 3.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,566.1 | 399.3 | 3.92× faster |
| eye | 32 × 32 | 1,544.9 | 393.9 | 3.92× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,848.3 | 726.2 | 3.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 684.2 | 174.4 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 930.8 | 237.3 | 3.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 685.7 | 174.6 | 3.93× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,619.7 | 2,954.5 | 3.93× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,515.7 | 893.6 | 3.93× faster |
| full like | 1,024 elements | 1,237.5 | 314.5 | 3.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 684.2 | 173.9 | 3.94× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,977.0 | 15,994.1 | 3.94× faster |
| argmin | 3 elements | 963.2 | 244.6 | 3.94× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,397.4 | 1,116.2 | 3.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 629.2 | 159.7 | 3.94× faster |
| diff | 3 elements | 1,744.4 | 442.4 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,258.0 | 1,078.5 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,053.6 | 266.9 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 928.0 | 235.0 | 3.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,790.2 | 11,334.0 | 3.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,746.5 | 6,515.0 | 3.95× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,790.5 | 5,763.3 | 3.95× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,030.2 | 1,269.8 | 3.96× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,032.6 | 1,270.2 | 3.96× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,359.4 | 118,000.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,118.5 | 281.7 | 3.97× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 374,897.5 | 94,227.7 | 3.98× faster |
| Array protocol: iter | 3 int64 elements | 530.1 | 133.2 | 3.98× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,284.8 | 5,095.1 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,720.5 | 2,943.0 | 3.98× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,005.0 | 1,256.4 | 3.98× faster |
| Arguments: ones dtype | 8 × 3, int64 | 888.5 | 223.0 | 3.98× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,496.9 | 3,387.1 | 3.98× faster |
| distance | 1,024 elements | 2,541.5 | 637.1 | 3.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 936.2 | 234.6 | 3.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,976.8 | 117,715.2 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,331.2 | 82,310.0 | 4.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,539.7 | 82,083.0 | 4.00× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,559,380.0 | 889,212.0 | 4.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,513.2 | 82,296.8 | 4.00× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,669.3 | 82,085.9 | 4.00× faster |
| stack | 1,024 elements | 2,629.5 | 656.5 | 4.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,065.3 | 514.2 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 892.9 | 222.3 | 4.02× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,678.3 | 3,403.9 | 4.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,437.5 | 1,352.5 | 4.02× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 472,527.4 | 117,461.6 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,169.9 | 290.7 | 4.02× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,030.6 | 1,747.0 | 4.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 467,971.4 | 116,273.6 | 4.02× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,330.9 | 1,571.9 | 4.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,981.5 | 5,455.0 | 4.03× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,687.5 | 5,364.1 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,031.4 | 255.1 | 4.04× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,389.1 | 8,009.5 | 4.04× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,355.8 | 7,993.9 | 4.05× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 611,668.8 | 151,117.0 | 4.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,884.5 | 5,404.5 | 4.05× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,931.8 | 1,956.8 | 4.05× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,242.9 | 3,018.2 | 4.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,983.5 | 1,965.0 | 4.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,487.5 | 5,533.5 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,147.5 | 282.2 | 4.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,238.4 | 304.4 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,182.8 | 290.6 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,986.3 | 94,012.9 | 4.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,588.0 | 1,125.0 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.7 | 269.9 | 4.08× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,725.6 | 913.1 | 4.08× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,303.3 | 117,844.7 | 4.08× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,888.3 | 951.8 | 4.09× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,441.5 | 842.1 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,058.9 | 259.0 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,431.8 | 1,572.3 | 4.09× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,004.8 | 2,445.6 | 4.09× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,424.9 | 592.4 | 4.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,919,899.0 | 957,481.8 | 4.09× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,032.9 | 41,259.7 | 4.10× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 195,307.1 | 47,664.8 | 4.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.7 | 942.6 | 4.10× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,581.0 | 41,311.9 | 4.10× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,676.6 | 75,651.0 | 4.11× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,604.7 | 876.7 | 4.11× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 317,742.6 | 77,233.6 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,151.6 | 279.7 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,236.3 | 300.3 | 4.12× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,613.8 | 1,363.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,275.0 | 5,405.5 | 4.12× faster |
| repeat | 3 elements | 872.2 | 211.6 | 4.12× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 478,659.8 | 116,081.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,202.0 | 1,743.0 | 4.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,726.1 | 1,385.3 | 4.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,446.5 | 833.3 | 4.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,755.2 | 1,391.4 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,157.0 | 279.6 | 4.14× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 170,435.5 | 41,162.7 | 4.14× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 196,702.6 | 47,485.2 | 4.14× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,022.1 | 3,384.1 | 4.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,448.2 | 832.0 | 4.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,069.1 | 3,394.3 | 4.14× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,332.0 | 321.1 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 936.6 | 225.8 | 4.15× faster |
| linalg.norm | 1,024 elements | 1,218.5 | 293.5 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,170.9 | 281.9 | 4.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,245.9 | 299.8 | 4.16× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,739.5 | 1,139.5 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,591.6 | 622.3 | 4.16× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,370.9 | 2,248.8 | 4.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 470,607.8 | 112,873.2 | 4.17× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,825.4 | 74,423.4 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,707.4 | 884.4 | 4.19× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,628.8 | 1,342.6 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,235.5 | 294.6 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,334.5 | 1,987.5 | 4.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 581,398.8 | 138,604.2 | 4.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,233.0 | 532.1 | 4.20× faster |
| ones like | 1,024 elements | 1,393.3 | 332.0 | 4.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,181.2 | 519.4 | 4.20× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,612.8 | 3,717.8 | 4.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,402.5 | 1,762.0 | 4.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 663,571.4 | 157,770.6 | 4.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,517.1 | 836.1 | 4.21× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,741.5 | 1,838.6 | 4.21× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,717.9 | 882.6 | 4.21× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,105.7 | 974.3 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,247.9 | 296.1 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,248.2 | 295.9 | 4.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,712.2 | 1,115.7 | 4.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,013.9 | 476.4 | 4.23× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 312,466.0 | 73,847.4 | 4.23× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,557.1 | 7,221.2 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,836.0 | 905.6 | 4.24× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,056.7 | 1,901.5 | 4.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,728.4 | 1,114.1 | 4.24× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,122.9 | 2,149.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,275.5 | 1,242.0 | 4.25× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,169.5 | 745.5 | 4.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,192.3 | 515.7 | 4.25× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,110.5 | 1,435.9 | 4.26× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,149.9 | 505.1 | 4.26× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 402,156.6 | 94,416.0 | 4.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,719.8 | 1,108.0 | 4.26× faster |
| array equiv | 3 elements | 1,516.9 | 355.8 | 4.26× faster |
| Array method: sum | 3 elements | 563.4 | 132.1 | 4.26× faster |
| isneginf | 1,024 elements | 1,830.5 | 429.1 | 4.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,221.0 | 1,223.5 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,370.0 | 1,258.0 | 4.27× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,779.8 | 1,821.5 | 4.27× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,229.4 | 1,458.4 | 4.27× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,835.0 | 4,408.5 | 4.27× faster |
| argsort | 3 elements, non-monotonic | 1,193.5 | 278.9 | 4.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,920,534.0 | 448,623.8 | 4.28× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,838.7 | 112,464.1 | 4.28× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,424.3 | 7,793.5 | 4.29× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,000.5 | 1,631.0 | 4.29× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,899.0 | 1,840.2 | 4.29× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,659.5 | 386.5 | 4.29× faster |
| Array method: min | 3 elements | 566.3 | 131.8 | 4.30× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,071.5 | 945.8 | 4.30× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,445.5 | 335.5 | 4.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,826.0 | 2,048.0 | 4.31× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,000.8 | 1,622.7 | 4.31× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,023.5 | 1,395.3 | 4.32× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 405,533.4 | 93,816.1 | 4.32× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,084.3 | 3,025.9 | 4.32× faster |
| column stack | 3 elements | 1,630.4 | 376.8 | 4.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,773.5 | 1,334.0 | 4.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,392.0 | 321.5 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 995.3 | 229.6 | 4.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,771.0 | 1,792.5 | 4.34× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,843.7 | 1,806.1 | 4.34× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,412.5 | 325.0 | 4.35× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,405.0 | 323.0 | 4.35× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,105.2 | 3,007.4 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,150.0 | 952.0 | 4.36× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,975.6 | 5,496.5 | 4.36× faster |
| Array method: max | 3 elements | 567.4 | 130.1 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,126.5 | 945.5 | 4.36× faster |
| coplanar: integer points | 10,000 elements | 123,952.7 | 28,394.7 | 4.37× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,905.0 | 1,808.0 | 4.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.2 | 841.6 | 4.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,084.0 | 933.0 | 4.38× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,336.9 | 1,446.8 | 4.38× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,923.6 | 1,803.6 | 4.39× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,762.8 | 1,766.9 | 4.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,876.6 | 1,109.7 | 4.39× faster |
| Arguments: index range | 512 × 3, float64 | 29,567.8 | 6,727.5 | 4.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,804.1 | 1,092.9 | 4.40× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,604.2 | 364.7 | 4.40× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,132.0 | 257.2 | 4.40× faster |
| in-place mod | 3 elements | 867.0 | 197.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,414.0 | 1,230.0 | 4.40× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,944.6 | 1,803.8 | 4.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,174.5 | 2,079.5 | 4.41× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,611.2 | 364.8 | 4.42× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,280.2 | 10,922.6 | 4.42× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,458.2 | 2,818.1 | 4.42× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,599.7 | 361.7 | 4.42× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,995.4 | 1,804.7 | 4.43× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,219.3 | 9,735.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,758.5 | 845.7 | 4.44× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,473.2 | 780.5 | 4.45× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,575.2 | 353.9 | 4.45× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,211.5 | 719.4 | 4.46× faster |
| full | 3 elements | 712.8 | 159.5 | 4.47× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,235.2 | 71,400.8 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 7,194.8 | 1,607.2 | 4.48× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,593.3 | 355.9 | 4.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,025.7 | 1,122.0 | 4.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,849.0 | 1,303.5 | 4.49× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,060.2 | 1,349.9 | 4.49× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,993.8 | 1,334.7 | 4.49× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,046.8 | 36,074.7 | 4.49× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 320,411.6 | 71,300.4 | 4.49× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,897.9 | 1,756.0 | 4.50× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,848.4 | 1,742.7 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,818.8 | 847.7 | 4.50× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,994.0 | 1,329.8 | 4.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,408.2 | 2,969.7 | 4.51× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,501.0 | 77,387.6 | 4.52× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,634.5 | 361.3 | 4.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,348.9 | 518.8 | 4.53× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,811.6 | 77,248.5 | 4.53× faster |
| Output reuse: round | 8 × 3, float64 | 972.4 | 214.7 | 4.53× faster |
| moveaxis | 16 × 64 | 2,174.9 | 479.5 | 4.54× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,000.8 | 1,322.9 | 4.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,325.5 | 952.5 | 4.54× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,279.3 | 4,231.7 | 4.56× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,798.3 | 1,272.2 | 4.56× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,868.6 | 409.9 | 4.56× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,423.0 | 312.0 | 4.56× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 729,624.8 | 159,885.4 | 4.56× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,217.2 | 923.9 | 4.56× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,787.0 | 76,760.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,860.5 | 1,061.5 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,913.8 | 1,073.0 | 4.58× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,492,036.6 | 979,771.0 | 4.58× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,115.9 | 1,333.1 | 4.59× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,137.3 | 683.6 | 4.59× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,775.5 | 76,407.2 | 4.59× faster |
| ptp | 3 elements | 2,073.5 | 450.9 | 4.60× faster |
| linspace: dtype=int64 | 512 samples | 7,315.1 | 1,587.2 | 4.61× faster |
| moveaxis | 1 × 3 | 2,226.0 | 482.2 | 4.62× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,530.2 | 4,228.6 | 4.62× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,817.6 | 1,258.7 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 6,872.6 | 1,484.4 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,937.5 | 850.0 | 4.63× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,811.7 | 1,467.5 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 722.8 | 155.5 | 4.65× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 217,009.8 | 46,689.0 | 4.65× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,101.6 | 1,742.6 | 4.65× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 914,262.8 | 196,582.0 | 4.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,940.5 | 1,061.6 | 4.65× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,531,322.8 | 973,387.8 | 4.66× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 192,786.8 | 41,410.4 | 4.66× faster |
| amax | 1,024 elements | 1,639.5 | 352.1 | 4.66× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,829.5 | 392.7 | 4.66× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,939.6 | 844.7 | 4.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,541.0 | 1,185.0 | 4.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,992.7 | 425.9 | 4.68× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,893.3 | 403.9 | 4.69× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,644.8 | 2,908.5 | 4.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,512.1 | 322.2 | 4.69× faster |
| take | 3 elements | 919.3 | 195.8 | 4.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 724.4 | 154.1 | 4.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,618.1 | 768.6 | 4.71× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,012.5 | 215.1 | 4.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,258.7 | 903.6 | 4.71× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,985.5 | 845.1 | 4.72× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,439.5 | 305.0 | 4.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,361.1 | 923.6 | 4.72× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,420.6 | 6,645.8 | 4.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,704.5 | 1,205.5 | 4.73× faster |
| identity | 32 × 32 | 2,039.3 | 430.7 | 4.74× faster |
| in-place right shift | 3 elements | 862.0 | 182.0 | 4.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 5,006.9 | 1,056.4 | 4.74× faster |
| in-place bitwise or | 3 elements | 857.0 | 180.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,796.1 | 1,220.5 | 4.75× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,241.3 | 681.4 | 4.76× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,038.2 | 2,947.7 | 4.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,687.1 | 5,809.6 | 4.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,335.2 | 490.0 | 4.77× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,450.9 | 7,435.9 | 4.77× faster |
| amin | 1,024 elements | 1,678.2 | 351.8 | 4.77× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,234.0 | 1,095.5 | 4.78× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,828.3 | 800.8 | 4.78× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,422.9 | 1,341.6 | 4.79× faster |
| random.randint | 1,024 elements | 11,591.8 | 2,420.5 | 4.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,846.5 | 2,679.5 | 4.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,817,631.2 | 587,557.2 | 4.80× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,825.5 | 1,213.7 | 4.80× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,019.6 | 212.4 | 4.80× faster |
| unravel index | 1,024 elements | 15,521.1 | 3,230.8 | 4.80× faster |
| 2D vector addition | existing row, tuple as left operand | 741.4 | 154.3 | 4.80× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,610.0 | 334.7 | 4.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,121.0 | 856.0 | 4.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,971.0 | 1,032.5 | 4.81× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,464,490.4 | 511,343.4 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 744.0 | 154.3 | 4.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,291.6 | 1,097.2 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 727.2 | 150.7 | 4.83× faster |
| 3D vector addition | existing row, tuple as left operand | 762.7 | 158.0 | 4.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,037.9 | 1,250.4 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 737.1 | 152.6 | 4.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,779,552.8 | 1,194,822.8 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 739.7 | 152.9 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 760.1 | 157.0 | 4.84× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,598.0 | 9,001.5 | 4.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,996.8 | 1,031.4 | 4.84× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,798,115.0 | 1,196,311.6 | 4.85× faster |
| identity | 2 × 2 | 1,490.5 | 307.5 | 4.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,987.4 | 1,028.4 | 4.85× faster |
| 2D vector addition | existing row, tuple as right operand | 740.7 | 152.7 | 4.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,697.2 | 1,996.5 | 4.86× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,708.8 | 1,174.6 | 4.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 753.4 | 155.0 | 4.86× faster |
| 3D vector addition | existing row, tuple as right operand | 756.5 | 155.5 | 4.87× faster |
| inner | 3 elements | 779.4 | 160.1 | 4.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,689.5 | 2,399.7 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 773.8 | 158.8 | 4.87× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,496.0 | 717.0 | 4.88× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,964.9 | 402.8 | 4.88× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,546.3 | 4,416.8 | 4.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,342.9 | 1,094.6 | 4.88× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,053.1 | 1,240.1 | 4.88× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,717.8 | 1,171.2 | 4.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,077.7 | 1,039.8 | 4.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,868.3 | 2,834.8 | 4.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,565.0 | 728.7 | 4.89× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,279.5 | 465.8 | 4.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,877.5 | 792.0 | 4.90× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,953.8 | 398.8 | 4.90× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,281.1 | 465.1 | 4.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,828.0 | 780.5 | 4.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,528.1 | 515.4 | 4.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,346.8 | 478.4 | 4.91× faster |
| Array protocol: repr | 1,024 int64 elements | 31,926.2 | 6,507.3 | 4.91× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,983.2 | 404.2 | 4.91× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,266.4 | 1,684.0 | 4.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,697.6 | 2,380.5 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 773.7 | 157.4 | 4.91× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 930,029.4 | 189,177.6 | 4.92× faster |
| unique: return counts | 512 elements | 13,163.5 | 2,675.5 | 4.92× faster |
| full like | 3 elements | 890.1 | 180.9 | 4.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,058.6 | 1,027.6 | 4.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,896.2 | 385.1 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,334.2 | 474.0 | 4.92× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,694.9 | 34,033.7 | 4.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,116.4 | 1,036.3 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 758.0 | 153.4 | 4.94× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,312.1 | 1,682.4 | 4.94× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,397.7 | 687.7 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 707,514.8 | 143,166.0 | 4.94× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,730.4 | 4,397.0 | 4.94× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,352.8 | 8,769.9 | 4.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,009.3 | 406.3 | 4.95× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,120,828.0 | 428,851.4 | 4.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,817,550.0 | 569,320.4 | 4.95× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,356.2 | 8,760.5 | 4.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,952.5 | 39,589.6 | 4.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,526.8 | 711.9 | 4.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,118.5 | 1,032.6 | 4.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,605.9 | 1,330.4 | 4.97× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,890.4 | 6,817.9 | 4.97× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 944,088.4 | 189,845.8 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 774.7 | 155.7 | 4.97× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,354.6 | 8,706.6 | 4.98× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 42,081.1 | 8,438.0 | 4.99× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,206.0 | 8,662.4 | 4.99× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,951.0 | 1,592.2 | 4.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,013.0 | 603.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,953.4 | 1,388.9 | 5.01× faster |
| in-place floor divide | 3 elements | 932.0 | 186.0 | 5.01× faster |
| logical and: int64 / float scalar first | 576 elements | 1,813.8 | 361.9 | 5.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,072.0 | 3,804.0 | 5.01× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,856.9 | 36,047.2 | 5.02× faster |
| vstack | 3 elements | 1,743.2 | 347.4 | 5.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,276.8 | 453.4 | 5.02× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,839.5 | 33,425.3 | 5.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,672.5 | 3,718.5 | 5.02× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,043.0 | 1,203.0 | 5.02× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,311,304.6 | 459,719.6 | 5.03× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,453.2 | 36,081.2 | 5.03× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,470.9 | 689.8 | 5.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,677.5 | 4,701.0 | 5.04× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,928.5 | 2,763.8 | 5.04× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,054.8 | 209.2 | 5.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,132.0 | 4,588.0 | 5.04× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,950.0 | 783.3 | 5.04× faster |
| Output reuse: clip | 8 × 3, float64 | 1,948.1 | 386.2 | 5.04× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,145.0 | 2,407.9 | 5.04× faster |
| logical and: int64 / float scalar | 576 elements | 1,818.7 | 360.5 | 5.04× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,320,571.8 | 459,087.2 | 5.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,426.8 | 12,534.8 | 5.06× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,610.7 | 38,627.3 | 5.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,099.2 | 2,388.2 | 5.07× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,056.7 | 208.3 | 5.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,938.0 | 577.5 | 5.09× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,073.9 | 1,192.5 | 5.09× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,205.1 | 1,610.7 | 5.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,678.5 | 3,859.5 | 5.10× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 974,809.8 | 191,122.6 | 5.10× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,455.8 | 481.5 | 5.10× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,506.5 | 687.2 | 5.10× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,686.0 | 1,113.6 | 5.11× faster |
| Array method: any | 3 elements | 1,150.1 | 225.0 | 5.11× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,370.8 | 2,805.6 | 5.12× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,913.8 | 1,154.0 | 5.12× faster |
| in-place add | 3 elements | 861.0 | 168.0 | 5.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,642.5 | 710.7 | 5.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,067.0 | 793.5 | 5.13× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,774.9 | 1,321.8 | 5.13× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,092.9 | 213.2 | 5.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,316.5 | 3,763.0 | 5.13× faster |
| zeros like: dtype=bool | 8 elements | 1,039.1 | 202.3 | 5.14× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,714.0 | 1,111.4 | 5.14× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,579.1 | 1,472.9 | 5.15× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,158.6 | 1,583.9 | 5.15× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,233.2 | 38,072.6 | 5.15× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,051.1 | 203.9 | 5.15× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,034.6 | 200.6 | 5.16× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,153.9 | 61,491.7 | 5.16× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,211.1 | 8,376.0 | 5.16× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,557.2 | 1,658.0 | 5.16× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,014.5 | 37,971.5 | 5.16× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,279.3 | 1,603.5 | 5.16× faster |
| zeros like: dtype=float | 8 elements | 1,028.1 | 198.9 | 5.17× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,482.9 | 61,411.0 | 5.17× faster |
| in-place multiply | 3 elements | 866.0 | 167.5 | 5.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,670.7 | 61,616.6 | 5.17× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,592.0 | 1,467.8 | 5.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,497.0 | 4,728.0 | 5.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,963.5 | 61,560.8 | 5.18× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 77,159.4 | 14,889.9 | 5.18× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 77,102.1 | 14,870.7 | 5.18× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,566.5 | 687.4 | 5.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,795.3 | 1,308.8 | 5.19× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 240,611.8 | 46,329.4 | 5.19× faster |
| indices | 32 × 32 | 3,424.7 | 659.1 | 5.20× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,849.7 | 1,895.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,918.9 | 561.4 | 5.20× faster |
| rad2deg | 1,024 elements | 1,770.1 | 340.4 | 5.20× faster |
| fabs | 1,024 elements | 1,938.9 | 372.8 | 5.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,822.2 | 71,844.2 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,365.9 | 1,223.4 | 5.20× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,525.6 | 485.3 | 5.20× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,930.4 | 1,331.4 | 5.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,948.8 | 1,334.8 | 5.21× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,421.1 | 272.7 | 5.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,096.5 | 4,623.5 | 5.21× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,984.4 | 1,146.8 | 5.22× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 983,062.6 | 188,232.6 | 5.22× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,479.6 | 666.1 | 5.22× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 374,878.0 | 71,700.6 | 5.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,644.4 | 8,728.6 | 5.23× faster |
| radians | 1,024 elements | 1,780.8 | 340.3 | 5.23× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,475.8 | 663.9 | 5.24× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,805.0 | 71,350.8 | 5.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,211.5 | 1,185.0 | 5.24× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,484.8 | 8,673.5 | 5.24× faster |
| zeros like: dtype=int | 8 elements | 1,045.4 | 199.0 | 5.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,202.7 | 419.1 | 5.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,967.0 | 564.3 | 5.26× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 374,799.2 | 71,193.6 | 5.26× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,431.8 | 271.6 | 5.27× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,493.0 | 1,607.4 | 5.28× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,352.2 | 633.4 | 5.29× faster |
| meshgrid | two 32-element vectors | 12,392.9 | 2,341.5 | 5.29× faster |
| zeros like: dtype=bool | 512 elements | 1,119.9 | 211.2 | 5.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 34,178.2 | 6,440.9 | 5.31× faster |
| around | 3 elements | 970.9 | 182.8 | 5.31× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,550.9 | 479.8 | 5.32× faster |
| in-place true divide | 3 elements | 905.0 | 170.0 | 5.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,259.1 | 1,363.5 | 5.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,444.5 | 459.1 | 5.32× faster |
| in-place bitwise xor | 3 elements | 842.5 | 158.0 | 5.33× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,233.8 | 418.5 | 5.34× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,331.2 | 1,183.3 | 5.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,378.7 | 5,489.8 | 5.35× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,354.1 | 7,535.0 | 5.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,201.9 | 1,157.9 | 5.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,196.3 | 1,156.7 | 5.36× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,503.3 | 7,558.9 | 5.36× faster |
| Output reuse: radians | 512 × 3, float64 | 2,427.7 | 452.5 | 5.36× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,560.0 | 1,222.6 | 5.37× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,435.1 | 267.4 | 5.37× faster |
| isposinf | 1,024 elements | 2,281.0 | 424.9 | 5.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,724.2 | 507.2 | 5.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,093.9 | 1,134.0 | 5.37× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,455.7 | 270.7 | 5.38× faster |
| logical and: int64 / int scalar first | 576 elements | 1,902.3 | 353.5 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,928.0 | 729.5 | 5.38× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,423.9 | 264.3 | 5.39× faster |
| cross | 1,024 × 3 | 23,346.3 | 4,332.1 | 5.39× faster |
| logical and: int64 / int scalar | 576 elements | 1,919.1 | 356.0 | 5.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,375.1 | 625.9 | 5.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 84,091.7 | 15,587.3 | 5.39× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,745.9 | 1,063.4 | 5.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,393.0 | 5,064.5 | 5.41× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,360.9 | 1,173.3 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,724.7 | 502.4 | 5.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,224.0 | 778.5 | 5.43× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,593.7 | 477.8 | 5.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 328,369.9 | 60,465.2 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,184.9 | 770.0 | 5.43× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,174.8 | 583.7 | 5.44× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,733.8 | 1,237.3 | 5.44× faster |
| Contour: bound column add | 40 × 2, float64 | 564.4 | 103.6 | 5.45× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,593.8 | 473.5 | 5.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,427.1 | 625.4 | 5.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 30,087.9 | 5,489.0 | 5.48× faster |
| array | 1,024 elements | 30,666.0 | 5,590.3 | 5.49× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,990.3 | 2,911.9 | 5.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,180.0 | 761.0 | 5.49× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,081,697.6 | 925,023.2 | 5.49× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,749.5 | 1,227.5 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 1,274.9 | 231.8 | 5.50× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,496.4 | 271.9 | 5.50× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,341.7 | 606.9 | 5.51× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,678.9 | 667.4 | 5.51× faster |
| deg2rad | 1,024 elements | 1,762.0 | 319.6 | 5.51× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,084,852.6 | 922,429.4 | 5.51× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,596.1 | 652.2 | 5.51× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,217.8 | 583.5 | 5.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 30,361.8 | 5,503.1 | 5.52× faster |
| degrees | 1,024 elements | 1,767.4 | 320.1 | 5.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,547.0 | 1,185.5 | 5.52× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,607.2 | 653.0 | 5.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,306.0 | 416.2 | 5.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,290.5 | 593.0 | 5.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,947.0 | 1,071.4 | 5.55× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 336,999.4 | 60,565.4 | 5.56× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,681.3 | 1,199.1 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,322.8 | 415.9 | 5.58× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,126.3 | 201.6 | 5.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,852.2 | 510.4 | 5.59× faster |
| in-place bitwise and | 3 elements | 861.0 | 154.0 | 5.59× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,959.0 | 1,243.8 | 5.59× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 30,789.1 | 5,501.2 | 5.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,292.0 | 409.1 | 5.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,437.5 | 613.5 | 5.60× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 92,088.8 | 16,424.1 | 5.61× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,914.7 | 16,392.6 | 5.61× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 339,499.4 | 60,546.6 | 5.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 86,793.7 | 15,474.7 | 5.61× faster |
| Arguments: index range | 8 × 3, float64 | 2,246.9 | 400.4 | 5.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,075.0 | 369.6 | 5.61× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,643.8 | 1,005.1 | 5.62× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,634.5 | 1,181.0 | 5.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,534.9 | 2,228.3 | 5.63× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,924.8 | 2,296.9 | 5.63× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,624.6 | 996.7 | 5.64× faster |
| zeros like: dtype=int | 512 elements | 1,317.6 | 232.9 | 5.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,598.5 | 2,225.1 | 5.66× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,715.5 | 302.5 | 5.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 88,418.3 | 15,585.3 | 5.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,605.6 | 58,195.6 | 5.68× faster |
| hstack | 3 elements | 1,250.8 | 219.9 | 5.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,753.0 | 15,957.3 | 5.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,909.5 | 687.0 | 5.69× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,525.5 | 58,080.7 | 5.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,658.9 | 2,224.0 | 5.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,204.4 | 387.1 | 5.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,904.4 | 509.4 | 5.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,613.3 | 15,871.0 | 5.71× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 61,570.6 | 10,778.4 | 5.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,529.3 | 15,847.0 | 5.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,980.1 | 1,221.7 | 5.71× faster |
| expand dims | 1,024 elements | 1,343.0 | 234.8 | 5.72× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,509.7 | 438.4 | 5.72× faster |
| ones like | 3 elements | 1,056.0 | 184.3 | 5.73× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,863.9 | 2,418.8 | 5.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,848.8 | 1,020.3 | 5.73× faster |
| integer true divide | 3 elements, int64 | 846.8 | 147.7 | 5.73× faster |
| integer divide | 3 elements, int64 | 846.3 | 147.6 | 5.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,744.7 | 15,468.0 | 5.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,868.7 | 1,021.7 | 5.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,364.8 | 2,325.0 | 5.75× faster |
| isclose | 1,024 elements | 17,627.6 | 3,066.0 | 5.75× faster |
| tile | 1,024 elements | 2,949.1 | 512.3 | 5.76× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,074.4 | 1,055.1 | 5.76× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,003.6 | 57,646.5 | 5.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,925.0 | 57,464.8 | 5.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,263.5 | 738.0 | 5.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,709.5 | 4,442.5 | 5.79× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,382.5 | 5,076.0 | 5.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,772.5 | 4,447.0 | 5.80× faster |
| round | 3 elements | 1,007.8 | 173.7 | 5.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,417.0 | 15,580.3 | 5.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 369,603.4 | 63,684.5 | 5.80× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,499.0 | 430.4 | 5.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 48,391.2 | 8,334.8 | 5.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,353.6 | 8,325.3 | 5.81× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,177.6 | 64,423.6 | 5.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,301.0 | 4,517.0 | 5.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,961.1 | 2,224.7 | 5.83× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,223.0 | 1,065.9 | 5.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,135.7 | 64,060.0 | 5.84× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,632.7 | 2,161.2 | 5.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,616.0 | 4,720.5 | 5.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,877.2 | 1,004.6 | 5.85× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,519.0 | 430.3 | 5.85× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,660.0 | 623.7 | 5.87× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,249.9 | 3,106.5 | 5.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,448.5 | 4,156.0 | 5.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,741.5 | 2,165.8 | 5.88× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,967.2 | 504.2 | 5.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,129.0 | 4,099.0 | 5.89× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,372.9 | 233.1 | 5.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,836.4 | 311.7 | 5.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,640.0 | 2,144.5 | 5.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,168.5 | 4,097.0 | 5.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.5 | 4,513.0 | 5.92× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,583.6 | 943.6 | 5.92× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,771.3 | 636.5 | 5.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,928.8 | 1,337.4 | 5.93× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,372.4 | 53,335.6 | 5.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,598.5 | 4,144.0 | 5.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,910.8 | 992.1 | 5.96× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,552.4 | 931.4 | 5.96× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,536.5 | 425.4 | 5.96× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,334.6 | 223.8 | 5.96× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 658.9 | 110.5 | 5.96× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,689.3 | 4,137.0 | 5.97× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,224.1 | 1,712.2 | 5.97× faster |
| clip | 3 elements | 1,941.2 | 325.1 | 5.97× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 361,233.6 | 60,466.2 | 5.97× faster |
| Output reuse: stack | 8 × 3, float64 | 2,245.8 | 375.7 | 5.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 318,034.5 | 53,137.7 | 5.99× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,965.0 | 52,749.9 | 5.99× faster |
| Array method: mean | 1,024 elements | 2,356.0 | 392.7 | 6.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,254.3 | 14,981.0 | 6.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,955.3 | 15,080.0 | 6.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,657.0 | 4,912.5 | 6.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,353.3 | 14,947.3 | 6.04× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 318,406.5 | 52,654.7 | 6.05× faster |
| ones | 3 elements | 803.6 | 132.9 | 6.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,567.0 | 14,943.7 | 6.06× faster |
| Array protocol: contains | 1,024 int64 elements | 1,823.2 | 300.7 | 6.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,983.0 | 821.0 | 6.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,167.1 | 1,998.1 | 6.09× faster |
| integer operator.matmul | 3 elements, int64 | 782.6 | 128.5 | 6.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,783.0 | 784.5 | 6.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,936.9 | 481.2 | 6.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,968.4 | 485.8 | 6.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,448.0 | 399.5 | 6.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,387.5 | 878.5 | 6.13× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,842.4 | 57,329.0 | 6.15× faster |
| in-place subtract | 3 elements | 908.5 | 147.5 | 6.16× faster |
| Array method: any | 1,024 elements | 1,416.2 | 229.9 | 6.16× faster |
| broadcast shapes | 1,024 elements | 1,281.5 | 208.0 | 6.16× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,364.9 | 2,005.0 | 6.17× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 680.9 | 110.4 | 6.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,218.5 | 845.0 | 6.18× faster |
| allclose | 1,024 elements | 19,874.9 | 3,216.0 | 6.18× faster |
| Output reuse: std | 512 × 3, float64 | 29,853.6 | 4,830.1 | 6.18× faster |
| in-place left shift | 3 elements | 905.0 | 146.0 | 6.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,009.6 | 485.1 | 6.20× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 397,922.5 | 64,101.5 | 6.21× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,558.1 | 411.2 | 6.22× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,577.2 | 2,015.9 | 6.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,791.0 | 447.0 | 6.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,915.0 | 306.3 | 6.25× faster |
| Output reuse: sum | 512 × 3, float64 | 9,123.7 | 1,448.4 | 6.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,365.5 | 375.0 | 6.31× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,705.7 | 4,995.3 | 6.35× faster |
| integer operator.true divide | 3 elements, int64 | 886.0 | 139.4 | 6.35× faster |
| outer | 3 elements | 1,909.7 | 300.5 | 6.35× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,916.0 | 930.0 | 6.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,624.5 | 412.0 | 6.37× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,682.4 | 40,901.3 | 6.37× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,707.9 | 1,991.1 | 6.38× faster |
| zeros like | 1,024 elements | 1,230.8 | 192.4 | 6.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,724.5 | 425.5 | 6.40× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,993.9 | 935.3 | 6.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,749.0 | 428.5 | 6.42× faster |
| Arguments: std correction | 512 × 3, float64 | 29,756.9 | 4,631.9 | 6.42× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,383.1 | 4,883.2 | 6.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,440.0 | 4,890.0 | 6.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,857.5 | 4,950.1 | 6.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,055.1 | 939.8 | 6.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,476.7 | 4,883.9 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,206.0 | 1,272.5 | 6.45× faster |
| all | 1,024 elements | 2,358.7 | 364.7 | 6.47× faster |
| expand dims | 3 elements | 1,334.5 | 205.9 | 6.48× faster |
| Output reuse: var | 512 × 3, float64 | 28,829.9 | 4,442.7 | 6.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,507.7 | 4,853.4 | 6.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,209.4 | 4,805.6 | 6.49× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 6,034.8 | 928.9 | 6.50× faster |
| broadcast shapes | 3 elements | 1,257.9 | 193.3 | 6.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,413.6 | 4,825.6 | 6.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,121.6 | 4,626.8 | 6.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,328.5 | 357.5 | 6.51× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,896.5 | 57,500.8 | 6.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,432.0 | 2,056.0 | 6.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,274.0 | 348.0 | 6.53× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,051.4 | 313.9 | 6.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,220.0 | 339.0 | 6.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,752.2 | 419.6 | 6.56× faster |
| broadcast to | 1,024 elements | 2,254.0 | 343.2 | 6.57× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 371,051.0 | 56,385.7 | 6.58× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,733.1 | 415.0 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,528.0 | 1,294.0 | 6.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,235.0 | 339.0 | 6.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,464.5 | 372.0 | 6.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,551.6 | 534.9 | 6.64× faster |
| Arguments: var correction | 512 × 3, float64 | 28,481.1 | 4,289.5 | 6.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,588.5 | 389.0 | 6.65× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,951.7 | 3,897.5 | 6.66× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,068.9 | 4,647.4 | 6.69× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 7,829.8 | 1,171.1 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,466.5 | 1,264.5 | 6.70× faster |
| Output reuse: mean | 512 × 3, float64 | 11,186.5 | 1,670.3 | 6.70× faster |
| operator.matmul | 3 elements | 797.9 | 118.8 | 6.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,071.5 | 4,758.7 | 6.74× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,800.5 | 51,133.7 | 6.74× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,671.0 | 395.8 | 6.75× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 387,512.7 | 57,392.4 | 6.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,515.5 | 50,888.4 | 6.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,490.5 | 367.5 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,563.5 | 377.5 | 6.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,367.0 | 1,231.5 | 6.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,361.1 | 50,429.5 | 6.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,982.0 | 437.5 | 6.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,634.5 | 50,556.2 | 6.82× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,733.7 | 50,423.1 | 6.82× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,988.0 | 4,250.5 | 6.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,770.8 | 50,543.2 | 6.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,364.0 | 1,959.0 | 6.82× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,026.3 | 50,721.9 | 6.82× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,045.0 | 50,508.3 | 6.83× faster |
| isneginf | 3 elements | 1,244.0 | 181.5 | 6.85× faster |
| matmul | 3 elements | 799.2 | 116.5 | 6.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,431.5 | 354.5 | 6.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,608.0 | 378.5 | 6.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,089.1 | 3,780.1 | 6.90× faster |
| Arguments: unique options | 512 elements | 31,236.4 | 4,525.1 | 6.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,146.5 | 455.5 | 6.91× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,698.0 | 390.5 | 6.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,635.5 | 381.0 | 6.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,688.5 | 388.5 | 6.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,311.0 | 1,200.5 | 6.92× faster |
| broadcast to | 3 elements | 2,260.1 | 326.4 | 6.92× faster |
| linalg.det | 3 × 3 | 2,413.6 | 348.3 | 6.93× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,897.4 | 1,139.7 | 6.93× faster |
| sum | 1,024 elements | 1,730.7 | 249.2 | 6.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,589.5 | 372.0 | 6.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,940.6 | 4,300.6 | 6.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,740.5 | 393.5 | 6.96× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,724.0 | 391.0 | 6.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,218.0 | 2,614.5 | 6.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,439.5 | 1,205.5 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,264.0 | 322.5 | 7.02× faster |
| outer | 1,024 elements | 12,392.1 | 1,761.7 | 7.03× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,688.6 | 381.5 | 7.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,747.0 | 389.5 | 7.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,776.5 | 393.5 | 7.06× faster |
| random.uniform | 3 elements | 1,769.1 | 250.6 | 7.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,608.0 | 368.0 | 7.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,556.3 | 9,510.9 | 7.10× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,058.8 | 430.2 | 7.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,789.0 | 392.0 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,415.0 | 339.0 | 7.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,490.0 | 2,595.0 | 7.13× faster |
| determinant | 3 × 3 | 2,506.8 | 351.4 | 7.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,884.0 | 3,067.0 | 7.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,294.2 | 9,564.2 | 7.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,294.5 | 3,120.0 | 7.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,003.0 | 2,657.5 | 7.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,611.5 | 364.5 | 7.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,365.5 | 330.0 | 7.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,746.0 | 662.0 | 7.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,620.0 | 365.0 | 7.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,912.0 | 2,634.0 | 7.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,431.0 | 338.0 | 7.19× faster |
| nanmin | 1,024 elements, finite/NaN | 2,894.7 | 402.4 | 7.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,774.6 | 246.6 | 7.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,311.0 | 321.0 | 7.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,858.5 | 397.0 | 7.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,450.5 | 2,979.0 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,608.0 | 362.0 | 7.20× faster |
| meshgrid | two 3-element vectors | 11,132.3 | 1,545.3 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,580.5 | 358.0 | 7.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,905.0 | 3,038.5 | 7.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,473.2 | 619.9 | 7.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,010.5 | 3,047.5 | 7.22× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,958.7 | 271.1 | 7.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,395.5 | 884.5 | 7.23× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,893.0 | 399.4 | 7.24× faster |
| cumsum | 3 elements | 1,327.8 | 182.6 | 7.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,483.5 | 891.5 | 7.27× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,228.0 | 168.8 | 7.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,941.0 | 679.0 | 7.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,792.0 | 658.1 | 7.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,031.0 | 416.0 | 7.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,551.0 | 350.0 | 7.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,753.0 | 377.5 | 7.29× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 181,749.8 | 24,857.7 | 7.31× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 181,786.1 | 24,860.8 | 7.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,714.5 | 371.0 | 7.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,640.5 | 3,092.5 | 7.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,749.5 | 375.0 | 7.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,896.5 | 395.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,747.0 | 374.0 | 7.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,580.5 | 351.0 | 7.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,727.0 | 2,954.5 | 7.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,857.5 | 2,968.5 | 7.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,473.5 | 335.5 | 7.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,404.5 | 326.0 | 7.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,589.0 | 893.0 | 7.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,544.0 | 344.0 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,104.0 | 690.0 | 7.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,224.0 | 3,001.0 | 7.41× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,594.1 | 889.5 | 7.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,161.9 | 291.3 | 7.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,701.5 | 364.0 | 7.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,504.0 | 3,030.0 | 7.43× faster |
| nanmax | 1,024 elements, finite/NaN | 2,980.9 | 400.9 | 7.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,629.3 | 890.5 | 7.44× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 182,793.6 | 24,526.6 | 7.45× faster |
| mean: empty rows | 576 elements | 6,891.8 | 924.3 | 7.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,396.5 | 3,003.0 | 7.46× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,748.5 | 368.5 | 7.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,151.2 | 287.8 | 7.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,666.0 | 356.5 | 7.48× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,387.0 | 24,361.8 | 7.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,011.5 | 3,071.0 | 7.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,762.0 | 368.5 | 7.50× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,627.2 | 1,282.4 | 7.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,609.0 | 347.0 | 7.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,611.0 | 347.0 | 7.52× faster |
| unique: return index | 8 elements | 5,250.1 | 695.1 | 7.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,682.0 | 355.0 | 7.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,516.0 | 333.0 | 7.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,543.0 | 336.5 | 7.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,761.0 | 365.0 | 7.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,706.0 | 357.5 | 7.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,710.0 | 358.0 | 7.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,666.5 | 352.0 | 7.58× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,705.2 | 40,614.9 | 7.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,652.5 | 349.5 | 7.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,747.5 | 362.0 | 7.59× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,103.3 | 40,528.3 | 7.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,564.5 | 337.0 | 7.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,511.5 | 330.0 | 7.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,099.5 | 407.0 | 7.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,692.5 | 353.5 | 7.62× faster |
| array split | 1,024 elements | 5,781.8 | 758.9 | 7.62× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 310,364.7 | 40,705.4 | 7.62× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 310,998.5 | 40,761.2 | 7.63× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.0 | 325.0 | 7.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,522.5 | 330.0 | 7.64× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,001.5 | 392.0 | 7.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,901.9 | 20,730.2 | 7.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,522.0 | 329.0 | 7.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,580.0 | 336.5 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,732.0 | 356.0 | 7.67× faster |
| indices | 2 × 2 | 2,429.5 | 316.5 | 7.68× faster |
| Arguments: split axis | 512 × 3, float64 | 5,761.3 | 750.3 | 7.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,144.5 | 279.2 | 7.68× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,716.5 | 353.5 | 7.68× faster |
| Arguments: interp period | 8 elements | 9,981.8 | 1,298.7 | 7.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,164.6 | 671.4 | 7.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,604.0 | 338.5 | 7.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,524.2 | 7,990.9 | 7.70× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,898.3 | 20,868.5 | 7.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,692.5 | 349.0 | 7.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,689.0 | 348.5 | 7.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.5 | 324.0 | 7.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,803.0 | 363.0 | 7.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,561.0 | 331.5 | 7.73× faster |
| zeros like | 3 elements | 930.6 | 120.4 | 7.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,926.0 | 378.5 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,327.5 | 301.0 | 7.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,351.0 | 304.0 | 7.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,615.5 | 338.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,539.5 | 328.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,413.0 | 311.5 | 7.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,493.0 | 321.5 | 7.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,493.5 | 321.5 | 7.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,557.0 | 329.0 | 7.77× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,551.1 | 841.8 | 7.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,169.0 | 278.6 | 7.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,586.0 | 331.0 | 7.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,588.5 | 459.0 | 7.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,643.5 | 338.0 | 7.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,539.0 | 324.5 | 7.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,524.0 | 322.5 | 7.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,699.5 | 344.5 | 7.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,557.1 | 836.3 | 7.84× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,573.2 | 837.6 | 7.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,174.4 | 276.9 | 7.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,439.5 | 310.5 | 7.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,468.5 | 314.0 | 7.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,457.5 | 312.5 | 7.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,610.0 | 331.5 | 7.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,626.0 | 333.5 | 7.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,642.5 | 335.5 | 7.88× faster |
| interp.periodic | 3 elements | 9,712.4 | 1,232.9 | 7.88× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,899.0 | 7,977.1 | 7.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,756.0 | 349.5 | 7.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,952.0 | 501.0 | 7.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,606.5 | 330.0 | 7.90× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,779.0 | 351.5 | 7.91× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,552.0 | 322.5 | 7.91× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,982.2 | 7,696.6 | 7.92× faster |
| Output reuse: any | 8 × 3, float64 | 1,930.2 | 243.5 | 7.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,925.0 | 369.0 | 7.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,494.0 | 314.5 | 7.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,477.5 | 438.5 | 7.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,727.0 | 343.5 | 7.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,522.0 | 317.0 | 7.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,987.9 | 7,657.0 | 7.96× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,399.5 | 301.0 | 7.97× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,601.5 | 326.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,605.5 | 326.5 | 7.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,641.0 | 330.5 | 7.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,195.6 | 274.7 | 7.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,762.0 | 345.5 | 7.99× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,293.1 | 286.8 | 8.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,211.0 | 526.0 | 8.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,706.5 | 338.0 | 8.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,951.3 | 243.5 | 8.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,589.0 | 323.0 | 8.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,691.0 | 335.5 | 8.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,138.5 | 889.6 | 8.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,636.5 | 328.5 | 8.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,621.0 | 326.0 | 8.04× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,670.0 | 332.0 | 8.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,964.5 | 368.5 | 8.04× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,195.8 | 7,703.9 | 8.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,907.5 | 359.5 | 8.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,010.7 | 7,666.0 | 8.09× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,268.1 | 39,183.9 | 8.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,636.0 | 325.5 | 8.10× faster |
| Array method: mean | 3 elements | 1,942.4 | 239.8 | 8.10× faster |
| stack | 3 elements | 1,910.2 | 235.7 | 8.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,595.5 | 320.0 | 8.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,008.2 | 39,205.5 | 8.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,150.6 | 881.4 | 8.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,491.0 | 307.0 | 8.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,480.5 | 305.5 | 8.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,303.5 | 39,173.0 | 8.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 316,669.1 | 38,926.4 | 8.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,188.8 | 882.8 | 8.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,648.5 | 815.5 | 8.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 334.5 | 8.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,553.0 | 312.5 | 8.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,395.8 | 292.9 | 8.18× faster |
| split | 1,024 elements | 6,324.4 | 772.3 | 8.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,370.0 | 289.3 | 8.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,728.5 | 333.0 | 8.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,394.3 | 413.9 | 8.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,672.0 | 325.5 | 8.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,706.0 | 329.5 | 8.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,748.0 | 333.5 | 8.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,699.5 | 327.0 | 8.26× faster |
| diagflat | 32 elements | 4,559.5 | 552.2 | 8.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,453.0 | 297.0 | 8.26× faster |
| Array method: all | 3 elements | 1,049.0 | 126.9 | 8.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,826.5 | 342.0 | 8.26× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,816.0 | 7,719.3 | 8.27× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,362.7 | 406.7 | 8.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,757.5 | 333.5 | 8.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,474.6 | 7,675.6 | 8.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,610.0 | 918.2 | 8.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,309.1 | 7,740.8 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,576.5 | 310.0 | 8.31× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,782.6 | 4,902.6 | 8.32× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,593.9 | 672.1 | 8.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,684.5 | 322.5 | 8.32× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,420.0 | 410.8 | 8.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,652.0 | 318.5 | 8.33× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,126.1 | 39,392.9 | 8.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,589.8 | 911.0 | 8.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,425.5 | 650.9 | 8.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,586.5 | 310.0 | 8.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,183.0 | 7,678.2 | 8.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,866.0 | 342.5 | 8.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,771.5 | 331.0 | 8.37× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,834.4 | 39,072.0 | 8.39× faster |
| Output reuse: sum | 8 × 3, float64 | 1,966.6 | 234.0 | 8.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,114.2 | 370.3 | 8.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,746.5 | 326.5 | 8.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,802.5 | 333.0 | 8.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,858.0 | 339.0 | 8.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,428.0 | 762.0 | 8.44× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 326,895.4 | 38,736.2 | 8.44× faster |
| linspace: dtype=bool | 512 samples | 6,632.7 | 784.4 | 8.46× faster |
| Arguments: split axis | 8 × 3, float64 | 5,632.6 | 666.1 | 8.46× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,869.0 | 338.5 | 8.48× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,297.9 | 271.0 | 8.48× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,333.7 | 509.3 | 8.51× faster |
| Output reuse: prod | 512 × 3, float64 | 8,764.8 | 1,029.2 | 8.52× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 334,255.8 | 39,033.7 | 8.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,811.0 | 328.0 | 8.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,918.3 | 223.8 | 8.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,285.9 | 2,347.5 | 8.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,978.0 | 344.0 | 8.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,876.0 | 332.0 | 8.66× faster |
| dot | 3 elements | 559.7 | 64.5 | 8.68× faster |
| 2D vector dot product | pre-existing rows | 566.1 | 65.2 | 8.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,812.0 | 322.5 | 8.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,297.5 | 378.0 | 8.72× faster |
| 3D vector dot product | pre-existing rows | 563.9 | 64.5 | 8.74× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,630.9 | 186.2 | 8.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,682.5 | 306.0 | 8.77× faster |
| isposinf | 3 elements | 1,599.7 | 182.1 | 8.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,510.5 | 399.5 | 8.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,557.0 | 290.0 | 8.82× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,016.6 | 339.7 | 8.88× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,152.4 | 804.9 | 8.89× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,200.9 | 809.7 | 8.89× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,172.7 | 806.3 | 8.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,173.2 | 581.3 | 8.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.0 | 292.5 | 8.90× faster |
| diagflat | 3 elements | 3,950.7 | 443.0 | 8.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,230.0 | 361.5 | 8.94× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,786.2 | 311.6 | 8.94× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,613.5 | 179.4 | 8.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,279.0 | 475.5 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,239.0 | 580.5 | 9.03× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,003.4 | 875.9 | 9.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,996.3 | 873.9 | 9.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,989.4 | 872.7 | 9.16× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,734.5 | 952.8 | 9.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,121.5 | 558.0 | 9.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,236.0 | 352.5 | 9.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,473.0 | 378.0 | 9.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,567.1 | 169.8 | 9.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,041.0 | 653.0 | 9.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,484.5 | 592.2 | 9.26× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,929.4 | 316.0 | 9.27× faster |
| Output reuse: amax | 8 × 3, float64 | 2,154.4 | 231.9 | 9.29× faster |
| array split | 3 elements | 5,001.6 | 538.4 | 9.29× faster |
| 3D vector squared length | pre-existing rows | 618.9 | 66.6 | 9.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,101.2 | 333.1 | 9.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,575.3 | 4,024.1 | 9.34× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,313.1 | 354.2 | 9.35× faster |
| cumprod | 3 elements | 1,347.7 | 143.8 | 9.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,876.8 | 306.8 | 9.38× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,790.4 | 297.0 | 9.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,069.5 | 326.0 | 9.42× faster |
| 2D vector squared length | pre-existing rows | 622.1 | 66.1 | 9.42× faster |
| mean | 1,024 elements | 2,765.9 | 292.8 | 9.45× faster |
| squared length | 3 elements | 629.4 | 66.5 | 9.46× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,238.8 | 1,186.3 | 9.47× faster |
| Output reuse: amin | 8 × 3, float64 | 2,194.1 | 231.1 | 9.49× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,813.7 | 2,181.2 | 9.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,151.5 | 435.0 | 9.54× faster |
| nanmin | 3 elements, finite/NaN | 2,546.1 | 266.7 | 9.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,415.3 | 6,416.9 | 9.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,094.0 | 426.5 | 9.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,246.0 | 442.0 | 9.61× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,147.1 | 8,528.9 | 9.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,670.0 | 380.5 | 9.65× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,006.9 | 830.1 | 9.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,813.5 | 2,258.4 | 9.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,373.8 | 6,348.0 | 9.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,462.0 | 6,459.7 | 9.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,881.9 | 194.3 | 9.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,487.4 | 256.9 | 9.68× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,619.5 | 889.8 | 9.69× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,001.0 | 824.4 | 9.70× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,035.4 | 825.1 | 9.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,059.9 | 6,472.6 | 9.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,935.4 | 6,343.3 | 9.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,404.5 | 552.0 | 9.79× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,547.6 | 16,273.3 | 9.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,601.1 | 163.1 | 9.81× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,192.2 | 2,054.6 | 9.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,221.0 | 326.5 | 9.87× faster |
| nanmax | 3 elements, finite/NaN | 2,634.0 | 266.6 | 9.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,753.5 | 885.6 | 9.88× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,584.3 | 261.2 | 9.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,906.1 | 192.5 | 9.90× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,455.8 | 3,873.0 | 9.93× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,088.4 | 310.0 | 9.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,874.5 | 1,190.4 | 9.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,347.8 | 435.3 | 9.99× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,264.7 | 6,431.7 | 9.99× faster |
| split | 3 elements | 5,617.1 | 561.2 | 10.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,639.5 | 363.5 | 10.01× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,031.5 | 202.0 | 10.06× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,814.9 | 1,174.2 | 10.06× faster |
| linspace: dtype=int64 | 8 samples | 6,032.3 | 599.5 | 10.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,230.0 | 1,811.5 | 10.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,295.0 | 1,810.0 | 10.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,000.8 | 2,075.2 | 10.12× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,836.4 | 1,167.4 | 10.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,031.3 | 2,073.8 | 10.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,712.5 | 464.0 | 10.16× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,134,139.4 | 504,569.6 | 10.18× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,149.2 | 5,707.6 | 10.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,276.0 | 517.0 | 10.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,732.0 | 1,833.5 | 10.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,067.0 | 300.0 | 10.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,760.5 | 367.5 | 10.23× faster |
| prod | 3 elements | 1,474.1 | 144.0 | 10.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,141.6 | 402.2 | 10.30× faster |
| in-place mod | 1,024 elements | 9,020.0 | 876.0 | 10.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,852.3 | 5,602.1 | 10.33× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,804.9 | 1,141.8 | 10.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,213.9 | 5,722.6 | 10.35× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,843.8 | 1,142.1 | 10.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,081.0 | 1,836.5 | 10.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,555.0 | 342.0 | 10.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,091.5 | 297.0 | 10.41× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,844.7 | 5,631.8 | 10.45× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,865.2 | 1,135.6 | 10.45× faster |
| argwhere | 3 elements | 1,975.3 | 188.7 | 10.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,892.0 | 466.0 | 10.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,428.6 | 6,517.4 | 10.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,818.0 | 1,693.0 | 10.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,985.5 | 472.5 | 10.55× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,071.2 | 480.5 | 10.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,062.4 | 8,528.1 | 10.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,749.0 | 355.0 | 10.56× faster |
| Output reuse: amax | 512 × 3, float64 | 19,261.3 | 1,818.3 | 10.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,701.5 | 443.5 | 10.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,577.5 | 431.5 | 10.61× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,773.1 | 261.2 | 10.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,165.0 | 296.0 | 10.69× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,447.7 | 6,487.7 | 10.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 175,243.8 | 16,320.4 | 10.74× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,823,596.0 | 1,004,259.6 | 10.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,156.0 | 385.0 | 10.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,276.0 | 394.5 | 10.84× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,177.7 | 569.0 | 10.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,688.0 | 1,720.5 | 10.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,291.5 | 393.0 | 10.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,522,667.0 | 505,625.4 | 10.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,927.0 | 14,104.7 | 10.98× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,615.7 | 4,774.0 | 11.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,632.9 | 1,868.3 | 11.04× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,673.1 | 1,870.9 | 11.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,836.3 | 436.0 | 11.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,798.0 | 430.5 | 11.15× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,842.4 | 1,861.4 | 11.20× faster |
| tile | 3 elements | 2,351.5 | 209.5 | 11.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,005.0 | 1,602.5 | 11.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,280.6 | 380.4 | 11.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,649.1 | 412.1 | 11.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,217.0 | 373.0 | 11.31× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,826.7 | 1,030.4 | 11.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,581,560.2 | 1,007,113.2 | 11.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,699.0 | 1,621.0 | 11.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,143.0 | 358.0 | 11.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,044.6 | 1,039.2 | 11.59× faster |
| Arguments: size axis | 512 × 3, float64 | 1,868.4 | 159.0 | 11.75× faster |
| linspace: endpoint=False | 512 samples | 4,882.5 | 405.7 | 12.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,743.5 | 394.0 | 12.04× faster |
| linspace: dtype=bool | 8 samples | 5,698.4 | 471.8 | 12.08× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 33,838.8 | 2,800.6 | 12.08× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,989.3 | 164.2 | 12.12× faster |
| Output reuse: amin | 512 × 3, float64 | 19,326.0 | 1,581.1 | 12.22× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,097.9 | 2,298.5 | 12.22× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,109.7 | 172.4 | 12.24× faster |
| Arguments: size axis | 8 × 3, float64 | 1,841.6 | 149.8 | 12.30× faster |
| sum | 16,384 values, packed bool | 9,908.5 | 804.4 | 12.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,084.5 | 331.0 | 12.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,049.0 | 408.0 | 12.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,232.5 | 422.0 | 12.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,401.5 | 435.5 | 12.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,790.2 | 867.7 | 12.44× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,855.1 | 389.2 | 12.48× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,816.5 | 866.6 | 12.48× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,379.6 | 190.6 | 12.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,844.2 | 868.5 | 12.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,140.0 | 490.5 | 12.52× faster |
| roll | 1,024 elements | 6,546.4 | 519.4 | 12.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,626.3 | 4,174.3 | 12.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,991.0 | 475.0 | 12.61× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,281.6 | 29,573.7 | 12.62× faster |
| amin | 3 elements | 1,437.4 | 113.6 | 12.65× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,062.7 | 636.5 | 12.67× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,971.0 | 234.5 | 12.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,541.0 | 29,445.9 | 12.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,564.9 | 29,416.7 | 12.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,922.0 | 387.5 | 12.70× faster |
| amax | 3 elements | 1,412.4 | 111.0 | 12.73× faster |
| sum | 3 elements | 1,440.1 | 113.0 | 12.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,139.9 | 29,310.6 | 12.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,219.5 | 29,316.2 | 12.76× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,584.3 | 29,301.1 | 12.78× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 275,092.7 | 21,480.4 | 12.81× faster |
| linspace: retstep=True | 512 samples | 5,469.2 | 424.0 | 12.90× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,932.8 | 613.1 | 12.94× faster |
| linspace | 1,024 elements | 5,626.0 | 432.9 | 13.00× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,130.5 | 469.4 | 13.06× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,835.4 | 829.4 | 13.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,809.5 | 827.2 | 13.07× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,818.8 | 827.6 | 13.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,818.0 | 368.5 | 13.07× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,113.5 | 313.6 | 13.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,428.0 | 412.0 | 13.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,260.9 | 922.4 | 13.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,486.4 | 411.8 | 13.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,457.5 | 407.5 | 13.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,650.0 | 347.0 | 13.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,747.5 | 353.5 | 13.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,570.5 | 339.5 | 13.46× faster |
| unique: axis=0, return counts | 512 × 2 | 198,503.6 | 14,714.0 | 13.49× faster |
| any | 3 elements | 1,951.4 | 144.1 | 13.54× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 155,451.7 | 11,438.7 | 13.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,666.0 | 342.0 | 13.64× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,592.6 | 922.6 | 13.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,007.5 | 439.5 | 13.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,598.9 | 920.9 | 13.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,789.5 | 419.5 | 13.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,501.8 | 29,959.8 | 13.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,167.3 | 29,893.4 | 13.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,982.1 | 29,872.1 | 13.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,095.5 | 438.0 | 13.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,803.5 | 415.0 | 13.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,753.7 | 29,633.1 | 14.00× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,839.9 | 29,629.3 | 14.00× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,523.4 | 29,592.9 | 14.01× faster |
| 2D vector distance | pre-existing rows | 1,618.3 | 115.4 | 14.02× faster |
| Arguments: unique equal nan | 8 elements | 9,017.9 | 642.2 | 14.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,188.0 | 369.0 | 14.06× faster |
| squared distance | 3 elements | 1,090.6 | 77.3 | 14.11× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,052.1 | 920.8 | 14.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,935.0 | 418.5 | 14.18× faster |
| 3D vector distance | pre-existing rows | 1,657.2 | 116.8 | 14.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,421.0 | 382.0 | 14.19× faster |
| distance | 3 elements | 1,655.3 | 116.6 | 14.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,504.5 | 387.5 | 14.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,228.5 | 367.5 | 14.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,932.0 | 346.0 | 14.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,103.5 | 77.2 | 14.29× faster |
| unique: axis=0, return index | 512 × 2 | 207,953.7 | 14,548.5 | 14.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,824.5 | 337.5 | 14.29× faster |
| linspace: endpoint=False | 8 samples | 4,103.1 | 286.9 | 14.30× faster |
| 2D vector squared distance | pre-existing rows | 1,085.4 | 75.7 | 14.34× faster |
| 2D vector length (norm) | pre-existing rows | 1,082.8 | 75.3 | 14.39× faster |
| 3D vector squared distance | pre-existing rows | 1,104.1 | 76.4 | 14.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,467.5 | 376.5 | 14.52× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,022.1 | 50,249.5 | 14.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,537.0 | 380.5 | 14.55× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,721.4 | 50,258.0 | 14.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,796.3 | 50,183.6 | 14.58× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,590.5 | 50,193.2 | 14.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,997.3 | 50,072.6 | 14.60× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,729.9 | 50,167.0 | 14.61× faster |
| linspace: dtype=float64 | 512 samples | 5,945.9 | 406.9 | 14.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,193.0 | 354.0 | 14.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,396.0 | 367.5 | 14.68× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 31,735.6 | 2,156.2 | 14.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,262.4 | 424.9 | 14.74× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,705.9 | 318.5 | 14.78× faster |
| roll | 3 elements | 5,821.6 | 392.2 | 14.84× faster |
| linalg.norm | 3 elements | 1,130.4 | 76.1 | 14.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,514.5 | 371.0 | 14.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,308.0 | 355.0 | 14.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,340.5 | 357.0 | 14.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,323.5 | 355.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,442.5 | 361.0 | 15.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,052.5 | 862.5 | 15.13× faster |
| linspace: retstep=True | 8 samples | 4,633.2 | 305.3 | 15.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,451.0 | 356.5 | 15.29× faster |
| normalize | 3 elements | 1,840.1 | 120.1 | 15.33× faster |
| mean | 3 elements | 2,393.3 | 155.9 | 15.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,882.5 | 839.0 | 15.35× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 179,874.4 | 11,706.7 | 15.37× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 233,263.4 | 15,037.3 | 15.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,597.4 | 1,065.2 | 15.58× faster |
| Output reuse: mean | 8 × 3, float64 | 3,766.6 | 240.2 | 15.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,910.2 | 29,508.8 | 15.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,144.4 | 29,567.3 | 15.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,022.3 | 29,583.6 | 15.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 28,969.0 | 1,832.9 | 15.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,304.1 | 1,347.9 | 15.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,438.0 | 340.0 | 15.99× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 29,452.4 | 1,840.4 | 16.00× faster |
| any | 1,024 elements | 2,303.1 | 142.8 | 16.13× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,946.5 | 302.9 | 16.33× faster |
| 3D vector normalization | pre-existing rows | 1,976.9 | 120.1 | 16.46× faster |
| 2D vector normalization | pre-existing rows | 1,965.7 | 119.1 | 16.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,720.0 | 407.0 | 16.51× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,392.1 | 29,410.7 | 16.54× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 944,275.2 | 56,981.8 | 16.57× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 487,637.8 | 29,399.4 | 16.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 488,051.1 | 29,411.7 | 16.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 944,380.0 | 56,199.2 | 16.80× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,913.8 | 173.4 | 16.80× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 990,259.4 | 57,858.4 | 17.12× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,092.5 | 296.6 | 17.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,824.0 | 858.5 | 17.27× faster |
| Output reuse: var | 8 × 3, float64 | 9,980.7 | 577.7 | 17.28× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 984,641.8 | 56,920.0 | 17.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,624.5 | 381.0 | 17.39× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,370.6 | 1,281.1 | 17.46× faster |
| all | 3 elements | 1,900.4 | 108.4 | 17.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,475.5 | 653.0 | 17.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,642.0 | 832.0 | 17.60× faster |
| var | 1,024 elements | 10,394.0 | 582.6 | 17.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,371.5 | 691.0 | 17.90× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,495.9 | 1,143.6 | 17.92× faster |
| Output reuse: std | 8 × 3, float64 | 10,496.4 | 582.3 | 18.03× faster |
| linspace: dtype=float64 | 8 samples | 5,131.6 | 284.3 | 18.05× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,512.4 | 305.3 | 18.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 84,835.0 | 4,694.3 | 18.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,197.5 | 609.0 | 18.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 86,895.7 | 4,675.3 | 18.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,161.5 | 385.0 | 18.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,326.0 | 393.0 | 18.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,455.0 | 668.0 | 18.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,340.0 | 713.5 | 18.70× faster |
| unique: return counts | 8 elements | 9,282.9 | 496.2 | 18.71× faster |
| Arguments: var correction | 8 × 3, float64 | 9,997.3 | 532.0 | 18.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,990.5 | 691.0 | 18.80× faster |
| std | 1,024 elements | 11,090.8 | 582.0 | 19.06× faster |
| random.seed | seed value | 1,455.1 | 76.2 | 19.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,935.5 | 624.0 | 19.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,349.4 | 534.1 | 19.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,178.5 | 627.0 | 19.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,329.0 | 683.0 | 19.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,913.0 | 659.5 | 19.58× faster |
| random.randint | 3 elements | 4,160.8 | 212.2 | 19.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,315.0 | 570.0 | 19.85× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,032.5 | 505.3 | 19.86× faster |
| Arguments: std correction | 8 × 3, float64 | 10,638.7 | 532.7 | 19.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,047.5 | 600.0 | 20.08× faster |
| Array protocol: contains | 3 int64 elements | 1,467.0 | 72.9 | 20.14× faster |
| sum | 128 values, packed bool | 2,197.0 | 108.9 | 20.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,824.0 | 535.9 | 20.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,081.5 | 694.5 | 20.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,967.0 | 637.0 | 20.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,038.5 | 541.5 | 20.38× faster |
| Arguments: unique options | 8 elements | 18,505.1 | 907.1 | 20.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,022.5 | 539.0 | 20.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,145.0 | 537.5 | 20.74× faster |
| coplanar: integer points | 576 elements | 33,838.9 | 1,627.6 | 20.79× faster |
| nansum | 1,024 elements, finite/NaN | 7,613.8 | 364.8 | 20.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,909.0 | 666.0 | 20.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,287.3 | 920.0 | 20.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,625.9 | 506.8 | 20.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,730.5 | 603.0 | 21.11× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,427.5 | 256.7 | 21.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,078.0 | 571.0 | 21.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,235.7 | 247.3 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,248.0 | 530.0 | 21.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,008.5 | 565.5 | 21.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,374.5 | 530.0 | 21.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,892.0 | 549.0 | 21.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,081.5 | 556.5 | 21.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,633.0 | 535.0 | 21.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,157.0 | 29,891.5 | 21.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,778.7 | 29,849.2 | 21.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,678.0 | 580.5 | 21.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,337.7 | 29,806.5 | 21.89× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,593.4 | 29,701.6 | 21.90× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,897.8 | 29,741.5 | 21.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,662.6 | 29,713.7 | 21.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,419.5 | 562.5 | 22.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,134.5 | 549.5 | 22.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,800.5 | 622.0 | 22.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,952.5 | 538.5 | 22.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.5 | 527.0 | 22.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,122.5 | 541.0 | 22.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,855.5 | 518.5 | 22.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,500.5 | 546.5 | 22.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,880.0 | 562.5 | 22.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,858.0 | 560.0 | 22.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,136.5 | 571.5 | 22.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,168.0 | 567.0 | 23.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,804.0 | 590.5 | 23.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,200.0 | 564.5 | 23.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,583.5 | 578.0 | 23.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,813.0 | 545.0 | 23.51× faster |
| linspace | 3 elements | 4,508.3 | 191.3 | 23.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,551.0 | 574.0 | 23.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,838.5 | 538.5 | 23.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,728.0 | 573.0 | 23.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,485.5 | 559.0 | 24.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,675.0 | 563.0 | 24.29× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,637.1 | 936.6 | 25.24× faster |
| nansum | 3 elements, finite/NaN | 3,874.4 | 152.7 | 25.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,086.9 | 577.8 | 26.11× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,767.6 | 643.7 | 27.60× faster |
| allclose | 3 elements | 15,683.2 | 551.3 | 28.45× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,958.6 | 510.3 | 31.27× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,077.0 | 513.5 | 31.31× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,949.0 | 505.1 | 31.58× faster |
| isclose | 3 elements | 13,752.7 | 423.8 | 32.45× faster |
| unique | 3 elements | 7,603.0 | 217.0 | 35.04× faster |
| var | 3 elements | 8,601.9 | 239.4 | 35.92× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,014.3 | 371.0 | 37.77× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,046.9 | 371.8 | 37.78× faster |
| std | 3 elements | 9,518.1 | 238.5 | 39.91× faster |
| unique: axis=0, return index | 8 × 2 | 34,820.9 | 826.3 | 42.14× faster |
| unique: axis=0, return counts | 8 × 2 | 41,497.1 | 903.1 | 45.95× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,350.0 | 912.6 | 48.60× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,568.0 | 1,053.1 | 51.82× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 120,684.3 | 2,277.3 | 52.99× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,499.4 | 250.4 | 121.79× faster |
| 3D vector cross product | pre-existing rows | 14,745.1 | 118.0 | 124.94× faster |
| cross | 3 elements | 14,788.5 | 118.1 | 125.27× faster |
| Array protocol: repr | 3 int64 elements | 20,553.9 | 105.1 | 195.55× faster |
| coplanar | 4 points | 20,308.4 | 101.6 | 199.85× faster |
| coplanar | 1,024 points | 1,223,879.1 | 1,757.7 | 696.29× faster |
| get vector math | Python setting | — | 62.2 | — |
| set vector math | Python setting | — | 52.2 | — |
| vector math | Python setting | — | 1,135.0 | — |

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

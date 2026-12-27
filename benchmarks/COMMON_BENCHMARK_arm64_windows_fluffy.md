# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-26 15:23 Mountain Standard Time on **fluffy**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4578/5042**
Output reuse at or above 2.0× NumPy: **691/1372**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.61× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 421.5 | 2,166.2 | 5.14× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,700.0 | 88,340.0 | 3.73× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,160.0 | 40,920.0 | 3.37× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 50,000.0 | 3.31× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,700.0 | 41,200.0 | 3.24× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 46,940.0 | 3.19× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,040.0 | 44,420.0 | 3.16× slower |
| rint **NumPy wins** | 1,024 elements | 469.0 | 1,483.3 | 3.16× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,080.0 | 47,320.0 | 3.14× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,780.0 | 46,320.0 | 3.13× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 44,860.0 | 3.04× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,158.0 | 39,530.0 | 3.00× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,400.0 | 39,920.0 | 2.77× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,920.0 | 39,260.0 | 2.63× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,209.3 | 3,169.0 | 2.62× slower |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 850.0 | 2,223.8 | 2.62× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,215.0 | 3,176.5 | 2.61× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,228.0 | 3,169.2 | 2.58× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,235.2 | 3,165.0 | 2.56× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,700.0 | 35,100.0 | 2.56× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,244.5 | 3,175.5 | 2.55× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,243.3 | 3,168.8 | 2.55× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,560.0 | 39,340.0 | 2.53× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,480.0 | 41,400.0 | 2.51× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,900.0 | 37,240.0 | 2.50× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 31,600.0 | 2.45× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 31,500.0 | 2.45× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 36,420.0 | 2.44× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,156.2 | 12,597.8 | 2.44× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 428.5 | 1,046.0 | 2.44× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,258.6 | 12,619.0 | 2.40× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 26,083.8 | 62,528.5 | 2.40× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,240.0 | 31,320.0 | 2.37× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,280.0 | 33,580.0 | 2.35× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,520.0 | 38,460.0 | 2.33× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,500.0 | 31,420.0 | 2.33× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,360.0 | 33,300.0 | 2.32× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 15,957.2 | 36,331.5 | 2.28× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,139.6 | 11,682.8 | 2.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,720.0 | 31,000.0 | 2.26× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,760.0 | 30,440.0 | 2.21× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,060.0 | 33,140.0 | 2.20× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 11,100.0 | 2.18× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,260.0 | 37,120.0 | 2.15× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,880.0 | 33,960.0 | 2.14× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,540.0 | 35,220.0 | 2.13× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,660.0 | 33,120.0 | 2.11× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,766.5 | 7,743.0 | 2.06× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 30,640.0 | 2.03× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,100.0 | 26,440.0 | 2.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,806.5 | 7,666.8 | 2.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,600.0 | 33,340.0 | 2.01× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 10,200.0 | 2.00× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,720.0 | 31,360.0 | 1.99× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,474.8 | 2,930.5 | 1.99× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,240.0 | 25,760.0 | 1.95× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,380.0 | 29,720.0 | 1.93× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,955.5 | 3,770.0 | 1.93× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,840.0 | 32,400.0 | 1.92× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,901.5 | 7,492.0 | 1.92× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,278.4 | 10,077.6 | 1.91× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,520.0 | 36,980.0 | 1.89× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,940.0 | 26,400.0 | 1.89× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,973.2 | 3,722.2 | 1.89× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 16,719.2 | 31,526.8 | 1.89× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 28,020.0 | 1.88× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,620.0 | 31,240.0 | 1.88× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,380.0 | 30,780.0 | 1.88× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,300.0 | 32,500.0 | 1.88× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 16,151.5 | 30,290.0 | 1.88× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,317.5 | 30,159.0 | 1.85× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,357.5 | 30,151.3 | 1.84× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,440.0 | 72,240.0 | 1.83× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,740.0 | 23,240.0 | 1.82× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,960.0 | 30,620.0 | 1.81× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,440.0 | 27,860.0 | 1.80× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,980.0 | 27,000.0 | 1.80× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,200.0 | 28,980.0 | 1.79× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,986.5 | 8,823.8 | 1.77× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,836.9 | 6,776.2 | 1.77× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,160.0 | 23,180.0 | 1.76× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,320.0 | 40,940.0 | 1.76× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,380.0 | 30,500.0 | 1.75× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,025.7 | 8,795.8 | 1.75× slower |
| round **NumPy wins** | 1,024 elements | 846.2 | 1,480.4 | 1.75× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 20,700.0 | 35,540.0 | 1.72× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,220.0 | 41,420.0 | 1.71× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,360.0 | 27,700.0 | 1.69× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,560.0 | 29,660.0 | 1.69× slower |
| around **NumPy wins** | 1,024 elements | 892.5 | 1,507.2 | 1.69× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,640.0 | 29,680.0 | 1.68× slower |
| interp **NumPy wins** | 1,024 elements | 4,862.7 | 8,153.0 | 1.68× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,820.0 | 26,520.0 | 1.68× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 38,240.0 | 63,640.0 | 1.66× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,314.7 | 2,181.7 | 1.66× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,840.0 | 40,900.0 | 1.65× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,900.0 | 27,780.0 | 1.64× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,540.0 | 36,900.0 | 1.64× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,240.0 | 24,820.0 | 1.63× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,000.0 | 37,140.0 | 1.61× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,300.0 | 37,620.0 | 1.61× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,760.0 | 36,620.0 | 1.61× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.5 | 708.5 | 1.60× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,640.0 | 39,540.0 | 1.60× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,314.0 | 2,107.6 | 1.60× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,000.0 | 36,780.0 | 1.60× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,440.0 | 23,060.0 | 1.60× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 18,660.0 | 29,760.0 | 1.59× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.0 | 708.0 | 1.59× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 454.0 | 722.0 | 1.59× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 705.0 | 1.59× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,531.3 | 8,791.7 | 1.59× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,020.0 | 25,400.0 | 1.59× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,260.0 | 28,940.0 | 1.58× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,333.6 | 2,100.8 | 1.58× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,840.0 | 31,120.0 | 1.57× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,400.0 | 27,100.0 | 1.56× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,834.0 | 7,522.2 | 1.56× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,580.0 | 36,680.0 | 1.56× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,051.7 | 7,838.0 | 1.55× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,240.0 | 38,980.0 | 1.54× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,431.5 | 2,208.5 | 1.54× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,860.0 | 22,920.0 | 1.54× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,697.0 | 8,782.1 | 1.54× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 47,880.0 | 73,520.0 | 1.54× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,260.0 | 38,740.0 | 1.53× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,220.0 | 26,360.0 | 1.53× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,860.0 | 24,220.0 | 1.53× slower |
| trunc **NumPy wins** | 1,024 elements | 480.5 | 731.7 | 1.52× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,220.0 | 33,680.0 | 1.52× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 672.0 | 1.51× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,060.0 | 24,160.0 | 1.50× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 666.5 | 1.50× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,241.5 | 7,850.0 | 1.50× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 471.0 | 704.5 | 1.50× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,000.0 | 35,840.0 | 1.49× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,460.2 | 18,558.5 | 1.49× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 479.0 | 711.0 | 1.48× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,223.8 | 7,739.5 | 1.48× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 13,107.5 | 19,408.3 | 1.48× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,900.0 | 35,380.0 | 1.48× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,140.0 | 34,220.0 | 1.48× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 6,200.0 | 1.48× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,418.1 | 2,087.8 | 1.47× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,280.0 | 37,180.0 | 1.47× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 330.0 | 480.0 | 1.45× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 48,160.0 | 69,980.0 | 1.45× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,347.7 | 7,767.2 | 1.45× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,780.0 | 53,400.0 | 1.45× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 5,800.0 | 1.45× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 26,740.0 | 38,500.0 | 1.44× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 26,080.0 | 37,540.0 | 1.44× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,820.0 | 28,440.0 | 1.43× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,312.3 | 11,927.3 | 1.43× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,750.7 | 5,381.5 | 1.43× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 329.7 | 472.7 | 1.43× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,456.0 | 12,111.2 | 1.43× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,417.4 | 12,006.5 | 1.43× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,421.1 | 2,019.7 | 1.42× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,472.8 | 12,033.2 | 1.42× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,760.0 | 33,740.0 | 1.42× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 46,160.0 | 65,500.0 | 1.42× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,408.4 | 11,912.1 | 1.42× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,714.9 | 8,072.9 | 1.41× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 3,133.3 | 4,425.0 | 1.41× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.0 | 74.8 | 1.41× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.1 | 74.8 | 1.41× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 35,300.0 | 49,666.7 | 1.41× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,490.0 | 11,942.8 | 1.41× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 459.0 | 641.5 | 1.40× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 459.5 | 641.5 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,460.0 | 20,140.0 | 1.39× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,880.0 | 55,440.0 | 1.39× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,434.9 | 11,669.4 | 1.38× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,451.3 | 11,657.2 | 1.38× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 4,000.0 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 4,000.0 | 1.38× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 29,205.7 | 40,155.8 | 1.37× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 28,580.0 | 39,280.0 | 1.37× slower |
| random.seed **NumPy wins** | seed value | 1,504.2 | 2,063.2 | 1.37× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,416.0 | 11,539.5 | 1.37× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,418.8 | 11,539.9 | 1.37× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,451.3 | 11,564.6 | 1.37× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,437.1 | 11,527.7 | 1.37× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,233.3 | 23,533.3 | 1.37× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 50,560.0 | 68,920.0 | 1.36× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,040.0 | 21,780.0 | 1.36× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,800.0 | 20,080.0 | 1.36× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 33,533.3 | 45,300.0 | 1.35× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 2,115.0 | 2,850.0 | 1.35× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,517.9 | 2,044.3 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 440.5 | 592.5 | 1.35× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,200.0 | 23,066.7 | 1.34× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,966.6 | 7,989.5 | 1.34× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 442.0 | 591.0 | 1.34× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 56,620.0 | 75,620.0 | 1.34× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,220.0 | 21,640.0 | 1.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 4,000.0 | 1.33× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 477.0 | 635.5 | 1.33× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,583.3 | 12,766.7 | 1.33× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 479.5 | 638.5 | 1.33× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 503.5 | 666.0 | 1.32× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,605.8 | 7,411.2 | 1.32× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 478.5 | 631.5 | 1.32× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.5 | 586.0 | 1.32× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 506.0 | 667.0 | 1.32× slower |
| Arguments: round negative decimals **NumPy wins** | 512 × 3, float64 | 2,280.0 | 3,000.0 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,640.0 | 11,354.6 | 1.31× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 460.0 | 604.5 | 1.31× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 475.0 | 623.5 | 1.31× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 481.5 | 632.0 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 4,200.0 | 1.31× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 499.5 | 654.5 | 1.31× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,608.2 | 11,279.2 | 1.31× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 498.0 | 652.0 | 1.31× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,637.1 | 11,296.3 | 1.31× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,694.1 | 11,364.8 | 1.31× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,300.0 | 3,005.0 | 1.31× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 477.5 | 623.5 | 1.31× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,649.0 | 11,264.0 | 1.30× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 6,121.2 | 7,966.5 | 1.30× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,690.8 | 11,302.6 | 1.30× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,639.1 | 11,220.8 | 1.30× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,784.3 | 11,401.5 | 1.30× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,663.5 | 11,239.7 | 1.30× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,680.2 | 11,255.6 | 1.30× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,733.8 | 11,316.7 | 1.30× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,427.3 | 7,018.2 | 1.29× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,479.4 | 1,912.2 | 1.29× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,083.3 | 11,650.0 | 1.28× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,793.2 | 11,272.6 | 1.28× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,880.0 | 31,880.0 | 1.28× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,381.3 | 4,287.1 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 440.5 | 556.0 | 1.26× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 25,366.7 | 1.26× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,200.0 | 25,366.7 | 1.26× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,500.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,640.0 | 20,760.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,560.0 | 18,120.0 | 1.24× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 442.5 | 550.5 | 1.24× slower |
| left shift **NumPy wins** | 1,024 elements | 544.4 | 676.4 | 1.24× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,560.0 | 18,000.0 | 1.24× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 61,700.0 | 76,100.0 | 1.23× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 461.0 | 568.5 | 1.23× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 462.0 | 569.0 | 1.23× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,600.0 | 1.23× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,958.7 | 7,327.1 | 1.23× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,548.3 | 6,813.5 | 1.23× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,666.7 | 71,933.3 | 1.23× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 33,840.0 | 41,480.0 | 1.23× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,620.0 | 17,920.0 | 1.23× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 439.0 | 537.0 | 1.22× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 17,160.0 | 20,980.0 | 1.22× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,140.0 | 19,700.0 | 1.22× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 440.0 | 536.5 | 1.22× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 466.0 | 567.5 | 1.22× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,190.9 | 6,309.1 | 1.22× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,720.0 | 17,880.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 458.0 | 556.0 | 1.21× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 543.5 | 1.21× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 24,520.0 | 29,740.0 | 1.21× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,590.6 | 6,774.8 | 1.21× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,081.0 | 3,719.0 | 1.21× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,075.0 | 8,537.5 | 1.21× slower |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 398.0 | 479.8 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 456.0 | 549.5 | 1.21× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,075.0 | 8,525.0 | 1.20× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 446.5 | 537.5 | 1.20× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 449.5 | 541.0 | 1.20× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,057.3 | 7,286.8 | 1.20× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,520.0 | 19,840.0 | 1.20× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,657.3 | 6,774.1 | 1.20× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,860.0 | 38,140.0 | 1.20× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,787.5 | 3,320.8 | 1.19× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,166.7 | 23,966.7 | 1.19× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,200.0 | 24,000.0 | 1.19× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 475.5 | 562.5 | 1.18× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 59,980.0 | 70,400.0 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.0 | 516.0 | 1.17× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,315.1 | 9,713.4 | 1.17× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,900.0 | 1.17× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 544.4 | 633.3 | 1.16× slower |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 412.0 | 478.8 | 1.16× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,428.5 | 2,809.8 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 460.5 | 532.5 | 1.16× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 4,500.0 | 1.15× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 468.5 | 540.5 | 1.15× slower |
| Array method: min **NumPy wins** | 1,024 elements | 521.8 | 600.9 | 1.15× slower |
| right shift **NumPy wins** | 1,024 elements | 541.2 | 621.4 | 1.15× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,299.2 | 3,776.6 | 1.14× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 489.0 | 558.5 | 1.14× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,240.7 | 9,411.8 | 1.14× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 464.5 | 530.5 | 1.14× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,137.5 | 13,850.0 | 1.14× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,651.3 | 6,447.1 | 1.14× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.5 | 503.5 | 1.14× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 505.0 | 1.14× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 517.5 | 588.5 | 1.14× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 444.5 | 505.0 | 1.14× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,324.4 | 9,451.5 | 1.14× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,560.0 | 27,880.0 | 1.14× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,592.2 | 6,347.9 | 1.14× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 493.5 | 560.0 | 1.13× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 13,700.0 | 1.13× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 449.0 | 509.0 | 1.13× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,318.2 | 9,428.2 | 1.13× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 519.0 | 587.5 | 1.13× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,364.8 | 9,457.7 | 1.13× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,306.3 | 9,385.2 | 1.13× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,340.3 | 9,414.1 | 1.13× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,087.5 | 13,637.5 | 1.13× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,112.5 | 13,662.5 | 1.13× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 553.0 | 623.5 | 1.13× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 57,300.3 | 64,371.0 | 1.12× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 924.8 | 1,038.7 | 1.12× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 531.5 | 597.0 | 1.12× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,381.5 | 9,411.8 | 1.12× slower |
| tan **NumPy wins** | 1,024 elements | 3,750.2 | 4,199.9 | 1.12× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 454.0 | 508.0 | 1.12× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,112.5 | 13,537.5 | 1.12× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,100.0 | 13,512.5 | 1.12× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 477.5 | 532.5 | 1.12× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,775.0 | 3,087.5 | 1.11× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,150.0 | 13,512.5 | 1.11× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 450.0 | 500.0 | 1.11× slower |
| Array method: max **NumPy wins** | 1,024 elements | 515.9 | 571.2 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 457.5 | 506.5 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 482.5 | 533.5 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,285.7 | 9,157.1 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,300.0 | 9,171.4 | 1.10× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,791.3 | 6,397.1 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 459.0 | 506.5 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 459.5 | 506.5 | 1.10× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 484.0 | 533.5 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 39,280.0 | 43,040.0 | 1.10× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 558.4 | 611.8 | 1.10× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 278.5 | 304.7 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 38,400.0 | 41,920.0 | 1.09× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,038.1 | 3,309.5 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 473.5 | 515.0 | 1.09× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 16,833.3 | 18,283.3 | 1.09× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 496.5 | 539.0 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 464.0 | 503.5 | 1.09× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,966.7 | 17,316.7 | 1.08× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,983.3 | 17,300.0 | 1.08× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 16,850.0 | 18,233.3 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 502.5 | 543.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,203.5 | 3,460.9 | 1.08× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 344.0 | 371.2 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 467.0 | 503.0 | 1.08× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 16,766.7 | 18,050.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,651.6 | 2,853.9 | 1.08× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 383.0 | 412.0 | 1.08× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,457.0 | 13,398.5 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 505.0 | 543.0 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 473.0 | 508.0 | 1.07× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,950.0 | 17,116.7 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 497.0 | 533.0 | 1.07× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,966.7 | 17,116.7 | 1.07× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed, column-major output | 276.8 | 296.5 | 1.07× slower |
| Strided predicates: isnan **NumPy wins** | 16 × 8, float64, transposed, column-major output | 275.7 | 295.0 | 1.07× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 10,043.3 | 10,742.8 | 1.07× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 474.0 | 507.0 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 476.0 | 509.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 80.5 | 86.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,700.0 | 10,350.0 | 1.07× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 345.3 | 368.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 80.2 | 85.5 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 499.5 | 529.0 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 37,080.0 | 39,260.0 | 1.06× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 818.7 | 865.0 | 1.06× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,565.5 | 4,820.3 | 1.06× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,472.0 | 1,554.0 | 1.06× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 364.5 | 384.5 | 1.05× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 361.0 | 380.2 | 1.05× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,464.0 | 1,542.0 | 1.05× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,319.0 | 3,495.2 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 481.5 | 507.0 | 1.05× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,335.4 | 8,775.0 | 1.05× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 363.0 | 382.0 | 1.05× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,319.0 | 3,490.5 | 1.05× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 482.0 | 506.5 | 1.05× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 393.0 | 412.5 | 1.05× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 363.5 | 381.5 | 1.05× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,464.0 | 1,536.0 | 1.05× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,466.0 | 1,538.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 458.5 | 481.0 | 1.05× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,422.5 | 8,829.2 | 1.05× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 384.0 | 401.5 | 1.05× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,385.7 | 8,765.6 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 574.0 | 600.0 | 1.05× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,478.3 | 8,860.0 | 1.05× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 366.3 | 382.0 | 1.04× slower |
| Contour: isfinite all **NumPy wins** | 4,096 elements | 1,231.3 | 1,283.3 | 1.04× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 364.5 | 379.5 | 1.04× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 391.7 | 407.8 | 1.04× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 387.0 | 402.8 | 1.04× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 363.0 | 377.7 | 1.04× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 271.5 | 282.5 | 1.04× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 363.5 | 378.0 | 1.04× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 481.5 | 500.5 | 1.04× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 32,960.0 | 34,240.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 2,700.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 2,700.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 2,700.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 2,700.0 | 1.04× slower |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 412.0 | 426.8 | 1.04× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 366.5 | 379.5 | 1.04× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 366.7 | 379.7 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,700.0 | 1.04× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,290.2 | 3,404.7 | 1.03× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 367.5 | 380.2 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,000.0 | 10,300.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,900.0 | 1.03× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 370.2 | 381.0 | 1.03× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,816.5 | 7,012.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 456.0 | 469.0 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 63,456.0 | 65,230.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 481.5 | 494.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,700.0 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,671.7 | 8,883.8 | 1.02× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,711.6 | 10,972.4 | 1.02× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,646.2 | 8,854.2 | 1.02× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,184.0 | 2,233.0 | 1.02× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,190.0 | 2,238.8 | 1.02× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 209,117.2 | 213,695.0 | 1.02× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,934.0 | 9,124.5 | 1.02× slower |
| Column-major output: multiply **NumPy wins** | 15 × 9, float64, transposed | 371.2 | 379.0 | 1.02× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 533.5 | 544.5 | 1.02× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,332.7 | 7,477.0 | 1.02× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,490.5 | 28,027.5 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 461.0 | 470.0 | 1.02× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 16,816.7 | 17,133.3 | 1.02× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 371.5 | 378.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 9 | 3,152.4 | 3,209.5 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,806.5 | 9,983.5 | 1.02× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 64,362.0 | 65,428.0 | 1.02× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 44,300.0 | 45,033.3 | 1.02× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 380.0 | 386.2 | 1.02× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 349.3 | 354.7 | 1.02× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 388.3 | 394.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 9 | 3,147.6 | 3,195.2 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 531.0 | 539.0 | 1.02× slower |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 316.5 | 321.2 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 371.3 | 375.5 | 1.01× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 381.2 | 385.5 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 464.5 | 469.5 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 465.5 | 470.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,850.0 | 6,907.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,856.5 | 6,913.1 | 1.01× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 400.7 | 404.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 13,900.0 | 1.01× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,244.0 | 9,310.0 | 1.01× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 371.0 | 373.3 | 1.01× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,733.3 | 41,866.7 | 1.00× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,200.0 | 45,333.3 | 1.00× slower |
| Column-major output: sqrt **NumPy wins** | 15 × 9, float64, transposed | 367.5 | 368.5 | 1.00× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 375.8 | 376.8 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 62,488.0 | 62,628.0 | 1.00× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 62,462.0 | 62,524.0 | 1.00× slower |
| divide: rank 1, same shape, allocate **NumPy wins** | 300,000, float64 | 81,810.0 | 81,882.0 | 1.00× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 396.5 | 396.5 | 1.00× slower |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,700.0 | 19,700.0 | same speed |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 301.0 | 301.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | 1.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 55.3 | 55.2 | 1.00× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 373.8 | 373.2 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,410.7 | 10,396.2 | 1.00× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 347.0 | 346.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,302.0 | 9,288.0 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 37,940.0 | 37,860.0 | 1.00× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 471.0 | 470.0 | 1.00× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 63,092.0 | 62,952.0 | 1.00× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 63,214.0 | 63,068.0 | 1.00× faster |
| Column-major output: add | 16 × 8, float64, transposed | 376.5 | 375.5 | 1.00× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 342.5 | 341.5 | 1.00× faster |
| integer operator.positive | 1,024 elements, int64 | 456.3 | 454.8 | 1.00× faster |
| log10 | 1,024 elements | 4,726.2 | 4,700.7 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,722.6 | 10,662.2 | 1.01× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 375.8 | 373.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,462.8 | 4,435.2 | 1.01× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 81,486.0 | 80,950.0 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,838.3 | 8,777.7 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 64,840.0 | 64,394.0 | 1.01× faster |
| arcsinh | 1,024 elements | 6,743.5 | 6,695.8 | 1.01× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,972.7 | 8,909.1 | 1.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,776.2 | 2,755.5 | 1.01× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 500.0 | 496.0 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,346.8 | 8,276.8 | 1.01× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 468.0 | 464.0 | 1.01× faster |
| ascontiguousarray | 3 elements | 84.0 | 83.3 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 83.8 | 83.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,142.3 | 7,078.3 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 63,504.0 | 62,908.0 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,758.0 | 9,662.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,850.0 | 14,700.0 | 1.01× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 204,745.2 | 202,507.5 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 569.5 | 562.5 | 1.01× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 380.3 | 375.5 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,340.0 | 8,234.0 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,628.0 | 26,286.5 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,895.1 | 8,778.2 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,902.0 | 7,792.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,687.1 | 8,561.5 | 1.01× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,350.0 | 8,226.0 | 1.02× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 376.3 | 370.5 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,250.0 | 9,108.0 | 1.02× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,860.0 | 7,734.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 35,460.0 | 34,880.0 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,922.0 | 7,792.0 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,906.0 | 7,774.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,700.0 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,900.0 | 7,766.0 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,762.0 | 9,594.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,070.0 | 10,871.2 | 1.02× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,609.8 | 8,454.7 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,918.0 | 7,774.0 | 1.02× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,890.0 | 7,746.0 | 1.02× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 379.0 | 371.7 | 1.02× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 399.2 | 391.5 | 1.02× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,882.0 | 7,728.0 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,302.0 | 9,118.0 | 1.02× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 378.2 | 370.7 | 1.02× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,934.0 | 7,776.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 496.0 | 486.0 | 1.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,970.5 | 6,828.5 | 1.02× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,850.0 | 7,688.0 | 1.02× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,713.0 | 8,532.4 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,057.0 | 6,908.2 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 472.5 | 462.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,700.0 | 1.02× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,684.4 | 8,495.5 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,154.0 | 6,018.7 | 1.02× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.8 | 3,219.1 | 1.02× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 407.3 | 398.2 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,606.8 | 8,415.8 | 1.02× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 356.5 | 348.5 | 1.02× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 378.8 | 370.2 | 1.02× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,690.1 | 8,493.4 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 61,346.0 | 59,950.0 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,338.5 | 7,170.5 | 1.02× faster |
| Column-major output: add | 16 × 8, int64, transposed | 379.7 | 371.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 8,400.0 | 1.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,033.3 | 48,866.7 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 551.5 | 538.5 | 1.02× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,687.4 | 8,479.1 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,709.3 | 8,498.1 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 474.0 | 462.5 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 472.5 | 461.0 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 66,060.0 | 64,380.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,480.0 | 5,338.8 | 1.03× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 134,460.0 | 130,940.0 | 1.03× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 411.3 | 400.2 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,179.5 | 5,039.3 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 461.5 | 449.0 | 1.03× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,990.9 | 8,745.5 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,000.0 | 7,776.0 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,918.0 | 7,696.0 | 1.03× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 347.0 | 337.3 | 1.03× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,730.8 | 8,484.4 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 81,228.0 | 78,928.0 | 1.03× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,256.0 | 8,020.0 | 1.03× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,914.0 | 7,684.0 | 1.03× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,162.4 | 10,835.5 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 8,356.0 | 8,108.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,150.0 | 14,700.0 | 1.03× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 472.5 | 458.0 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,509.2 | 4,369.0 | 1.03× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,478.5 | 4,338.7 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 6,200.0 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,504.2 | 4,362.3 | 1.03× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,436.4 | 9,136.4 | 1.03× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,861.6 | 8,578.6 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,166.0 | 4,030.7 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,700.0 | 1.03× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,733.7 | 8,443.8 | 1.03× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,481.8 | 9,163.6 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.0 | 1.03× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,132.0 | 9,782.0 | 1.04× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,147.4 | 8,830.7 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,478.0 | 8,184.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 575.5 | 555.5 | 1.04× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,000.0 | 39,566.7 | 1.04× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,777.1 | 1,714.6 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,700.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,900.0 | 1.04× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 336.5 | 324.5 | 1.04× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,753.1 | 8,440.7 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 475.0 | 458.0 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 502.0 | 484.0 | 1.04× faster |
| integer positive | 1,024 elements, int64 | 436.0 | 419.9 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 472.5 | 454.5 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 505.5 | 486.0 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 475.0 | 456.5 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,984.0 | 9,590.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 479.5 | 460.5 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,300.0 | 38,700.0 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 477.5 | 458.5 | 1.04× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 586.5 | 562.5 | 1.04× faster |
| sinh | 1,024 elements | 4,944.5 | 4,738.8 | 1.04× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,721.8 | 8,358.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,100.0 | 1.05× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 64,080.0 | 61,310.0 | 1.05× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,190.9 | 8,790.9 | 1.05× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 476.0 | 455.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 531.5 | 508.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,600.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 482.5 | 461.0 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 481.0 | 459.5 | 1.05× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,548.0 | 9,120.0 | 1.05× faster |
| arccos | 1,024 elements | 4,272.2 | 4,080.2 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,973.2 | 5,701.9 | 1.05× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,299.5 | 3,146.5 | 1.05× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 382.0 | 364.0 | 1.05× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,974.8 | 5,691.8 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,433.3 | 23,266.7 | 1.05× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 87,594.0 | 83,388.0 | 1.05× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,245.7 | 16,411.5 | 1.05× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,570.0 | 9,106.0 | 1.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.8 | 2,687.5 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 484.0 | 460.0 | 1.05× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,700.0 | 9,218.2 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,396.5 | 3,227.7 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 425.5 | 1.05× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,542.0 | 9,062.0 | 1.05× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,566.0 | 9,082.0 | 1.05× faster |
| where | 1,024 elements | 1,145.0 | 1,086.6 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 9,300.0 | 1.05× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 487.5 | 462.5 | 1.05× faster |
| log1p | 1,024 elements | 4,879.0 | 4,626.8 | 1.05× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 344.8 | 326.7 | 1.06× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 349.5 | 331.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 197.6 | 187.2 | 1.06× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 20,500.0 | 19,416.7 | 1.06× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,558.0 | 9,052.0 | 1.06× faster |
| sin | 1,024 elements | 4,171.6 | 3,949.8 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,046.0 | 9,504.0 | 1.06× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,006.6 | 5,682.5 | 1.06× faster |
| integer absolute | 1,024 elements, int64 | 435.8 | 412.2 | 1.06× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,025.4 | 5,698.7 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,466.7 | 46,766.7 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,600.0 | 1.06× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,550.0 | 9,024.0 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,710.5 | 11,064.0 | 1.06× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,542.0 | 9,012.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,219.0 | 5,872.5 | 1.06× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,112.0 | 9,548.0 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 537.5 | 507.5 | 1.06× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,121.7 | 5,779.8 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,900.0 | 8,400.0 | 1.06× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,981.2 | 5,644.8 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,666.7 | 23,266.7 | 1.06× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 100,860.0 | 95,120.0 | 1.06× faster |
| Array method: tolist | 3 elements | 103.6 | 97.7 | 1.06× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,670.0 | 2,517.5 | 1.06× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,936.0 | 2,767.3 | 1.06× faster |
| integer abs | 1,024 elements, int64 | 437.5 | 412.3 | 1.06× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,568.0 | 9,006.0 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 489.0 | 460.0 | 1.06× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 39,200.0 | 36,866.7 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 7,900.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,255.2 | 4,000.2 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,192.5 | 8,625.5 | 1.07× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 49,900.0 | 46,766.7 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,600.0 | 7,122.0 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 494.5 | 463.0 | 1.07× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,606.0 | 8,994.0 | 1.07× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,800.0 | 255,400.0 | 1.07× faster |
| Contour: add row in-place | 32 × 3, float64 | 574.5 | 537.5 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,880.0 | 2,690.0 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 499.0 | 466.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 25,100.0 | 23,433.3 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,148.0 | 9,474.0 | 1.07× faster |
| arctan | 1,024 elements | 3,623.7 | 3,380.7 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,250.0 | 1.07× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,506.7 | 11,665.8 | 1.07× faster |
| Contour: add row in-place | 31 × 3, float64 | 576.5 | 537.5 | 1.07× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,466.7 | 252,066.7 | 1.07× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,792.0 | 9,118.0 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,700.0 | 9,024.0 | 1.07× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 66,016.0 | 61,414.0 | 1.07× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,410.0 | 2,240.0 | 1.08× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 10,246.0 | 9,520.0 | 1.08× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,756.0 | 9,064.0 | 1.08× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,214.3 | 4,842.9 | 1.08× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 354.2 | 329.0 | 1.08× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,850.0 | 18,433.3 | 1.08× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,466.7 | 18,066.7 | 1.08× faster |
| Contour: add row in-place | 36 × 2, float64 | 579.5 | 537.5 | 1.08× faster |
| log2 | 1,024 elements | 3,149.5 | 2,919.8 | 1.08× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 345.0 | 319.8 | 1.08× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 10,266.0 | 9,510.0 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,500.0 | 1.08× faster |
| Contour: bound column add | 1,000 × 2, float64 | 557.0 | 515.5 | 1.08× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,304.8 | 4,909.5 | 1.08× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,963.6 | 8,290.9 | 1.08× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 42,900.0 | 39,666.7 | 1.08× faster |
| log | 1,024 elements | 3,170.7 | 2,927.8 | 1.08× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,250.5 | 6,694.0 | 1.08× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,715.0 | 2,505.0 | 1.08× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 135,666.7 | 125,166.7 | 1.08× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,713.0 | 2,502.5 | 1.08× faster |
| Array method: transpose | 3 elements | 186.3 | 171.7 | 1.08× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,400.0 | 36,300.0 | 1.09× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,806.0 | 9,034.0 | 1.09× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,833.3 | 18,250.0 | 1.09× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,538.1 | 5,095.2 | 1.09× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 94,994.0 | 87,314.0 | 1.09× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,812.5 | 4,420.8 | 1.09× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,495.4 | 1,372.3 | 1.09× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,400.0 | 62,733.3 | 1.09× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,990.9 | 8,236.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.5 | 75.5 | 1.09× faster |
| expm1 | 1,024 elements | 3,013.5 | 2,759.2 | 1.09× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,402.9 | 8,605.7 | 1.09× faster |
| minimum | 35,937 × 1, float64 | 9,562.0 | 8,748.3 | 1.09× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,733.3 | 33,600.0 | 1.09× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,000.0 | 125,300.0 | 1.09× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,466.7 | 30,600.0 | 1.09× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,445.5 | 8,636.4 | 1.09× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 351.5 | 321.2 | 1.09× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,527.3 | 8,700.0 | 1.10× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 21,033.3 | 19,200.0 | 1.10× faster |
| isfinite | 1,024 elements | 438.2 | 400.0 | 1.10× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,872.0 | 9,008.0 | 1.10× faster |
| Contour: add row in-place | 40 × 2, float64 | 590.5 | 538.5 | 1.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,015.6 | 1,837.9 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,355.0 | 6,705.0 | 1.10× faster |
| cos | 1,024 elements | 2,887.4 | 2,631.4 | 1.10× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 35,333.3 | 32,200.0 | 1.10× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,700.0 | 62,600.0 | 1.10× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,130.5 | 13,784.0 | 1.10× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,272.4 | 8,438.4 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,699.2 | 3,366.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,709.0 | 3,370.7 | 1.10× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,428.6 | 4,933.3 | 1.10× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,066.7 | 33,666.7 | 1.10× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,364.8 | 8,504.3 | 1.10× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,816.7 | 4,370.8 | 1.10× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 85,934.0 | 77,912.0 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 85,542.0 | 77,552.0 | 1.10× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,795.8 | 4,345.8 | 1.10× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,309.5 | 4,809.5 | 1.10× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,233.3 | 31,900.0 | 1.10× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 35,720.0 | 32,340.0 | 1.10× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,181.8 | 8,309.1 | 1.11× faster |
| Contour: add row in-place | 47 × 2, float64 | 604.5 | 547.0 | 1.11× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 44,900.0 | 40,600.0 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,102.3 | 8,230.1 | 1.11× faster |
| Contour: add row in-place | 48 × 2, float64 | 609.5 | 551.0 | 1.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,993.4 | 1,801.6 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 415.5 | 375.5 | 1.11× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,300.0 | 31,900.0 | 1.11× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 17,966.7 | 1.11× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,412.1 | 3,078.9 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,266.7 | 31,800.0 | 1.11× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 20,433.3 | 18,416.7 | 1.11× faster |
| fmin | 1,024 elements | 551.0 | 496.5 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,900.0 | 29,600.0 | 1.11× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,505.0 | 3,153.2 | 1.11× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,233.3 | 15,500.0 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 411.5 | 370.0 | 1.11× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 18,800.0 | 16,900.0 | 1.11× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,709.1 | 8,727.3 | 1.11× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 41,220.0 | 37,040.0 | 1.11× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 889.5 | 799.2 | 1.11× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 428.5 | 385.0 | 1.11× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 38,733.3 | 34,800.0 | 1.11× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,100.0 | 83,566.7 | 1.11× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,390.5 | 4,838.1 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,033.3 | 33,233.3 | 1.11× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 426.0 | 382.3 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,200.0 | 31,566.7 | 1.12× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 580.0 | 520.0 | 1.12× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,233.3 | 31,533.3 | 1.12× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,266.7 | 31,533.3 | 1.12× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,266.7 | 15,433.3 | 1.12× faster |
| exp | 1,024 elements | 2,327.5 | 2,080.3 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 92,866.7 | 82,966.7 | 1.12× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 20,616.7 | 18,416.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.5 | 83.5 | 1.12× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 26,366.7 | 23,533.3 | 1.12× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,383.3 | 17,300.0 | 1.12× faster |
| integer operator.absolute | 1,024 elements, int64 | 476.0 | 424.6 | 1.12× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,660.0 | 1,480.0 | 1.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,400.0 | 83,233.3 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,984.0 | 1,768.0 | 1.12× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 48,600.0 | 43,300.0 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 415.2 | 369.7 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 296.9 | 264.1 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,566.7 | 83,166.7 | 1.13× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,204.8 | 4,623.8 | 1.13× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,804.2 | 4,266.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,237.2 | 52,587.2 | 1.13× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,700.0 | 68,066.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 60,345.0 | 53,549.8 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,933.3 | 82,466.7 | 1.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,100.0 | 8,075.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 89,900.0 | 79,766.7 | 1.13× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 105,820.0 | 93,780.0 | 1.13× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 427.8 | 379.0 | 1.13× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,266.7 | 35,666.7 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 429.0 | 379.7 | 1.13× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,237.5 | 8,175.0 | 1.13× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 94,064.0 | 83,240.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,966.7 | 83,133.3 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 220.4 | 195.0 | 1.13× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,366.7 | 34,800.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,233.3 | 42,633.3 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,535.9 | 8,425.8 | 1.13× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 81,200.0 | 71,733.3 | 1.13× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 323.0 | 285.2 | 1.13× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 92,684.0 | 81,820.0 | 1.13× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 464.5 | 410.0 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.0 | 390.0 | 1.13× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,219.0 | 4,604.8 | 1.13× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,185.7 | 4,571.4 | 1.13× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 425.3 | 374.8 | 1.13× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.0 | 286.2 | 1.14× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,820.0 | 24,500.0 | 1.14× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,704.2 | 4,141.7 | 1.14× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,200.0 | 35,366.7 | 1.14× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,466.7 | 35,600.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 90,900.0 | 79,966.7 | 1.14× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,433.3 | 35,566.7 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 42,566.7 | 37,433.3 | 1.14× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.0 | 282.0 | 1.14× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 81,600.0 | 71,666.7 | 1.14× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.8 | 287.7 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,214.3 | 4,576.2 | 1.14× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,557.5 | 5,753.5 | 1.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,075.0 | 26,352.7 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,567.6 | 8,365.6 | 1.14× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 65,660.0 | 57,400.0 | 1.14× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 18,766.7 | 16,400.0 | 1.14× faster |
| Contour: column slice add | 1,000 × 2, float64 | 815.0 | 712.0 | 1.14× faster |
| Contour: minimum identical | 16,384 elements | 4,075.0 | 3,558.3 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,800.0 | 38,233.3 | 1.15× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 329.5 | 287.5 | 1.15× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 331.0 | 288.8 | 1.15× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 389.0 | 1.15× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,575.0 | 8,350.0 | 1.15× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,720.8 | 4,116.7 | 1.15× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,500.0 | 23,980.0 | 1.15× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,004.5 | 875.7 | 1.15× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,337.5 | 8,137.5 | 1.15× faster |
| fmin.different | 1,024 elements | 545.5 | 475.3 | 1.15× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,500.0 | 66,633.3 | 1.15× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,741.7 | 4,129.2 | 1.15× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.7 | 282.7 | 1.15× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,400.0 | 35,166.7 | 1.15× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,433.3 | 35,166.7 | 1.15× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,066.7 | 7,883.3 | 1.15× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 326.5 | 283.7 | 1.15× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,466.7 | 35,166.7 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,165.0 | 39,237.2 | 1.15× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,100.0 | 34,833.3 | 1.15× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 42,633.3 | 37,033.3 | 1.15× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 489.5 | 425.0 | 1.15× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.8 | 282.7 | 1.15× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,478.2 | 11,697.5 | 1.15× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 296.8 | 1.15× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,745.8 | 4,116.7 | 1.15× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 516.5 | 448.0 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,826.0 | 2,451.0 | 1.15× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.5 | 280.2 | 1.15× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 344.0 | 298.0 | 1.15× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,583.3 | 8,300.0 | 1.15× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,366.7 | 66,966.7 | 1.16× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 490.5 | 424.5 | 1.16× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 490.5 | 424.0 | 1.16× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 490.0 | 423.5 | 1.16× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,400.0 | 117,866.7 | 1.16× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 337.8 | 291.8 | 1.16× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 491.0 | 424.0 | 1.16× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 42,466.7 | 36,666.7 | 1.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 241.5 | 208.5 | 1.16× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 490.0 | 423.0 | 1.16× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.3 | 280.8 | 1.16× faster |
| integer minimum | 1,024 elements, int64 | 527.4 | 455.1 | 1.16× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 492.0 | 424.5 | 1.16× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 89,868.0 | 77,524.0 | 1.16× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 518.5 | 447.0 | 1.16× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 492.5 | 424.5 | 1.16× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,225.0 | 7,950.0 | 1.16× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,383.3 | 8,083.3 | 1.16× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 519.5 | 447.5 | 1.16× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,818.8 | 8,452.6 | 1.16× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 303.1 | 260.9 | 1.16× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 163,566.7 | 140,700.0 | 1.16× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,400.0 | 4,638.1 | 1.16× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 492.5 | 423.0 | 1.16× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,900.0 | 8,500.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 98.5 | 84.5 | 1.17× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,275.0 | 6,237.5 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 182.8 | 156.5 | 1.17× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.0 | 286.0 | 1.17× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 499.0 | 427.0 | 1.17× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 303.1 | 259.4 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,186.5 | 8,712.5 | 1.17× faster |
| Array method: tolist | 1,024 elements | 12,001.0 | 10,247.5 | 1.17× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 43,860.0 | 37,380.0 | 1.17× faster |
| searchsorted | 1,024 elements | 9,279.8 | 7,908.2 | 1.17× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.5 | 276.5 | 1.17× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 490.0 | 417.5 | 1.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 495.5 | 422.0 | 1.17× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,400.0 | 4,595.2 | 1.18× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 616,633.3 | 524,700.0 | 1.18× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,350.0 | 7,950.0 | 1.18× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,889.6 | 2,456.2 | 1.18× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,933.3 | 115,533.3 | 1.18× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 502.5 | 427.0 | 1.18× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 491.5 | 417.5 | 1.18× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 79,033.3 | 67,133.3 | 1.18× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 196.9 | 167.2 | 1.18× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 594.0 | 504.2 | 1.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 501.0 | 425.0 | 1.18× faster |
| Arguments: argsort axis | 512 × 3, float64 | 16,900.0 | 14,330.0 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,321.5 | 2,815.6 | 1.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,490.8 | 1,263.1 | 1.18× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,262.5 | 6,150.0 | 1.18× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 29,766.7 | 25,200.0 | 1.18× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 318,260.0 | 269,240.0 | 1.18× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 496.0 | 419.5 | 1.18× faster |
| Arguments: unique equal nan | 512 elements | 8,670.0 | 7,330.0 | 1.18× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,066.7 | 4,283.3 | 1.18× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,033.3 | 4,254.2 | 1.18× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 487.5 | 412.0 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,587.5 | 8,100.0 | 1.18× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 503.5 | 425.0 | 1.18× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 286,300.0 | 241,533.3 | 1.19× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,400.0 | 33,200.0 | 1.19× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,133.3 | 57,400.0 | 1.19× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,908.3 | 2,447.9 | 1.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,495.4 | 1,258.5 | 1.19× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,266.7 | 57,400.0 | 1.19× faster |
| Arguments: interp boundaries | 512 elements | 2,000.0 | 1,680.0 | 1.19× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,366.7 | 33,066.7 | 1.19× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 571.5 | 480.0 | 1.19× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,524.0 | 1,280.0 | 1.19× faster |
| Contour: minimum identical | 10,000 elements | 2,615.0 | 2,195.0 | 1.19× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 547.0 | 458.5 | 1.19× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,347.7 | 1,967.7 | 1.19× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,878.5 | 8,276.0 | 1.19× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,372.3 | 1,986.2 | 1.19× faster |
| hypot | 1,024 elements | 3,058.3 | 2,560.3 | 1.19× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 579.0 | 484.5 | 1.20× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 287,766.7 | 240,733.3 | 1.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,981.8 | 5,836.4 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,918.2 | 5,781.8 | 1.20× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,400.0 | 7,850.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,478.5 | 2,069.2 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,518.2 | 3,771.5 | 1.20× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,068.0 | 1,726.0 | 1.20× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,880.0 | 8,244.0 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,700.0 | 30,600.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,450.8 | 2,043.1 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,870.8 | 2,391.7 | 1.20× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 38,700.0 | 32,233.3 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,154.5 | 4,290.9 | 1.20× faster |
| integer maximum | 1,024 elements, int64 | 525.1 | 437.1 | 1.20× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,388.0 | 7,804.0 | 1.20× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 42,666.7 | 35,466.7 | 1.20× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,266.7 | 33,433.3 | 1.20× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,249.5 | 1,036.1 | 1.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 6,000.0 | 1.21× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,316.0 | 7,724.0 | 1.21× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,400.0 | 7,778.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,133.3 | 33,200.0 | 1.21× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,854.0 | 8,148.0 | 1.21× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,454.5 | 4,509.1 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,039.1 | 1,685.5 | 1.21× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,928.0 | 8,186.0 | 1.21× faster |
| unique | 1,024 elements | 12,970.0 | 10,680.0 | 1.21× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,031.2 | 2,495.8 | 1.21× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,066.7 | 32,966.7 | 1.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 193.8 | 159.4 | 1.22× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,073.0 | 2,526.5 | 1.22× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,856.3 | 2,347.9 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,009.4 | 1,651.2 | 1.22× faster |
| ravel multi index | 3 elements | 724.5 | 595.3 | 1.22× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,558.0 | 1,280.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 147.9 | 121.5 | 1.22× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,000.0 | 8,208.0 | 1.22× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,318.0 | 7,648.0 | 1.22× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 16,333.3 | 1.22× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 16,333.3 | 1.22× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,750.0 | 1,435.4 | 1.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,030.5 | 2,485.0 | 1.22× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,670.0 | 16,945.0 | 1.22× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 18,766.7 | 15,366.7 | 1.22× faster |
| squared length | 16,384 values, packed bool | 838.0 | 685.7 | 1.22× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,396.0 | 7,688.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 5,918.2 | 1.22× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,029.0 | 841.5 | 1.22× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,066.7 | 4,141.7 | 1.22× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,866.7 | 14,600.0 | 1.22× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 320,366.7 | 261,733.3 | 1.22× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 355.0 | 290.0 | 1.22× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 79,700.0 | 65,100.0 | 1.22× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 87,860.0 | 71,760.0 | 1.22× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,136.4 | 5,827.3 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,063.6 | 5,763.6 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,751.6 | 7,955.9 | 1.23× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 180,533.3 | 147,066.7 | 1.23× faster |
| count nonzero | 16,384 values, packed bool | 835.7 | 680.8 | 1.23× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,694.2 | 3,008.2 | 1.23× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,006.3 | 2,447.9 | 1.23× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,675.0 | 7,875.0 | 1.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,720.0 | 72,880.0 | 1.23× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 84,166.7 | 68,300.0 | 1.23× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,250.0 | 15,616.7 | 1.23× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,866.7 | 62,333.3 | 1.23× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,513.7 | 7,710.9 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,187.9 | 1,771.9 | 1.23× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 77,300.0 | 62,600.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,344.2 | 1,088.2 | 1.24× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,620.7 | 13,444.1 | 1.24× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,560.0 | 6,915.0 | 1.24× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,750.0 | 7,862.5 | 1.24× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 43,966.7 | 35,433.3 | 1.24× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,033.3 | 35,466.7 | 1.24× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,877.1 | 2,316.7 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 196.1 | 157.8 | 1.24× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 76,766.7 | 61,766.7 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.0 | 132.7 | 1.24× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,000.0 | 24,940.0 | 1.24× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,660.0 | 24,640.0 | 1.24× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 306,180.0 | 246,020.0 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,633.3 | 36,666.7 | 1.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 24,166.7 | 19,416.7 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,059.4 | 1,654.3 | 1.24× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,889.6 | 2,320.8 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 198.4 | 159.4 | 1.25× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 95,336.0 | 76,536.0 | 1.25× faster |
| Arguments: sort axis | 512 × 3, float64 | 17,555.0 | 14,085.0 | 1.25× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 84,066.7 | 67,433.3 | 1.25× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,366.7 | 15,533.3 | 1.25× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 368.7 | 295.7 | 1.25× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,933.3 | 61,700.0 | 1.25× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,719.0 | 8,595.0 | 1.25× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,783.3 | 18,266.7 | 1.25× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 197.5 | 158.2 | 1.25× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 51,180.0 | 40,960.0 | 1.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,748.5 | 9,399.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 84,533.3 | 67,566.7 | 1.25× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 173,266.7 | 138,366.7 | 1.25× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 175,000.0 | 139,633.3 | 1.25× faster |
| isinf | 1,024 elements | 442.8 | 353.2 | 1.25× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,464.6 | 1,964.6 | 1.25× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,464.6 | 1,961.5 | 1.26× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 180,066.7 | 143,266.7 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 764.2 | 607.7 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 99,406.0 | 79,004.0 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,862.5 | 7,837.5 | 1.26× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 78,466.7 | 62,333.3 | 1.26× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,355.4 | 1,869.2 | 1.26× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,352.3 | 1,866.2 | 1.26× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 47,400.0 | 37,533.3 | 1.26× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 593.0 | 469.5 | 1.26× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,317.0 | 8,168.0 | 1.26× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.5 | 294.0 | 1.26× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,400.0 | 7,433.3 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 310.5 | 245.5 | 1.26× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,033.3 | 3,975.0 | 1.27× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,390.9 | 5,836.4 | 1.27× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 377.0 | 297.3 | 1.27× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 82,333.3 | 64,866.7 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 383.7 | 302.2 | 1.27× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 771.5 | 607.5 | 1.27× faster |
| integer greater equal | 1,024 elements, int64 | 458.5 | 360.6 | 1.27× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 86,833.3 | 68,266.7 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.0 | 255.5 | 1.27× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 658,300.0 | 517,400.0 | 1.27× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 82,866.7 | 65,100.0 | 1.27× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,427.3 | 5,827.3 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 61,066.7 | 47,900.0 | 1.27× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,280.9 | 8,846.0 | 1.28× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 448.4 | 351.6 | 1.28× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 448.4 | 351.6 | 1.28× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,833.3 | 48,466.7 | 1.28× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,038.1 | 2,381.0 | 1.28× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,200.0 | 35,400.0 | 1.28× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,042.9 | 2,381.0 | 1.28× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,031.0 | 806.5 | 1.28× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 69,960.0 | 54,700.0 | 1.28× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 47,466.7 | 37,100.0 | 1.28× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 380.0 | 297.0 | 1.28× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 446.9 | 349.2 | 1.28× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 584.5 | 456.0 | 1.28× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 784.5 | 612.0 | 1.28× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,275.0 | 5,675.0 | 1.28× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,275.0 | 5,675.0 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,025.0 | 7,812.5 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 204.7 | 159.4 | 1.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 274,327.0 | 213,555.0 | 1.28× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 257,208.5 | 200,203.7 | 1.28× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,300.0 | 64,033.3 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,752.7 | 1,363.5 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 254,001.7 | 197,470.5 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 64,600.0 | 50,200.0 | 1.29× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 86,766.7 | 67,400.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 205.5 | 159.4 | 1.29× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,097.0 | 850.0 | 1.29× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 180,733.3 | 140,033.3 | 1.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 11,827.5 | 9,160.5 | 1.29× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 450.0 | 348.4 | 1.29× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,150.0 | 1,664.0 | 1.29× faster |
| integer less equal | 1,024 elements, int64 | 446.1 | 345.2 | 1.29× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 349.2 | 1.29× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,903.0 | 3,018.0 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 256,425.5 | 198,241.2 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 274,335.8 | 212,027.8 | 1.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 850.0 | 1.29× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 457.0 | 353.0 | 1.29× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,418.2 | 5,727.3 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,409.1 | 5,718.2 | 1.30× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 451.6 | 348.4 | 1.30× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 802.0 | 618.5 | 1.30× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 458.0 | 353.0 | 1.30× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 808.5 | 623.0 | 1.30× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,775.0 | 2,137.5 | 1.30× faster |
| integer less | 1,024 elements, int64 | 448.1 | 344.8 | 1.30× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,558.0 | 5,045.5 | 1.30× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,262.5 | 10,200.0 | 1.30× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 50,100.0 | 38,500.0 | 1.30× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,262.5 | 10,187.5 | 1.30× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,783.3 | 2,137.5 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 317.5 | 243.7 | 1.30× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 782.5 | 600.5 | 1.30× faster |
| Contour: minimum identical | 4,096 elements | 1,091.7 | 837.5 | 1.30× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,110.5 | 851.5 | 1.30× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,583.1 | 1,213.8 | 1.30× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,333.3 | 14,050.0 | 1.30× faster |
| integer equal | 1,024 elements, int64 | 448.0 | 343.0 | 1.31× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 83,610.0 | 64,008.0 | 1.31× faster |
| integer greater | 1,024 elements, int64 | 448.2 | 342.9 | 1.31× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 301.8 | 230.8 | 1.31× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,280.0 | 6,330.0 | 1.31× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,316.7 | 14,766.7 | 1.31× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,973.6 | 12,973.2 | 1.31× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 84,160.0 | 64,260.0 | 1.31× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,416.2 | 11,771.0 | 1.31× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 185,266.7 | 141,400.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 107.3 | 81.7 | 1.31× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 11,075.0 | 8,437.5 | 1.31× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 24,266.7 | 18,483.3 | 1.31× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,668.0 | 10,405.5 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 277,801.0 | 211,327.2 | 1.31× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 424.0 | 322.2 | 1.32× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,875.0 | 8,262.5 | 1.32× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,783.3 | 17,300.0 | 1.32× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,850.0 | 8,237.5 | 1.32× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,472.7 | 5,672.7 | 1.32× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,562.7 | 4,981.3 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,633.3 | 40,700.0 | 1.32× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 794.0 | 601.0 | 1.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,318.8 | 1,752.7 | 1.32× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,050.0 | 3,816.7 | 1.32× faster |
| fmax | 1,024 elements | 556.0 | 420.0 | 1.32× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,466.7 | 52,466.7 | 1.32× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,364.2 | 7,822.2 | 1.32× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,312.5 | 4,762.5 | 1.33× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 43,966.7 | 33,166.7 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 337.5 | 254.5 | 1.33× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 780.5 | 588.2 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 53,900.0 | 40,600.0 | 1.33× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,058.3 | 3,808.3 | 1.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,833.3 | 40,500.0 | 1.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,337.5 | 4,762.5 | 1.33× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 311.7 | 234.3 | 1.33× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 393.0 | 295.2 | 1.33× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 12,562.5 | 9,437.5 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,527.3 | 5,654.5 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,379.7 | 1,035.5 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 340.5 | 255.5 | 1.33× faster |
| Arguments: array copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| in-place true divide | 1,024 elements | 800.0 | 600.0 | 1.33× faster |
| linalg.det | 32 × 32 | 6,542.2 | 4,905.6 | 1.33× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 397.5 | 297.8 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,474.8 | 3,351.7 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,050.0 | 8,275.0 | 1.34× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,733.3 | 1,297.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,528.2 | 3,387.8 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 15,333.3 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 54,133.3 | 40,400.0 | 1.34× faster |
| Contour: isfinite all | 2,048 elements | 1,036.1 | 773.2 | 1.34× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,772.5 | 7,288.2 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,525.3 | 1,136.4 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 786.7 | 585.5 | 1.34× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,550.0 | 4,875.0 | 1.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,800.0 | 33,333.3 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,066.7 | 43,933.3 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,747.7 | 3,530.5 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 59,266.7 | 44,066.7 | 1.34× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,575.0 | 4,887.5 | 1.35× faster |
| ptp | 1,024 elements | 1,730.8 | 1,285.7 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,194.9 | 1,630.5 | 1.35× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 21,500.0 | 15,965.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 738.7 | 548.0 | 1.35× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,304.1 | 967.0 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,758.8 | 3,527.3 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 93,866.7 | 69,566.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 62,366.7 | 46,200.0 | 1.35× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 14,135.5 | 10,468.5 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 300.7 | 222.5 | 1.35× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,134.0 | 1,578.0 | 1.35× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 46,866.7 | 34,633.3 | 1.35× faster |
| determinant | 32 × 32 | 6,575.5 | 4,859.0 | 1.35× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,500.0 | 4,800.0 | 1.35× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 333.5 | 246.2 | 1.35× faster |
| Array method: ravel | 1,024 elements | 103.9 | 76.6 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,566.7 | 15,166.7 | 1.36× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,256.0 | 1,662.0 | 1.36× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,389.1 | 2,493.0 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 54,334.0 | 39,966.2 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,766.7 | 15,266.7 | 1.36× faster |
| Array method: reshape | 3 elements | 148.5 | 109.1 | 1.36× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,260.0 | 1,660.0 | 1.36× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,537.5 | 4,800.0 | 1.36× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 300.0 | 220.2 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,333.3 | 34,733.3 | 1.36× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 96,442.0 | 70,767.5 | 1.36× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,335.1 | 7,583.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,866.7 | 43,133.3 | 1.36× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,407.0 | 2,493.7 | 1.37× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 228.7 | 167.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 62,233.3 | 45,466.7 | 1.37× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.8 | 252.5 | 1.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,633.3 | 15,066.7 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 342.7 | 250.3 | 1.37× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 303.7 | 221.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 96,233.3 | 70,166.7 | 1.37× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 299.0 | 218.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 62,333.3 | 45,400.0 | 1.37× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 369.7 | 269.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 99,600.0 | 72,466.7 | 1.37× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 303.5 | 220.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 93,500.0 | 68,000.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,266.7 | 43,100.0 | 1.38× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,568.5 | 6,225.5 | 1.38× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.3 | 252.2 | 1.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 93,966.7 | 68,233.3 | 1.38× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 93,866.7 | 68,133.3 | 1.38× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.0 | 216.3 | 1.38× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 114,562.0 | 83,112.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 92,700.0 | 67,233.3 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 88,300.0 | 64,000.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,290.9 | 6,009.1 | 1.38× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 289.5 | 209.7 | 1.38× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,772.7 | 6,354.5 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,266.7 | 68,933.3 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,466.7 | 22,766.7 | 1.38× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,287.5 | 9,612.5 | 1.38× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 129.3 | 93.5 | 1.38× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 241,737.5 | 174,856.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 97,333.3 | 70,400.0 | 1.38× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 475.0 | 343.5 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 93,433.3 | 67,566.7 | 1.38× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,716.7 | 6,300.0 | 1.38× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,070.8 | 2,941.7 | 1.38× faster |
| Contour: same column | 10,000 × 2, float64 | 180.0 | 130.0 | 1.38× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 50,266.7 | 36,300.0 | 1.38× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,525.0 | 7,600.0 | 1.38× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 47,933.3 | 34,600.0 | 1.39× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,537.5 | 7,600.0 | 1.39× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.0 | 250.3 | 1.39× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 13,867.7 | 9,999.0 | 1.39× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,297.5 | 1,656.5 | 1.39× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,150.0 | 2,991.7 | 1.39× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,060.0 | 764.0 | 1.39× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 48,066.7 | 34,633.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,600.0 | 22,766.7 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,453.0 | 1,045.8 | 1.39× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 323.7 | 233.0 | 1.39× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 352.0 | 253.2 | 1.39× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 475.0 | 341.5 | 1.39× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,065.5 | 766.0 | 1.39× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.3 | 251.7 | 1.39× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 47,800.0 | 34,333.3 | 1.39× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.8 | 248.2 | 1.39× faster |
| float64 | scalar 1,024 | 110.8 | 79.5 | 1.39× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,675.0 | 1,920.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,766.7 | 22,800.0 | 1.39× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,922.9 | 2,095.8 | 1.39× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 48,066.7 | 34,433.3 | 1.40× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,870.6 | 12,077.2 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 780.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,485.7 | 8,928.6 | 1.40× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 366.5 | 262.0 | 1.40× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,622.0 | 6,162.5 | 1.40× faster |
| Arguments: ravel multi index modes | 8 elements | 669.0 | 478.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,866.7 | 22,766.7 | 1.40× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 250.0 | 1.40× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,925.0 | 7,087.5 | 1.40× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,566.7 | 33,966.7 | 1.40× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,057.3 | 2,895.7 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,453.0 | 1,036.8 | 1.40× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 301.8 | 215.3 | 1.40× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 527,220.0 | 375,980.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 62,500.0 | 44,566.7 | 1.40× faster |
| count nonzero | 3 elements | 234.3 | 167.0 | 1.40× faster |
| float64 | scalar 3 | 108.7 | 77.5 | 1.40× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,936.4 | 6,363.6 | 1.40× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,108.3 | 2,925.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,666.7 | 22,533.3 | 1.41× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,725.0 | 6,208.3 | 1.41× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.0 | 249.0 | 1.41× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,454.5 | 6,009.1 | 1.41× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 499.5 | 355.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,542.9 | 8,914.3 | 1.41× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,001.5 | 4,263.5 | 1.41× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,225.0 | 2,290.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,196.9 | 2,269.1 | 1.41× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,900.0 | 7,025.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 31,766.7 | 22,533.3 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 304,032.0 | 215,580.0 | 1.41× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 370.0 | 262.3 | 1.41× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,145.8 | 2,937.5 | 1.41× faster |
| integer operator.equal | 1,024 elements, int64 | 474.5 | 336.2 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,221.5 | 2,280.5 | 1.41× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 93,833.3 | 66,400.0 | 1.41× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 722.2 | 510.8 | 1.41× faster |
| integer operator.less | 1,024 elements, int64 | 471.5 | 333.4 | 1.41× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,637.5 | 9,637.5 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,642.9 | 8,928.6 | 1.42× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 352.2 | 248.8 | 1.42× faster |
| isnan | 1,024 elements | 449.0 | 317.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,633.3 | 22,333.3 | 1.42× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 47,833.3 | 33,766.7 | 1.42× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 311.0 | 219.5 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,600.0 | 14,533.3 | 1.42× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,925.0 | 7,000.0 | 1.42× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 50,400.0 | 35,533.3 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,666.7 | 14,566.7 | 1.42× faster |
| Contour: same column | 1,000 × 2, float64 | 172.5 | 121.5 | 1.42× faster |
| integer operator.greater | 1,024 elements, int64 | 495.7 | 349.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,133.3 | 33,166.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,800.0 | 14,633.3 | 1.42× faster |
| Array method: ravel | 3 elements | 109.3 | 76.9 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,633.3 | 14,500.0 | 1.42× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,380.0 | 1,672.3 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,771.4 | 8,971.4 | 1.42× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 288.8 | 202.8 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,689.7 | 5,395.2 | 1.43× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,266.7 | 266,500.0 | 1.43× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 58,366.7 | 40,900.0 | 1.43× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 6,160.3 | 4,316.0 | 1.43× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 507,740.0 | 355,580.0 | 1.43× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,700.0 | 30,600.0 | 1.43× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 5,018.2 | 3,509.1 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,866.7 | 38,366.7 | 1.43× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,617.0 | 4,626.0 | 1.43× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,346.6 | 12,125.4 | 1.43× faster |
| Contour: same column | 40 × 2, float64 | 171.0 | 119.5 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 496.2 | 346.7 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 373.4 | 260.9 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 373.4 | 260.9 | 1.43× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,667.7 | 4,657.0 | 1.43× faster |
| integer operator.less equal | 1,024 elements, int64 | 476.3 | 332.7 | 1.43× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,200.0 | 8,516.7 | 1.43× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,668.3 | 6,749.3 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,471.4 | 8,700.0 | 1.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,037.5 | 7,000.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 32,333.3 | 22,533.3 | 1.43× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,616.3 | 4,610.5 | 1.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,966.7 | 40,366.7 | 1.44× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 357.2 | 248.5 | 1.44× faster |
| argmax | 1,024 elements | 1,279.3 | 889.7 | 1.44× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,801.2 | 1,252.5 | 1.44× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,399.0 | 5,141.5 | 1.44× faster |
| integer operator.greater equal | 1,024 elements, int64 | 478.6 | 331.9 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,333.3 | 34,900.0 | 1.44× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,634.5 | 4,598.0 | 1.44× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 794.9 | 550.8 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,500.0 | 14,200.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 14,233.3 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,728.5 | 1,194.9 | 1.45× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 216,156.5 | 149,252.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,600.0 | 8,700.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,657.1 | 8,728.6 | 1.45× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 499.0 | 344.0 | 1.45× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,116.7 | 5,591.7 | 1.45× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,348.5 | 5,061.5 | 1.45× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,942.5 | 4,780.5 | 1.45× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 381.3 | 262.5 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,633.3 | 14,200.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,728.6 | 8,757.1 | 1.45× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 833.2 | 573.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,966.7 | 30,233.3 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 470,351.0 | 323,277.2 | 1.45× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,792.0 | 5,353.5 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,766.7 | 14,266.7 | 1.46× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,436.4 | 5,100.0 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,666.7 | 14,166.7 | 1.46× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,630.5 | 4,541.8 | 1.46× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 383,266.7 | 261,700.0 | 1.46× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 282.0 | 192.5 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 324.0 | 221.0 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 466,493.0 | 318,121.0 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,811.0 | 6,008.0 | 1.47× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,833.3 | 29,166.7 | 1.47× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 474,052.3 | 322,693.5 | 1.47× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 472,019.0 | 321,163.8 | 1.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,500.0 | 5,100.0 | 1.47× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,609.1 | 5,172.7 | 1.47× faster |
| squared length | 16,384 values, stepped bool | 5,365.2 | 3,643.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,703.1 | 1,156.2 | 1.47× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 290.3 | 197.0 | 1.47× faster |
| Arguments: bincount minlength | 512 elements | 995.0 | 675.0 | 1.47× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,747.9 | 1,183.3 | 1.48× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,655.0 | 1,120.0 | 1.48× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,304.2 | 4,265.5 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,827.3 | 3,263.6 | 1.48× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 5,133.3 | 3,466.7 | 1.48× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,750.0 | 1,181.2 | 1.48× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,150.0 | 5,500.0 | 1.48× faster |
| bincount | 1,024 elements | 1,694.5 | 1,143.3 | 1.48× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 249.7 | 168.5 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,100.0 | 3,436.4 | 1.48× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,954.5 | 5,354.5 | 1.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 516,592.2 | 347,592.2 | 1.49× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,150.0 | 5,483.3 | 1.49× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,857.7 | 1,249.5 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,466.7 | 13,733.3 | 1.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 515,911.8 | 346,105.0 | 1.49× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 223,066.8 | 149,571.8 | 1.49× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,725.0 | 5,850.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.3 | 13,700.0 | 1.49× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,963.6 | 3,327.3 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,766.7 | 3,195.2 | 1.49× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 553.0 | 370.5 | 1.49× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 668.7 | 448.0 | 1.49× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,436.4 | 5,645.5 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,604.7 | 3,080.8 | 1.49× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 253.7 | 169.7 | 1.49× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,329,880.0 | 1,557,040.0 | 1.50× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,741.7 | 5,841.7 | 1.50× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,700.0 | 7,150.0 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,810.5 | 3,214.2 | 1.50× faster |
| iterable | 1,024 elements | 117.5 | 78.5 | 1.50× faster |
| iterable | 3 elements | 117.3 | 78.3 | 1.50× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,623.3 | 9,756.6 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 231.8 | 154.5 | 1.50× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.3 | 235.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,573.2 | 3,046.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,566.7 | 13,700.0 | 1.50× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,262.5 | 48,107.0 | 1.50× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,400.0 | 2,929.2 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,757.1 | 3,166.7 | 1.50× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,762.5 | 7,162.5 | 1.50× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,763.6 | 5,163.6 | 1.50× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 338.8 | 225.2 | 1.50× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,425.0 | 2,941.7 | 1.50× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,550.0 | 7,012.5 | 1.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,798.5 | 2,523.3 | 1.51× faster |
| integer operator.not equal | 1,024 elements, int64 | 526.4 | 349.6 | 1.51× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 5,300.0 | 3,518.2 | 1.51× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,247.0 | 4,810.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,700.0 | 60,766.7 | 1.51× faster |
| Arguments: ravel multi index modes | 512 elements | 2,280.0 | 1,510.0 | 1.51× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,356.0 | 2,884.7 | 1.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 258,060.0 | 170,860.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,666.7 | 60,666.7 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,600.0 | 60,600.0 | 1.51× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,591.7 | 3,037.5 | 1.51× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,378.9 | 12,817.2 | 1.51× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,391.6 | 6,871.8 | 1.51× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,152.7 | 2,083.5 | 1.51× faster |
| pow | 3 elements | 282.8 | 186.8 | 1.51× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,400.0 | 3,566.7 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,866.7 | 60,666.7 | 1.51× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,244.8 | 4,778.8 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,333.3 | 20,666.7 | 1.52× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 446,940.0 | 294,700.0 | 1.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 259,440.0 | 171,020.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,861.9 | 3,204.8 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,828.6 | 3,181.0 | 1.52× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 524,123.8 | 345,123.5 | 1.52× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 519,597.5 | 341,938.7 | 1.52× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,289.2 | 4,793.5 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,745.5 | 5,090.9 | 1.52× faster |
| divmod | 1,024 elements | 8,317.1 | 5,464.1 | 1.52× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 15,209.1 | 9,990.9 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,600.0 | 60,166.7 | 1.52× faster |
| power | 3 elements | 284.7 | 187.0 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 260,460.0 | 171,020.0 | 1.52× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,781.8 | 19,549.2 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,433.3 | 20,633.3 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,100.0 | 6,627.3 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,400.0 | 20,600.0 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,118.2 | 6,636.4 | 1.52× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,081.8 | 5,300.0 | 1.52× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,275.0 | 5,425.0 | 1.53× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,572.7 | 5,618.2 | 1.53× faster |
| signbit | 1,024 elements | 425.7 | 279.0 | 1.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,390.9 | 9,427.3 | 1.53× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,163.6 | 5,345.5 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,909.5 | 3,214.3 | 1.53× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 123,426.0 | 80,802.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 92,066.7 | 60,266.7 | 1.53× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,550.0 | 8,213.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 26,062.8 | 17,051.8 | 1.53× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,166.7 | 5,341.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,600.0 | 20,666.7 | 1.53× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,315.7 | 4,784.2 | 1.53× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,382.8 | 2,864.8 | 1.53× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.1 | 1,566.0 | 1.53× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,527.3 | 5,572.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 91,966.7 | 60,100.0 | 1.53× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 705.5 | 460.9 | 1.53× faster |
| zeros | 1,024 elements | 245.2 | 160.2 | 1.53× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,262.5 | 6,049.5 | 1.53× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,608.3 | 3,008.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,690.5 | 3,061.9 | 1.53× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 11,375.0 | 7,425.0 | 1.53× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,762.5 | 7,025.0 | 1.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,372.7 | 9,372.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,366.7 | 20,433.3 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,390.9 | 9,363.6 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 92,800.0 | 60,366.7 | 1.54× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,888.7 | 1,227.8 | 1.54× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,641.7 | 3,016.7 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,400.0 | 8,057.1 | 1.54× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,763.2 | 6,992.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,890.5 | 3,176.2 | 1.54× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,562.9 | 6,856.0 | 1.54× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,317.7 | 33,288.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,500.0 | 20,433.3 | 1.54× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 234.0 | 151.7 | 1.54× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,554.2 | 2,950.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,471.4 | 8,071.4 | 1.55× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,435.5 | 6,103.5 | 1.55× faster |
| deg2rad | 3 elements | 241.5 | 156.2 | 1.55× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 264,440.0 | 171,000.0 | 1.55× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,371.7 | 2,824.7 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,733.3 | 20,500.0 | 1.55× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,044.5 | 1,320.3 | 1.55× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,946.4 | 1,256.7 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,600.0 | 20,400.0 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,327.3 | 6,663.6 | 1.55× faster |
| floor | 1,024 elements | 433.0 | 279.3 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 731.3 | 471.5 | 1.55× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 234,059.5 | 150,772.7 | 1.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 285,136.5 | 183,618.5 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,700.0 | 8,171.4 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,414.3 | 7,985.7 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,057.1 | 3,252.4 | 1.55× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 335,320.0 | 215,640.0 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,616.8 | 2,325.2 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| radians | 3 elements | 243.0 | 156.2 | 1.56× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,372.7 | 6,663.6 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,571.4 | 8,071.4 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,485.7 | 8,014.3 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,583.3 | 2,941.7 | 1.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,200.0 | 24,494.5 | 1.56× faster |
| degrees | 3 elements | 242.8 | 155.5 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,700.0 | 5,571.4 | 1.56× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,486.2 | 950.8 | 1.56× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 197.0 | 126.0 | 1.56× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 199,500.0 | 127,500.0 | 1.56× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,662.5 | 2,979.2 | 1.57× faster |
| Arguments: empty dtype | 8 × 3, int64 | 192.5 | 123.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,542.9 | 8,014.3 | 1.57× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,323.2 | 16,177.2 | 1.57× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,539.3 | 12,474.8 | 1.57× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,963.6 | 5,081.8 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,042.9 | 3,214.3 | 1.57× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 822.5 | 523.7 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,081.8 | 5,136.4 | 1.57× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,803.2 | 8,135.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,685.7 | 8,057.1 | 1.57× faster |
| sqrt | 1,024 elements | 638.6 | 405.0 | 1.58× faster |
| Array method: astype | 3 elements | 238.2 | 151.0 | 1.58× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 289,687.2 | 183,580.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,771.4 | 5,557.1 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,966.7 | 24,666.7 | 1.58× faster |
| isfinite | 3 elements | 277.0 | 175.3 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,657.1 | 5,471.4 | 1.58× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 490.0 | 309.5 | 1.58× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,586.2 | 1,001.5 | 1.58× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 489.5 | 309.0 | 1.58× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 239.2 | 151.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,842.9 | 5,571.4 | 1.59× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 137,364.0 | 86,542.0 | 1.59× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,400.0 | 1.59× faster |
| unravel index | 1,024 elements | 2,105.5 | 1,325.5 | 1.59× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,636.8 | 1,658.2 | 1.59× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 197,900.0 | 124,420.0 | 1.59× faster |
| nvarray | 1,024 elements | 256.2 | 160.8 | 1.59× faster |
| rad2deg | 3 elements | 254.5 | 159.7 | 1.59× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,158.3 | 5,116.7 | 1.59× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,166.7 | 5,116.7 | 1.60× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,442.6 | 1,530.1 | 1.60× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 491.5 | 307.5 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,957.1 | 5,600.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,200.0 | 25,733.3 | 1.60× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,513.3 | 1,569.1 | 1.60× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,200.0 | 5,116.7 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,728.6 | 5,442.9 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,352.0 | 2,088.0 | 1.61× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,918.7 | 1,812.5 | 1.61× faster |
| integer pow | 3 elements, int64 | 278.0 | 172.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,800.0 | 5,457.1 | 1.61× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,583.0 | 5,940.5 | 1.61× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,490.9 | 5,881.8 | 1.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,481.8 | 5,872.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,928.6 | 5,528.6 | 1.61× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,457.0 | 5,236.0 | 1.62× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,024.5 | 4,967.5 | 1.62× faster |
| Output reuse: sqrt **Below 2.0×** | 8 × 3, float64 | 229.5 | 142.0 | 1.62× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 39,600.0 | 24,500.0 | 1.62× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,363.6 | 5,172.7 | 1.62× faster |
| ceil | 1,024 elements | 425.0 | 262.7 | 1.62× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 357.8 | 1.62× faster |
| integer power | 3 elements, int64 | 278.9 | 172.4 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,425.0 | 4,587.5 | 1.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,614.0 | 12,114.5 | 1.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 262.9 | 162.2 | 1.62× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,916.7 | 3,029.2 | 1.62× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 39,766.7 | 24,500.0 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,723.8 | 2,909.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,450.0 | 4,587.5 | 1.62× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,720.0 | 120,400.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,652.4 | 2,861.9 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,043.0 | 1,256.2 | 1.63× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,929.2 | 3,029.2 | 1.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,355.0 | 48,141.5 | 1.63× faster |
| square | 1,024 elements | 479.5 | 294.2 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,645.5 | 5,918.2 | 1.63× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 517.5 | 317.5 | 1.63× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,672.7 | 5,918.2 | 1.63× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 576.5 | 352.2 | 1.64× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 433.8 | 265.0 | 1.64× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 436.0 | 266.2 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 751.6 | 457.8 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,790.5 | 2,914.3 | 1.64× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 695,900.0 | 423,060.0 | 1.64× faster |
| square | 3 elements | 274.8 | 167.0 | 1.65× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,003.7 | 9,723.5 | 1.65× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,495.4 | 1,515.4 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,041.7 | 3,054.2 | 1.65× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,387.5 | 1,446.1 | 1.65× faster |
| arctan2 | 3 elements | 285.3 | 172.8 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,004.3 | 1,213.3 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,600.0 | 4,600.0 | 1.65× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 290.0 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 578.5 | 349.2 | 1.66× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,727.3 | 5,263.6 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,362.5 | 4,437.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,928.6 | 2,966.7 | 1.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 735.9 | 443.0 | 1.66× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,736.4 | 5,254.5 | 1.66× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 235.0 | 141.2 | 1.66× faster |
| arange: integer step float dtype | 576 elements | 542.7 | 326.0 | 1.66× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 300.0 | 180.0 | 1.67× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 250.0 | 150.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,814.3 | 2,885.7 | 1.67× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,872.7 | 5,318.2 | 1.67× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,306.5 | 1,981.8 | 1.67× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,087.5 | 3,045.8 | 1.67× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 130,216.0 | 77,940.0 | 1.67× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,890.9 | 5,318.2 | 1.67× faster |
| Output reuse: signbit **Below 2.0×** | 8 × 3, float64 | 235.5 | 140.7 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 463.0 | 276.5 | 1.67× faster |
| Output reuse: isnan **Below 2.0×** | 8 × 3, float64 | 240.0 | 143.2 | 1.68× faster |
| Output reuse: invert **Below 2.0×** | 8 × 3, int64 | 236.2 | 141.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,762.5 | 4,625.0 | 1.68× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 444.0 | 264.2 | 1.68× faster |
| integer operator.power | 3 elements, int64 | 281.4 | 167.5 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,512.5 | 4,462.5 | 1.68× faster |
| Output reuse: isinf **Below 2.0×** | 8 × 3, float64 | 240.0 | 142.5 | 1.68× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,780.1 | 1,650.0 | 1.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 838.0 | 497.3 | 1.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,785.8 | 2,838.0 | 1.69× faster |
| Output reuse: negative **Below 2.0×** | 8 × 3, float64 | 237.0 | 140.5 | 1.69× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 223,928.5 | 132,749.7 | 1.69× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 570.3 | 338.0 | 1.69× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,300.5 | 770.5 | 1.69× faster |
| Output reuse: logical not **Below 2.0×** | 8 × 3, float64 | 241.0 | 142.7 | 1.69× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 42,443.0 | 25,108.0 | 1.69× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 463.5 | 274.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,876.2 | 2,881.0 | 1.69× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 213,891.5 | 126,213.2 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,562.5 | 4,450.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: ceil **Below 2.0×** | 8 × 3, float64 | 239.7 | 141.0 | 1.70× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,961.9 | 1,153.6 | 1.70× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.3 | 129.5 | 1.70× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,981.4 | 1,164.9 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 753.5 | 443.0 | 1.70× faster |
| Output reuse: abs **Below 2.0×** | 8 × 3, float64 | 240.8 | 141.5 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,637.5 | 4,487.5 | 1.70× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,736.4 | 4,545.5 | 1.70× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,178.0 | 692.0 | 1.70× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 581.5 | 341.5 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,181.8 | 4,800.0 | 1.70× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,766.7 | 25,666.7 | 1.71× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,116.5 | 127,751.7 | 1.71× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,224.4 | 11,833.4 | 1.71× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.0 | 1,417.2 | 1.71× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 714,520.0 | 417,880.0 | 1.71× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,658.2 | 11,492.2 | 1.71× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 472.0 | 275.8 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.6 | 1,217.2 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 725.0 | 423.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 5,023.8 | 2,928.6 | 1.72× faster |
| prod | 1,024 elements | 2,241.0 | 1,305.5 | 1.72× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,372.0 | 798.5 | 1.72× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,890.9 | 4,590.9 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,972.5 | 6,380.0 | 1.72× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 813.0 | 472.2 | 1.72× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 180.0 | 1.72× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,689.5 | 2,140.8 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 613.5 | 355.8 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,363.6 | 4,845.5 | 1.73× faster |
| Output reuse: sign **Below 2.0×** | 8 × 3, float64 | 249.5 | 144.5 | 1.73× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,021.5 | 6,372.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,939.8 | 1,120.3 | 1.73× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 219,110.5 | 126,483.7 | 1.73× faster |
| Output reuse: isfinite **Below 2.0×** | 8 × 3, float64 | 243.5 | 140.5 | 1.73× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,953.0 | 2,274.5 | 1.74× faster |
| Arguments: repeat counts | 8 × 3, float64 | 574.0 | 330.3 | 1.74× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,474.2 | 1,998.8 | 1.74× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 261.2 | 150.2 | 1.74× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,911.0 | 2,249.0 | 1.74× faster |
| concatenate | 3 elements | 445.7 | 256.3 | 1.74× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,301.0 | 746.4 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 739.8 | 423.8 | 1.75× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 973.7 | 557.7 | 1.75× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,603.5 | 2,063.5 | 1.75× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,733.3 | 25,033.3 | 1.75× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,555.0 | 890.0 | 1.75× faster |
| minimum | 1,024 elements | 506.7 | 289.7 | 1.75× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,244.3 | 711.3 | 1.75× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,847.4 | 1,055.7 | 1.75× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,277.0 | 1,871.8 | 1.75× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,227.3 | 4,127.3 | 1.75× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 223,670.8 | 127,658.0 | 1.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,020.8 | 2,862.5 | 1.75× faster |
| greater | 1,024 elements | 608.3 | 346.7 | 1.75× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| less | 1,024 elements | 607.9 | 346.0 | 1.76× faster |
| not equal | 1,024 elements | 606.9 | 344.5 | 1.76× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 430.0 | 244.0 | 1.76× faster |
| copysign | 1,024 elements | 738.3 | 418.5 | 1.76× faster |
| equal | 1,024 elements | 606.4 | 343.7 | 1.76× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,345.5 | 4,154.5 | 1.77× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 432.0 | 244.0 | 1.77× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 97,220.0 | 54,900.0 | 1.77× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,573.5 | 12,177.0 | 1.77× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,354.2 | 1,891.7 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,400.0 | 5,300.0 | 1.77× faster |
| less equal | 1,024 elements | 612.2 | 345.2 | 1.77× faster |
| hypot | 3 elements | 269.4 | 151.9 | 1.77× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 90,833.3 | 51,200.0 | 1.77× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,370.8 | 1,900.0 | 1.77× faster |
| maximum | 1,024 elements | 511.1 | 287.8 | 1.78× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,552.7 | 126,862.8 | 1.78× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,375.0 | 1,895.8 | 1.78× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,827.3 | 131,118.2 | 1.78× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 428.0 | 240.0 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,187.5 | 5,150.0 | 1.78× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,770.0 | 990.0 | 1.79× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,383.3 | 1,891.7 | 1.79× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 430.0 | 240.0 | 1.79× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,463.6 | 4,163.6 | 1.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 227,454.0 | 126,817.5 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,703.5 | 1,505.3 | 1.80× faster |
| zeros | 3 elements | 135.4 | 75.4 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 508.5 | 283.0 | 1.80× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 212,438.0 | 118,054.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| in-place multiply | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 520.7 | 289.2 | 1.80× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,527.8 | 11,381.0 | 1.80× faster |
| Contour: minimum identical | 2,048 elements | 853.6 | 473.2 | 1.80× faster |
| nvarray | 3 elements | 135.5 | 75.1 | 1.80× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 228,611.2 | 126,598.8 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 512.5 | 283.7 | 1.81× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,566.4 | 1,420.7 | 1.81× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,545.8 | 1,962.5 | 1.81× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,412.5 | 5,200.0 | 1.81× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,712.3 | 1,498.2 | 1.81× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,508.3 | 1,937.5 | 1.81× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 603.5 | 333.2 | 1.81× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 317.6 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,166.4 | 1,195.7 | 1.81× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,700.7 | 179,190.3 | 1.81× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,641.7 | 178,896.5 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 5,200.0 | 1.81× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 591.5 | 325.8 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 732.0 | 402.5 | 1.82× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 236,900.0 | 130,220.0 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 102.5 | 1.82× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 216,556.0 | 119,014.0 | 1.82× faster |
| Arguments: ones dtype | 512 × 3, int64 | 910.0 | 500.0 | 1.82× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 567.5 | 311.8 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 522.5 | 287.0 | 1.82× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,292,580.0 | 1,258,640.0 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.4 | 439.1 | 1.82× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,525.0 | 1,933.3 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 434.0 | 238.0 | 1.82× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 230,786.0 | 126,101.0 | 1.83× faster |
| true divide | 1,024 elements | 524.0 | 285.9 | 1.83× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 781.3 | 425.8 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,547.6 | 1,933.3 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 520.2 | 283.5 | 1.84× faster |
| count nonzero | 1,024 elements | 593.8 | 323.5 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 765.2 | 416.8 | 1.84× faster |
| empty | 3 elements | 138.4 | 75.2 | 1.84× faster |
| divide | 1,024 elements | 500.6 | 271.6 | 1.84× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,414.8 | 767.3 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 935.9 | 507.4 | 1.84× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 879,520.0 | 476,780.0 | 1.84× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,895.5 | 12,408.5 | 1.85× faster |
| Arguments: empty dtype | 512 × 3, int64 | 240.0 | 130.0 | 1.85× faster |
| Arguments: unravel index order | 8 coordinates, F order | 677.7 | 366.7 | 1.85× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 440.0 | 238.0 | 1.85× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,650.0 | 1.85× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 267,820.0 | 144,740.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,161.3 | 1.85× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 271,560.0 | 146,580.0 | 1.85× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,800.0 | 5,287.5 | 1.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,960.0 | 8,610.0 | 1.85× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 148,298.0 | 79,988.0 | 1.85× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 275,280.0 | 148,460.0 | 1.85× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,562.5 | 1,920.8 | 1.85× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,575.0 | 5,162.5 | 1.85× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,412.0 | 1,839.5 | 1.85× faster |
| arange: bool | 1 elements | 246.2 | 132.7 | 1.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 520.0 | 1.86× faster |
| greater equal | 1,024 elements | 637.9 | 343.6 | 1.86× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 773.3 | 416.3 | 1.86× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,832.5 | 9,055.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,735.1 | 1,470.2 | 1.86× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 564.5 | 303.1 | 1.86× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,825.0 | 5,275.0 | 1.86× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,369.7 | 27,560.8 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,657.1 | 1,961.9 | 1.86× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,156.7 | 4,375.5 | 1.86× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,483.3 | 2,404.2 | 1.86× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,144.0 | 13,445.0 | 1.87× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,637.5 | 1,410.0 | 1.87× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,009.1 | 3,745.5 | 1.87× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,910.5 | 1,554.4 | 1.87× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 386.0 | 206.0 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 600.2 | 320.2 | 1.87× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.2 | 1,245.7 | 1.87× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,498.3 | 1,864.8 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 555.5 | 296.0 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,693.5 | 1,435.2 | 1.88× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,146.8 | 2,739.2 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 575.0 | 305.9 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,457.1 | 1,838.1 | 1.88× faster |
| isscalar | 3 elements | 427.0 | 227.0 | 1.88× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,294.0 | 13,443.5 | 1.88× faster |
| isscalar | 1,024 elements | 426.7 | 226.8 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 565.3 | 300.2 | 1.88× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,036.4 | 3,736.4 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,623.8 | 1,923.8 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 307.0 | 1.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,829.0 | 1,500.0 | 1.89× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,000.0 | 530.0 | 1.89× faster |
| amin | 1,024 elements | 1,111.3 | 588.7 | 1.89× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,695.0 | 2,486.5 | 1.89× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,712.5 | 2,494.0 | 1.89× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,850.0 | 5,212.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 982.2 | 519.8 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 306.3 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 529.7 | 280.0 | 1.89× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 386.0 | 204.0 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,851.7 | 2,035.2 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 581.2 | 307.0 | 1.89× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,560.2 | 1,351.6 | 1.89× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,200.0 | 3,800.0 | 1.89× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 764.8 | 403.5 | 1.90× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 87,166.7 | 45,966.7 | 1.90× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,562.5 | 2,404.2 | 1.90× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 91,033.3 | 47,966.7 | 1.90× faster |
| take | 1,024 elements | 2,507.5 | 1,320.2 | 1.90× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,778.7 | 27,782.2 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,960.5 | 2,084.6 | 1.90× faster |
| frombuffer.writable | 3 elements | 194.8 | 102.5 | 1.90× faster |
| amax | 1,024 elements | 1,063.1 | 559.5 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 583.0 | 306.8 | 1.90× faster |
| ravel multi index | 1,024 elements | 3,893.5 | 2,047.8 | 1.90× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,558.3 | 2,395.8 | 1.90× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 766.5 | 402.8 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,303.1 | 1,735.5 | 1.90× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,088.5 | 40,495.5 | 1.90× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,562.5 | 2,395.8 | 1.90× faster |
| squared length | 128 values, stepped bool | 270.0 | 141.7 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,395.2 | 1,781.0 | 1.91× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 773.2 | 405.5 | 1.91× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,391.9 | 13,315.3 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,696.9 | 1,413.3 | 1.91× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 4,604.2 | 2,412.5 | 1.91× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,566.7 | 2,391.7 | 1.91× faster |
| Contour: column slice add | 40 × 2, float64 | 617.0 | 323.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,457.1 | 1,809.5 | 1.91× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 770.5 | 403.3 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,795.2 | 1,985.7 | 1.91× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,559.0 | 1,338.7 | 1.91× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,145.5 | 3,736.4 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,480.5 | 1,295.3 | 1.91× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,783.2 | 1,975.5 | 1.92× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.2 | 1,232.0 | 1.92× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 569.5 | 297.2 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.2 | 283.0 | 1.92× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 771.3 | 402.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 911.7 | 475.8 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,733.3 | 1,947.6 | 1.92× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,577.3 | 1,344.1 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 549.0 | 286.3 | 1.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,690.5 | 1,923.8 | 1.92× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 818.0 | 426.0 | 1.92× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,003.9 | 1,043.4 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.4 | 1,224.6 | 1.93× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,722.5 | 1,932.3 | 1.93× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.9 | 1,333.6 | 1.93× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,290.9 | 3,781.8 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,266.4 | 1,174.6 | 1.93× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| arange: bool | 2 elements | 255.5 | 132.3 | 1.93× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 576.2 | 298.0 | 1.93× faster |
| sinh | 3 elements | 285.7 | 147.8 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,500.0 | 1,809.5 | 1.93× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,366.4 | 1,223.0 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 988.8 | 510.7 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 609.8 | 314.8 | 1.94× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,489.8 | 1,284.0 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,365.6 | 1,219.5 | 1.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,605.8 | 1,857.0 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,524.6 | 1,300.0 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 581.0 | 299.0 | 1.94× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,343.3 | 7,893.5 | 1.94× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 784.5 | 403.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,412.1 | 1,752.3 | 1.95× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 561.0 | 288.0 | 1.95× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,918.8 | 1,497.9 | 1.95× faster |
| size | 1,024 elements | 211.0 | 108.3 | 1.95× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,354.5 | 3,772.7 | 1.95× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 776.0 | 398.0 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.0 | 1,227.0 | 1.95× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,790.5 | 1,942.9 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,623.8 | 1,857.1 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 6,400.0 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 6,400.0 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 566.5 | 290.0 | 1.95× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,737.5 | 2,425.0 | 1.95× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,745.8 | 2,429.2 | 1.95× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,691.7 | 2,400.0 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,519.0 | 1,800.0 | 1.96× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 160,460.0 | 82,070.0 | 1.96× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,929.2 | 1,497.9 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,227.0 | 1.96× faster |
| nonzero | 3 elements | 412.8 | 211.0 | 1.96× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,226.6 | 1.96× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 592.6 | 302.7 | 1.96× faster |
| copysign | 3 elements | 297.3 | 151.7 | 1.96× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,439.1 | 1,244.9 | 1.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,508.0 | 21,175.0 | 1.96× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,407.8 | 1,228.1 | 1.96× faster |
| arcsinh | 3 elements | 289.8 | 147.7 | 1.96× faster |
| empty | 1,024 elements | 154.6 | 78.8 | 1.96× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,708.3 | 2,400.0 | 1.96× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 530.0 | 270.0 | 1.96× faster |
| Arguments: bincount minlength | 8 elements | 328.5 | 167.3 | 1.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,928.6 | 2,000.0 | 1.96× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 564.1 | 287.1 | 1.96× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,415.6 | 1,229.3 | 1.97× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 255,560.0 | 129,960.0 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 13,146.0 | 6,684.5 | 1.97× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,662.5 | 2,879.2 | 1.97× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,459.0 | 12,944.7 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,481.6 | 1,767.2 | 1.97× faster |
| Array method: flatten | 1,024 elements | 350.4 | 177.8 | 1.97× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 822.3 | 417.2 | 1.97× faster |
| bitwise xor | 1,024 elements | 487.1 | 247.1 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,539.1 | 1,287.5 | 1.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,800.0 | 8,010.0 | 1.97× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 572.3 | 289.8 | 1.97× faster |
| argmin | 1,024 elements | 1,279.2 | 647.2 | 1.98× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,800.0 | 2,425.0 | 1.98× faster |
| size | 3 elements | 207.0 | 104.5 | 1.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 7,980.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,416.0 | 1,723.8 | 1.98× faster |
| frombuffer | 1,024 elements | 196.8 | 99.2 | 1.98× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,808.3 | 2,425.0 | 1.98× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 716.8 | 361.2 | 1.98× faster |
| arange: integer step | 576 elements | 471.3 | 237.5 | 1.98× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,487.7 | 1,252.3 | 1.99× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,840.2 | 1,927.8 | 1.99× faster |
| Arguments: astype dtype | 8 × 3, float64 | 264.0 | 132.5 | 1.99× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 281.2 | 1.99× faster |
| squared length | 128 values, packed bool | 220.5 | 110.5 | 2.00× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,070.3 | 1,037.5 | 2.00× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,118.2 | 7,563.6 | 2.00× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,329.7 | 1,165.2 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 260.0 | 130.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place true divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,052.6 | 1,526.3 | 2.00× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,354.5 | 7,172.7 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,459.8 | 1,228.9 | 2.00× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,931.7 | 965.0 | 2.00× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,452.7 | 1,225.3 | 2.00× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 184,138.0 | 91,984.0 | 2.00× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,970.2 | 66,386.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,328.9 | 1,162.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,581.0 | 1,785.7 | 2.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 129,120.0 | 64,300.0 | 2.01× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,896.5 | 1,442.1 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.5 | 284.4 | 2.01× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,553.7 | 66,437.0 | 2.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,073.8 | 1,031.3 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,476.0 | 1,231.0 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,570.0 | 3,264.0 | 2.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,700.0 | 1,838.1 | 2.01× faster |
| minimum | 512 × 1, float64 | 474.7 | 235.7 | 2.01× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,383.1 | 1,183.1 | 2.01× faster |
| Array method: copy | 3 elements | 180.8 | 89.8 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 977.0 | 485.0 | 2.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 133,288.5 | 66,068.5 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.5 | 282.0 | 2.02× faster |
| log10 | 3 elements | 287.5 | 142.2 | 2.02× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,996.5 | 1,482.5 | 2.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,705.5 | 1,338.3 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 376.3 | 186.0 | 2.02× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.5 | 955.2 | 2.02× faster |
| log1p | 3 elements | 285.2 | 141.0 | 2.02× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 605.5 | 299.2 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 599.2 | 296.1 | 2.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,057.0 | 1,015.8 | 2.03× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 183,898.0 | 90,772.0 | 2.03× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 721.8 | 355.8 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.8 | 296.1 | 2.03× faster |
| fmin | 3 elements | 311.5 | 153.5 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,174.0 | 1,071.3 | 2.03× faster |
| Arguments: empty like shape | 8 × 3, float64 | 288.5 | 142.0 | 2.03× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,464.0 | 2,196.5 | 2.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 281.2 | 2.03× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 249.0 | 122.2 | 2.04× faster |
| fabs | 3 elements | 275.5 | 135.3 | 2.04× faster |
| integer remainder | 3 elements, int64 | 266.0 | 130.6 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.1 | 289.1 | 2.04× faster |
| Output reuse: assign float to bool | 576 elements | 375.5 | 184.3 | 2.04× faster |
| Output reuse: assign bool to bool | 576 elements | 374.5 | 183.8 | 2.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 5,250.0 | 2.04× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,996.5 | 1,470.2 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 589.5 | 289.1 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.7 | 275.0 | 2.04× faster |
| integer mod | 3 elements, int64 | 267.3 | 130.6 | 2.05× faster |
| fmax | 3 elements | 309.3 | 151.0 | 2.05× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.8 | 275.8 | 2.05× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,019.3 | 1,471.9 | 2.05× faster |
| Array method: copy | 1,024 elements | 358.2 | 174.4 | 2.05× faster |
| integer subtract | 1,024 elements, int64 | 507.3 | 246.7 | 2.06× faster |
| full | 1,024 elements | 788.5 | 383.5 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 570.3 | 277.3 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 565.6 | 275.0 | 2.06× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,126.2 | 7,839.0 | 2.06× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,205.3 | 1,557.9 | 2.06× faster |
| Contour: fill rows | 40 × 2, float64 | 454.0 | 220.5 | 2.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 309,407.3 | 150,220.5 | 2.06× faster |
| bitwise or | 1,024 elements | 483.2 | 234.4 | 2.06× faster |
| arange: float stop | 576 elements | 530.7 | 257.2 | 2.06× faster |
| expm1 | 3 elements | 282.3 | 136.8 | 2.06× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 25,035.6 | 12,127.7 | 2.06× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,029,266.7 | 498,433.3 | 2.07× faster |
| logical or | 1,024 elements | 1,039.3 | 503.3 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 568.0 | 275.0 | 2.07× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,695.7 | 127,171.5 | 2.07× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 139,640.0 | 67,552.0 | 2.07× faster |
| bitwise and | 1,024 elements | 484.5 | 234.2 | 2.07× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,180.0 | 570.0 | 2.07× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,648.5 | 14,318.5 | 2.07× faster |
| exp | 3 elements | 274.5 | 132.5 | 2.07× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 117,675.8 | 56,789.0 | 2.07× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 138,214.0 | 66,698.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 664.5 | 320.5 | 2.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 99,860.0 | 48,140.0 | 2.07× faster |
| mod | 3 elements | 290.9 | 140.2 | 2.07× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,743.0 | 14,333.0 | 2.08× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.0 | 932.5 | 2.08× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,894.0 | 6,210.5 | 2.08× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 519.5 | 250.0 | 2.08× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,856.7 | 50,440.8 | 2.08× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,140.4 | 1,510.5 | 2.08× faster |
| arcsin | 3 elements | 281.7 | 135.5 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 568.8 | 273.4 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 273.0 | 2.08× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,236.2 | 50,107.7 | 2.08× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 721.2 | 346.2 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,924.8 | 924.0 | 2.08× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,145.6 | 1,507.0 | 2.09× faster |
| log2 | 3 elements | 278.3 | 133.2 | 2.09× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 129,860.0 | 62,160.0 | 2.09× faster |
| arctan | 3 elements | 281.0 | 134.5 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 266.9 | 127.5 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,642.0 | 3,170.0 | 2.10× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 571.5 | 272.7 | 2.10× faster |
| subtract | 1,024 elements | 499.1 | 238.1 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 564.5 | 269.1 | 2.10× faster |
| count nonzero | 128 values, packed bool | 219.7 | 104.7 | 2.10× faster |
| integer add | 1,024 elements, int64 | 492.3 | 234.7 | 2.10× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,479.3 | 1,181.2 | 2.10× faster |
| log | 3 elements | 280.0 | 133.2 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.8 | 476.2 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 271.9 | 2.10× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,860.0 | 1,835.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.0 | 1,203.5 | 2.10× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 116,675.7 | 55,440.5 | 2.10× faster |
| frombuffer | 3 elements | 193.8 | 92.0 | 2.11× faster |
| Output reuse: assign int to bool | 576 elements | 377.0 | 179.0 | 2.11× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,850.5 | 878.4 | 2.11× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,919.3 | 910.8 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,507.7 | 715.4 | 2.11× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,958.8 | 928.9 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,513.8 | 716.9 | 2.11× faster |
| multiply | 1,024 elements | 501.3 | 237.4 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 264.8 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 596.9 | 282.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,946.1 | 919.5 | 2.12× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 141,602.0 | 66,904.0 | 2.12× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,521.3 | 3,079.7 | 2.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 5,050.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,949.6 | 919.5 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 499.7 | 235.5 | 2.12× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,624.2 | 12,077.0 | 2.12× faster |
| random.randint | 1,024 elements | 8,344.2 | 3,931.5 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.2 | 452.3 | 2.12× faster |
| ndim | 1,024 elements | 172.0 | 81.0 | 2.12× faster |
| ndim | 3 elements | 171.5 | 80.7 | 2.12× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 138,430.0 | 65,104.0 | 2.13× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,137.5 | 1,945.8 | 2.13× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,206.2 | 1,037.3 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 455.2 | 214.0 | 2.13× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,859.8 | 874.2 | 2.13× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,855.7 | 872.2 | 2.13× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,847.4 | 868.0 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 592.2 | 278.1 | 2.13× faster |
| logical and | 1,024 elements | 1,034.8 | 485.8 | 2.13× faster |
| Array method: flatten | 3 elements | 183.1 | 85.9 | 2.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,277.3 | 55,511.3 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 444.0 | 208.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,673.4 | 1,251.6 | 2.14× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,691.0 | 2,195.0 | 2.14× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 178,990.0 | 83,722.0 | 2.14× faster |
| Output reuse: copysign | 512 × 3, float64 | 963.7 | 450.5 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.2 | 1,180.5 | 2.14× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,968.0 | 919.6 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,148.0 | 1,470.7 | 2.14× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,166.7 | 1,945.8 | 2.14× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,608.0 | 63,306.0 | 2.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.0 | 896.0 | 2.14× faster |
| rint | 3 elements | 271.5 | 126.5 | 2.15× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,088.5 | 972.7 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 279.3 | 2.15× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,293.0 | 1,998.0 | 2.15× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,576.7 | 1,199.0 | 2.15× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,187.5 | 1,945.8 | 2.15× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,179.2 | 1,941.7 | 2.15× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 102,698.0 | 47,706.0 | 2.15× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 530.0 | 246.0 | 2.15× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 186,296.0 | 86,416.0 | 2.16× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 867.3 | 402.3 | 2.16× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,187.5 | 1,941.7 | 2.16× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 272,306.0 | 126,234.0 | 2.16× faster |
| arange: fractional step | 576 elements | 564.3 | 261.5 | 2.16× faster |
| logical xor | 1,024 elements | 983.2 | 455.2 | 2.16× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,137.0 | 48,152.3 | 2.16× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 479.5 | 221.5 | 2.16× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,854.0 | 45,190.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,521.1 | 1,164.1 | 2.17× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 79,503.0 | 36,636.0 | 2.17× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 7,221.5 | 3,327.5 | 2.17× faster |
| remainder | 3 elements | 289.0 | 133.1 | 2.17× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 530.0 | 244.0 | 2.17× faster |
| 3D vector unary plus | pre-existing rows | 258.2 | 118.8 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,842.5 | 4,523.5 | 2.18× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,225.0 | 1,941.7 | 2.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,878.5 | 3,159.5 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 724.6 | 332.8 | 2.18× faster |
| empty like | 3 elements | 244.5 | 112.2 | 2.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,063.6 | 6,454.5 | 2.18× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 515.6 | 236.6 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.0 | 1,166.0 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,931.2 | 886.0 | 2.18× faster |
| Arguments: bincount weights | 8 elements | 382.0 | 175.2 | 2.18× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 271,966.0 | 124,722.0 | 2.18× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,026.0 | 928.8 | 2.18× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,194.5 | 1,463.3 | 2.18× faster |
| floor divide | 3 elements | 288.6 | 132.2 | 2.18× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,241.7 | 1,941.7 | 2.18× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,237.5 | 1,937.5 | 2.19× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,850.0 | 3,130.0 | 2.19× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,478.0 | 2,501.7 | 2.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,917.3 | 874.5 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 789.9 | 360.3 | 2.19× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,596.5 | 1,184.0 | 2.19× faster |
| arange: descending float | 576 elements | 562.0 | 256.0 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,590.8 | 724.6 | 2.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,295.3 | 590.0 | 2.20× faster |
| absolute | 1,024 elements | 429.7 | 195.7 | 2.20× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 139,686.0 | 63,604.0 | 2.20× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,297,900.0 | 1,500,560.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 610.2 | 277.3 | 2.20× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,200.0 | 6,000.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 269.0 | 122.3 | 2.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,007.7 | 457.5 | 2.20× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 584,833.3 | 265,300.0 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 351.2 | 159.3 | 2.21× faster |
| operator.xor | 1,024 elements | 502.5 | 227.6 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 530.0 | 2.21× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 138,422.0 | 62,660.0 | 2.21× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,918.5 | 7,204.5 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 748.4 | 338.3 | 2.21× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 378,846.3 | 171,153.2 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 746.5 | 337.1 | 2.21× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 747.7 | 337.5 | 2.22× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 532.0 | 240.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.5 | 257.8 | 2.22× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 143,514.0 | 64,684.0 | 2.22× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 471.5 | 212.5 | 2.22× faster |
| divide | 3 elements | 260.3 | 117.3 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,680.0 | 756.9 | 2.22× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.0 | 224.8 | 2.22× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,110.0 | 500.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 747.7 | 336.7 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 675.0 | 303.9 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,675.8 | 1,204.7 | 2.22× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,668.7 | 47,550.0 | 2.22× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,400.0 | 6,027.3 | 2.22× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 458.0 | 206.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.9 | 268.4 | 2.22× faster |
| isnan | 3 elements | 277.5 | 124.8 | 2.22× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 138,256.0 | 62,146.0 | 2.22× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,409.1 | 6,027.3 | 2.22× faster |
| add | 1,024 elements | 527.7 | 237.1 | 2.23× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,346.5 | 2,401.5 | 2.23× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 111,664.0 | 50,148.0 | 2.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,200.0 | 2.23× faster |
| trunc | 3 elements | 275.7 | 123.8 | 2.23× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.8 | 224.8 | 2.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,412.5 | 10,937.5 | 2.23× faster |
| Output reuse: left shift | 512 × 3, int64 | 699.5 | 313.2 | 2.23× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 300.0 | 2.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,462.5 | 10,950.0 | 2.23× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,462.5 | 10,950.0 | 2.23× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,954.2 | 874.7 | 2.23× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,437.5 | 10,937.5 | 2.23× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,948.0 | 7,136.0 | 2.23× faster |
| unravel index | 3 elements | 558.7 | 250.0 | 2.23× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 599.3 | 267.8 | 2.24× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,633.0 | 2,068.5 | 2.24× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 5,000.0 | 2.24× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 5,000.0 | 2.24× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 90,236.0 | 40,278.0 | 2.24× faster |
| Arguments: sort axis | 8 × 3, float64 | 806.0 | 359.8 | 2.24× faster |
| signbit | 3 elements | 278.5 | 124.3 | 2.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 113,192.0 | 50,494.8 | 2.24× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 94,296.0 | 42,026.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 736.3 | 328.1 | 2.24× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,091.8 | 46,816.0 | 2.24× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,111.8 | 47,709.2 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 740.6 | 329.7 | 2.25× faster |
| isinf | 3 elements | 279.8 | 124.5 | 2.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,078.0 | 3,148.5 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 732.0 | 325.4 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 257.0 | 2.25× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,476.0 | 3,320.5 | 2.25× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,398.5 | 2,397.5 | 2.25× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,266.7 | 35,200.0 | 2.25× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 89,952.0 | 39,944.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,054.3 | 1,356.3 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 283,044.0 | 125,656.0 | 2.25× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,605.5 | 1,156.5 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,209.0 | 1,424.2 | 2.25× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,629.2 | 723.1 | 2.25× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,626.2 | 721.5 | 2.25× faster |
| Arguments: interp period | 512 elements | 11,385.0 | 5,050.0 | 2.25× faster |
| bincount | 3 elements | 314.5 | 139.5 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 746.9 | 331.3 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,490.0 | 47,222.5 | 2.26× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 294,732.0 | 130,680.0 | 2.26× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 298,556.5 | 132,292.5 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 645.7 | 285.9 | 2.26× faster |
| full like | 1,024 elements | 980.2 | 434.0 | 2.26× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,730.8 | 766.2 | 2.26× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,730.8 | 766.2 | 2.26× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 297,212.0 | 131,558.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 367.2 | 162.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 686.7 | 303.9 | 2.26× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,533.5 | 46,236.2 | 2.26× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,043.0 | 903.0 | 2.26× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,110.7 | 2,258.7 | 2.26× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,052.8 | 906.5 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 745.3 | 328.9 | 2.27× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,964.5 | 866.4 | 2.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,700.0 | 46,609.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,037.5 | 1,338.7 | 2.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 84,033.3 | 37,033.3 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 569.1 | 250.8 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 369.9 | 162.9 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.3 | 253.9 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 509.5 | 224.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,044.5 | 1,338.3 | 2.27× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.5 | 849.2 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,766.7 | 37,233.3 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 83,966.7 | 36,866.7 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 768.0 | 337.1 | 2.28× faster |
| add | 3 elements | 266.6 | 117.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 370.3 | 162.5 | 2.28× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,030.2 | 890.7 | 2.28× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.0 | 850.2 | 2.28× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,099.0 | 2,234.2 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 565.2 | 247.7 | 2.28× faster |
| 2D vector unary plus | pre-existing rows | 269.4 | 118.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,051.2 | 1,336.7 | 2.28× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,966.7 | 33,266.7 | 2.28× faster |
| positive | 1,024 elements | 660.4 | 289.2 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,051.2 | 1,335.5 | 2.28× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 299,584.0 | 131,118.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 850.0 | 371.5 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 597.7 | 260.9 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 250.0 | 2.29× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,467.0 | 2,385.5 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 248.4 | 2.29× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 108,626.0 | 47,300.0 | 2.30× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,939.2 | 844.0 | 2.30× faster |
| operator.floordiv | 3 elements | 285.3 | 124.2 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.6 | 246.9 | 2.30× faster |
| true divide | 3 elements | 269.6 | 117.2 | 2.30× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 313,790.0 | 136,428.0 | 2.30× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,310.0 | 1,004.3 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,467.5 | 46,278.0 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,569.5 | 1,550.4 | 2.30× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,933,300.0 | 839,320.0 | 2.30× faster |
| fromiter | 3 elements | 414.8 | 180.0 | 2.30× faster |
| result type | 1,024 elements | 147.4 | 64.0 | 2.31× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 300.0 | 130.0 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.7 | 290.6 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 821.1 | 355.5 | 2.31× faster |
| Output reuse: multiply | 512 × 3, float64 | 667.7 | 289.0 | 2.31× faster |
| ones | 1,024 elements | 787.0 | 340.5 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 605.1 | 261.7 | 2.31× faster |
| bitwise invert | 1,024 elements | 433.1 | 187.3 | 2.31× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 116,954.0 | 50,540.0 | 2.31× faster |
| integer operator.positive | 3 elements, int64 | 275.0 | 118.8 | 2.31× faster |
| abs | 1,024 elements | 431.9 | 186.6 | 2.31× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,540.0 | 2,393.5 | 2.31× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 108,420.0 | 46,836.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 607.8 | 262.5 | 2.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,414.3 | 5,357.1 | 2.32× faster |
| negative | 1,024 elements | 431.0 | 186.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 397.7 | 171.5 | 2.32× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,428.6 | 5,357.1 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.8 | 247.3 | 2.32× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 25,300.0 | 10,900.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 625.8 | 269.5 | 2.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 149,134.0 | 64,191.0 | 2.32× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 648.0 | 278.9 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.8 | 247.7 | 2.32× faster |
| positive | 3 elements | 246.2 | 105.9 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 401.6 | 172.7 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 785.9 | 337.9 | 2.33× faster |
| fmin.different | 3 elements | 302.5 | 130.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 673.4 | 289.1 | 2.33× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 7,244.0 | 3,108.0 | 2.33× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 302.5 | 129.7 | 2.33× faster |
| in-place left shift | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 645.7 | 276.6 | 2.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,642.9 | 5,414.3 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 772.7 | 330.9 | 2.34× faster |
| invert | 1,024 elements | 437.2 | 187.2 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 814.8 | 348.8 | 2.34× faster |
| subtract | 3 elements | 266.5 | 114.1 | 2.34× faster |
| result type | 3 elements | 149.3 | 63.9 | 2.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 92,000.0 | 39,366.7 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 639.1 | 273.4 | 2.34× faster |
| reshape | 1,024 elements | 512.5 | 219.2 | 2.34× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 461.7 | 197.5 | 2.34× faster |
| Arguments: transpose axes | 8 × 3, float64 | 345.5 | 147.7 | 2.34× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 25,566.7 | 10,933.3 | 2.34× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,428.6 | 5,314.3 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,428.6 | 5,314.3 | 2.34× faster |
| bitwise not | 1,024 elements | 438.4 | 187.4 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 768.8 | 328.5 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,571.4 | 5,371.4 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 608.2 | 259.8 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 96,800.0 | 41,333.3 | 2.34× faster |
| divmod | 3 elements | 610.1 | 260.5 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 91,933.3 | 39,233.3 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,500.0 | 5,328.6 | 2.35× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 358,900.0 | 152,960.0 | 2.35× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 458.8 | 195.5 | 2.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,366.7 | 13,366.7 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,438.3 | 1,464.8 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 807.0 | 343.7 | 2.35× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 499.5 | 212.7 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 814.8 | 346.9 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 877.7 | 373.4 | 2.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,628.6 | 5,371.4 | 2.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 91,700.0 | 39,000.0 | 2.35× faster |
| integer minimum | 3 elements, int64 | 266.8 | 113.5 | 2.35× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,332.0 | 2,266.2 | 2.35× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 81,800.0 | 34,766.7 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.3 | 246.1 | 2.35× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,400.0 | 13,333.3 | 2.36× faster |
| multiply | 3 elements | 268.4 | 113.9 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 734.4 | 311.7 | 2.36× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,333.3 | 32,400.0 | 2.36× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,457,216.7 | 12,073,933.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,666.7 | 13,433.3 | 2.36× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 93,000.0 | 39,433.3 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 305,772.0 | 129,526.0 | 2.36× faster |
| integer divmod | 3 elements, int64 | 592.0 | 250.8 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 710.2 | 300.8 | 2.36× faster |
| integer maximum | 3 elements, int64 | 268.2 | 113.5 | 2.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 93,133.3 | 39,400.0 | 2.36× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,823.2 | 140,798.5 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,844.9 | 1,626.6 | 2.36× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,778.5 | 2,020.5 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 671.1 | 283.6 | 2.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,666.7 | 1,971.4 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 664.1 | 280.5 | 2.37× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,487.5 | 1,050.0 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,266.7 | 38,933.3 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,848.4 | 1,622.7 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 571.1 | 240.6 | 2.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 80,933.3 | 34,100.0 | 2.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 664.0 | 279.7 | 2.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,100.0 | 38,800.0 | 2.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,166.7 | 32,500.0 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,500.0 | 13,266.7 | 2.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,927.0 | 2,074.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,833.3 | 13,400.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 243.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,700.0 | 13,333.3 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 717.3 | 301.5 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,566.7 | 13,266.7 | 2.38× faster |
| integer positive | 3 elements, int64 | 251.8 | 105.8 | 2.38× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,276.5 | 28,265.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 239.5 | 2.38× faster |
| integer subtract | 3 elements, int64 | 263.8 | 110.7 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 238.3 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 335.5 | 2.38× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,089,040.0 | 876,180.0 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 450.7 | 189.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,571.2 | 113,019.7 | 2.39× faster |
| logical or | 3 elements | 270.7 | 113.5 | 2.39× faster |
| integer negative | 1,024 elements, int64 | 448.1 | 187.6 | 2.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,199,260.0 | 3,012,060.0 | 2.39× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 449,464.2 | 188,001.3 | 2.39× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 464.0 | 194.0 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 578.5 | 241.8 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,431.5 | 598.0 | 2.39× faster |
| minimum | 3 elements | 271.6 | 113.3 | 2.40× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,429.5 | 596.3 | 2.40× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 470.0 | 196.0 | 2.40× faster |
| logical not | 1,024 elements | 697.0 | 290.6 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 686.3 | 285.9 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 281.3 | 2.40× faster |
| Output reuse: add | 512 × 3, float64 | 670.8 | 279.3 | 2.40× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 462.7 | 192.5 | 2.40× faster |
| bitwise or | 3 elements | 265.2 | 110.3 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 725.0 | 301.6 | 2.40× faster |
| Output reuse: minimum | 512 × 3, float64 | 905.0 | 376.3 | 2.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,742.9 | 1,971.4 | 2.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,742.9 | 1,971.4 | 2.41× faster |
| right shift | 3 elements | 265.0 | 110.1 | 2.41× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 472.0 | 196.0 | 2.41× faster |
| shape | 3 elements | 197.5 | 82.0 | 2.41× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 417,434.2 | 173,275.2 | 2.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 343,015.5 | 142,284.8 | 2.41× faster |
| array | 3 elements | 245.8 | 101.9 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 743.4 | 308.2 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.9 | 284.4 | 2.41× faster |
| tan | 3 elements | 253.6 | 105.1 | 2.41× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,490.5 | 1,861.0 | 2.41× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,788.5 | 1,984.5 | 2.41× faster |
| bitwise and | 3 elements | 264.9 | 109.8 | 2.41× faster |
| maximum | 3 elements | 273.9 | 113.3 | 2.42× faster |
| bitwise xor | 3 elements | 265.3 | 109.7 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 765.6 | 316.4 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 341,163.5 | 140,962.3 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 669.5 | 276.6 | 2.42× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,575.5 | 1,063.8 | 2.42× faster |
| integer multiply | 3 elements, int64 | 266.3 | 109.9 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 664.5 | 274.2 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 715.6 | 295.3 | 2.42× faster |
| bitwise not | 3 elements | 246.7 | 101.8 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 752.0 | 310.2 | 2.42× faster |
| cos | 3 elements | 247.6 | 102.1 | 2.42× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,560.0 | 3,530.0 | 2.42× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 970.0 | 400.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.0 | 1,414.8 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.8 | 284.4 | 2.43× faster |
| sin | 3 elements | 252.6 | 104.0 | 2.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 925.7 | 381.2 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| in-place mod | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,928.6 | 2,028.6 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 581.2 | 239.1 | 2.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,809.5 | 1,976.2 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 866.0 | 355.5 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 734.8 | 301.6 | 2.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,272.7 | 5,036.4 | 2.44× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,454.5 | 5,109.1 | 2.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,852.4 | 1,990.5 | 2.44× faster |
| logical and | 3 elements | 277.0 | 113.6 | 2.44× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,156,780.0 | 1,704,200.0 | 2.44× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,218.2 | 909.1 | 2.44× faster |
| arange: float dtype | 576 elements | 524.0 | 214.7 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 725.0 | 296.9 | 2.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,300.0 | 5,036.4 | 2.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 33,133.3 | 13,566.7 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,998.0 | 1,227.3 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 786.3 | 321.9 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,474.2 | 1,012.2 | 2.44× faster |
| Output reuse: take | 512 × 3, float64 | 3,469.8 | 1,418.5 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 751.2 | 307.0 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 870.3 | 355.5 | 2.45× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,502.0 | 1,838.7 | 2.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.7 | 281.2 | 2.45× faster |
| left shift | 3 elements | 267.4 | 109.2 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 694.5 | 283.6 | 2.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,314.8 | 2,168.8 | 2.45× faster |
| integer operator.multiply | 1,024 elements, int64 | 843.1 | 343.8 | 2.45× faster |
| Array protocol: unpickle | 3 int64 elements | 2,017.4 | 822.3 | 2.45× faster |
| operator.divmod | 3 elements | 657.2 | 267.8 | 2.45× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,472.7 | 5,081.8 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,668.0 | 1,492.2 | 2.46× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,156.0 | 15,111.5 | 2.46× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 451,279.0 | 183,496.2 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 855.1 | 347.7 | 2.46× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 911.0 | 370.3 | 2.46× faster |
| Array method: prod | 3 elements | 487.2 | 198.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 686.7 | 278.9 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 718.0 | 291.4 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 585.2 | 237.5 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 733.6 | 297.7 | 2.46× faster |
| arange | 1,024 elements | 543.5 | 220.5 | 2.46× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,812.3 | 1,140.4 | 2.47× faster |
| shape | 1,024 elements | 202.3 | 82.0 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 678.5 | 275.0 | 2.47× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 459.5 | 186.0 | 2.47× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 5,014.3 | 2,028.6 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 728.1 | 294.5 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 752.7 | 304.3 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 676.6 | 273.4 | 2.47× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,386.3 | 560.0 | 2.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,881.0 | 1,971.4 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.7 | 278.1 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,430.0 | 5,422.0 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 596.1 | 240.6 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 857.8 | 346.1 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 274.2 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.4 | 278.9 | 2.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,987.7 | 1,204.6 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 658.2 | 265.2 | 2.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,990.8 | 1,204.6 | 2.48× faster |
| Array protocol: pickle | 3 int64 elements | 3,282.8 | 1,321.8 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 669.5 | 269.5 | 2.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,983.1 | 1,200.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 427.3 | 171.9 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 676.2 | 271.9 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,360.5 | 1,351.2 | 2.49× faster |
| Contour: multiply row | 32 × 3, float64 | 634.5 | 255.0 | 2.49× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 745.2 | 299.5 | 2.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 863.3 | 346.9 | 2.49× faster |
| reshape | 3 elements | 511.0 | 205.2 | 2.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,976.9 | 1,195.4 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,385.0 | 4,170.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 816.8 | 327.7 | 2.49× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,792.5 | 9,143.0 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,995.3 | 1,200.8 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,473.0 | 1,391.4 | 2.50× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,924.2 | 1,970.5 | 2.50× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,801.8 | 1,121.1 | 2.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 691.7 | 276.7 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 380.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 864.8 | 345.7 | 2.50× faster |
| integer abs | 3 elements, int64 | 243.4 | 97.3 | 2.50× faster |
| sqrt | 3 elements | 241.1 | 96.3 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 753.1 | 300.8 | 2.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,916.5 | 14,338.0 | 2.50× faster |
| arccos | 3 elements | 264.5 | 105.6 | 2.51× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,800.0 | 5,109.1 | 2.51× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,800.0 | 5,109.1 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.9 | 278.1 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 748.8 | 298.8 | 2.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,645.5 | 5,045.5 | 2.51× faster |
| integer absolute | 3 elements, int64 | 243.5 | 97.1 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,002.7 | 1,197.3 | 2.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,654.5 | 5,045.5 | 2.51× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,040.8 | 1,210.7 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,670.0 | 5,442.0 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,827.7 | 1,523.0 | 2.51× faster |
| bitwise invert | 3 elements | 244.0 | 96.9 | 2.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,312.7 | 1,710.5 | 2.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,087.7 | 1,224.6 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| integer add | 3 elements, int64 | 278.4 | 110.3 | 2.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,192.3 | 1,264.6 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 728.5 | 288.3 | 2.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,307.5 | 1,704.3 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 652.7 | 258.2 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,063.1 | 1,210.8 | 2.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 8,333.3 | 3,290.5 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,050.8 | 1,204.6 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,210.8 | 1,267.7 | 2.53× faster |
| invert | 3 elements | 258.4 | 102.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 452.9 | 178.6 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 4,515.0 | 1,780.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,157.0 | 1,244.5 | 2.54× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 105,480.0 | 41,580.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,053.5 | 809.4 | 2.54× faster |
| integer negative | 3 elements, int64 | 259.3 | 102.1 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 712.5 | 280.5 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,186.2 | 1,253.8 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 803.1 | 316.0 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,070.8 | 1,207.7 | 2.54× faster |
| Contour: multiply row | 36 × 2, float64 | 634.5 | 249.5 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 681.6 | 268.0 | 2.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 73,466.7 | 28,866.7 | 2.55× faster |
| Arguments: argsort axis | 8 × 3, float64 | 922.0 | 362.2 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 719.9 | 282.8 | 2.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,212.3 | 1,261.5 | 2.55× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.5 | 145.5 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 857.8 | 336.7 | 2.55× faster |
| Arguments: take clip | 8 × 3, float64 | 718.5 | 282.0 | 2.55× faster |
| Contour: multiply row | 31 × 3, float64 | 640.0 | 251.0 | 2.55× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,020.0 | 400.0 | 2.55× faster |
| floor | 3 elements | 245.8 | 96.3 | 2.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 8,376.2 | 3,281.0 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,107.7 | 1,216.9 | 2.55× faster |
| empty like | 1,024 elements | 276.5 | 108.3 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,081.5 | 1,206.2 | 2.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 286,760.0 | 112,240.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 688.8 | 269.5 | 2.56× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 373,417.2 | 146,052.2 | 2.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,428.6 | 3,295.2 | 2.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 687.0 | 268.5 | 2.56× faster |
| greater equal | 3 elements | 275.4 | 107.6 | 2.56× faster |
| integer operator.remainder | 3 elements, int64 | 295.9 | 115.6 | 2.56× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,544.8 | 603.5 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 694.1 | 271.1 | 2.56× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 273,240.0 | 106,660.0 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 249.9 | 97.4 | 2.56× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,677.5 | 654.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 697.7 | 271.9 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,103.1 | 1,209.2 | 2.57× faster |
| logical xor | 3 elements | 280.7 | 109.4 | 2.57× faster |
| abs | 3 elements | 262.2 | 102.1 | 2.57× faster |
| vecdot | 1,024 elements | 950.5 | 370.2 | 2.57× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 829.5 | 323.0 | 2.57× faster |
| negative | 3 elements | 249.0 | 97.0 | 2.57× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 550.0 | 214.0 | 2.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,471.4 | 3,295.2 | 2.57× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,269.2 | 2,049.3 | 2.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,181.0 | 3,181.0 | 2.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,457.1 | 3,285.7 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 915.6 | 355.5 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 655.1 | 254.3 | 2.58× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,791.8 | 68,213.0 | 2.58× faster |
| column stack | 3 elements | 1,278.0 | 495.7 | 2.58× faster |
| Contour: multiply row | 48 × 2, float64 | 675.5 | 262.0 | 2.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,106.2 | 1,204.6 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 693.2 | 268.8 | 2.58× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,762.0 | 683.0 | 2.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,209.5 | 3,181.0 | 2.58× faster |
| Contour: multiply row | 40 × 2, float64 | 653.0 | 253.0 | 2.58× faster |
| absolute | 3 elements | 251.1 | 97.2 | 2.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,519.0 | 3,295.2 | 2.59× faster |
| logical not | 3 elements | 250.8 | 97.0 | 2.59× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,585.0 | 2,160.0 | 2.59× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,435,460.0 | 2,486,720.0 | 2.59× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,574.5 | 2,540.0 | 2.59× faster |
| around.decimals | 3 elements | 1,561.0 | 603.0 | 2.59× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 100,000.0 | 38,620.0 | 2.59× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,687.0 | 651.5 | 2.59× faster |
| Array method: min | 3 elements | 406.4 | 156.9 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.1 | 255.5 | 2.59× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,005.2 | 68,293.8 | 2.59× faster |
| Contour: multiply row | 47 × 2, float64 | 676.5 | 261.0 | 2.59× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,201.0 | 2,391.5 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 682.8 | 263.3 | 2.59× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 1,430.0 | 2.59× faster |
| integer equal | 3 elements, int64 | 265.9 | 102.5 | 2.60× faster |
| ceil | 3 elements | 246.1 | 94.7 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 723.4 | 278.5 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.2 | 1,168.0 | 2.60× faster |
| integer less | 3 elements, int64 | 266.8 | 102.6 | 2.60× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 863.0 | 332.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,491.4 | 1,342.6 | 2.60× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,094.0 | 805.0 | 2.60× faster |
| Array method: max | 3 elements | 408.8 | 157.1 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,961.5 | 2,673.5 | 2.60× faster |
| Contour: readonly view | 1,000 × 2, float64 | 189.0 | 72.5 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,152.3 | 1,208.2 | 2.61× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,742.5 | 19,063.8 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 724.2 | 277.3 | 2.61× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 850.0 | 325.5 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.5 | 117.8 | 2.61× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 865.0 | 331.0 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,637.5 | 7,512.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.4 | 1,204.3 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,612.5 | 1,381.6 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,612.5 | 7,500.0 | 2.62× faster |
| not equal | 3 elements | 281.8 | 107.7 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,866.7 | 21,733.3 | 2.62× faster |
| integer not equal | 3 elements, int64 | 267.5 | 102.2 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,662.5 | 7,512.5 | 2.62× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,778.9 | 1,061.4 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,766.7 | 21,666.7 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 656.3 | 250.4 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,833.3 | 21,666.7 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,675.0 | 7,500.0 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,875.0 | 7,575.0 | 2.62× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,984.0 | 756.0 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,762.5 | 7,525.0 | 2.63× faster |
| integer greater equal | 3 elements, int64 | 269.0 | 102.4 | 2.63× faster |
| Contour: readonly view | 12 × 2, float64 | 190.5 | 72.5 | 2.63× faster |
| Contour: readonly view | 36 × 2, float64 | 190.5 | 72.5 | 2.63× faster |
| Contour: readonly view | 100 × 2, float64 | 190.5 | 72.5 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,933.3 | 21,666.7 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 753.5 | 286.7 | 2.63× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,630.0 | 1,380.0 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,733.3 | 21,566.7 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,862.5 | 7,550.0 | 2.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,737.5 | 7,500.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 721.9 | 274.2 | 2.63× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,346.0 | 8,484.5 | 2.63× faster |
| repeat | 3 elements | 606.0 | 230.0 | 2.63× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,444.2 | 8,515.3 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,033.3 | 21,633.3 | 2.64× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,942.1 | 1,115.8 | 2.64× faster |
| integer greater | 3 elements, int64 | 270.9 | 102.7 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 733.6 | 278.1 | 2.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,676.5 | 635.5 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,133.3 | 21,633.3 | 2.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,570.0 | 1,730.0 | 2.64× faster |
| fromiter | 1,024 elements | 18,139.0 | 6,865.7 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 647.7 | 244.9 | 2.64× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,080.7 | 408.3 | 2.65× faster |
| atleast 1d | 3 elements | 235.0 | 88.7 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,809.5 | 2,947.6 | 2.65× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 104,380.0 | 39,360.0 | 2.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,977.0 | 126,670.7 | 2.65× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 490.0 | 2.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,961,080.0 | 2,999,220.0 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,814.3 | 2,942.9 | 2.66× faster |
| round.decimals | 3 elements | 1,576.5 | 593.5 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,960.5 | 7,134.5 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,283.2 | 123,467.5 | 2.66× faster |
| 2D vector addition | pre-existing rows | 285.6 | 107.4 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 714.8 | 268.8 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 727.3 | 273.4 | 2.66× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,166.5 | 2,318.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 754.7 | 283.6 | 2.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,890.5 | 2,961.9 | 2.66× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 13,723.8 | 5,151.5 | 2.66× faster |
| less equal | 3 elements | 271.8 | 102.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 765.2 | 287.1 | 2.67× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,381,366.7 | 518,166.7 | 2.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,161.5 | 1,561.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 273.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place add | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place subtract | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,194,640.0 | 447,660.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,153.9 | 807.0 | 2.67× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,812.3 | 1,052.6 | 2.67× faster |
| less | 3 elements | 274.7 | 102.8 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 664.1 | 248.4 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,062.0 | 7,131.0 | 2.67× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,128.7 | 1,917.5 | 2.67× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,261.0 | 1,966.0 | 2.68× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,085.0 | 1,526.5 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 649.2 | 242.6 | 2.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 976.5 | 364.5 | 2.68× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,045.0 | 390.0 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,646.5 | 5,092.2 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 699.6 | 260.9 | 2.68× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 845.0 | 315.0 | 2.68× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,062.5 | 1,885.5 | 2.68× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,112.3 | 1,157.9 | 2.69× faster |
| Array method: sum | 1,024 elements | 609.4 | 226.6 | 2.69× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,081.5 | 1,518.0 | 2.69× faster |
| atleast 1d | 1,024 elements | 236.0 | 87.8 | 2.69× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,957.1 | 2,957.1 | 2.69× faster |
| bool | scalar 1,024 | 202.5 | 75.2 | 2.69× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,325.3 | 135,288.0 | 2.69× faster |
| sign | 3 elements | 263.9 | 98.0 | 2.69× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 100,540.0 | 37,260.0 | 2.70× faster |
| equal | 3 elements | 276.4 | 102.4 | 2.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,442.2 | 1,644.5 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 652.3 | 241.4 | 2.70× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 477.7 | 176.8 | 2.70× faster |
| greater | 3 elements | 280.5 | 103.6 | 2.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,147.6 | 3,009.5 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,448.8 | 903.9 | 2.71× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,137.0 | 788.0 | 2.71× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,404.8 | 1,623.8 | 2.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,985.7 | 2,942.9 | 2.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,124.6 | 1,150.9 | 2.71× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,613.5 | 123,198.3 | 2.72× faster |
| transpose | 16 × 64 | 317.3 | 116.7 | 2.72× faster |
| Output reuse: multiply | 8 × 3, float64 | 413.8 | 152.2 | 2.72× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,971.9 | 1,093.0 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 695.3 | 255.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| transpose | 1 × 3 | 311.7 | 114.5 | 2.72× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,482.0 | 1,645.7 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 360.2 | 132.3 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.8 | 253.9 | 2.72× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,414.3 | 1,619.0 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 772.3 | 283.2 | 2.73× faster |
| repeat | 1,024 elements | 1,799.8 | 659.8 | 2.73× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,824.6 | 1,035.1 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 710.2 | 260.2 | 2.73× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,150.0 | 1,520.0 | 2.73× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 856.0 | 313.5 | 2.73× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,037.0 | 746.0 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,609.0 | 5,349.2 | 2.73× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,181.0 | 2,995.2 | 2.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,409.5 | 1,614.3 | 2.73× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,932.8 | 1,073.5 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 262.3 | 96.0 | 2.73× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,955.7 | 715.7 | 2.73× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,325.0 | 850.0 | 2.74× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,996.2 | 10,234.0 | 2.74× faster |
| 3D vector subtraction | pre-existing rows | 284.6 | 104.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.6 | 253.1 | 2.74× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,404.8 | 1,609.5 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 585.7 | 214.0 | 2.74× faster |
| integer less equal | 3 elements, int64 | 280.2 | 102.4 | 2.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 8,057.1 | 2,942.9 | 2.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,231.0 | 1,910.0 | 2.74× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,817.5 | 1,028.1 | 2.74× faster |
| array equiv | 1,024 elements | 1,536.2 | 560.3 | 2.74× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 415,633.3 | 151,566.7 | 2.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,512.5 | 7,112.5 | 2.74× faster |
| Array method: readonly_view | 1,024 elements | 185.3 | 67.5 | 2.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,600.0 | 7,137.5 | 2.75× faster |
| 2D vector subtraction | pre-existing rows | 282.9 | 103.0 | 2.75× faster |
| bool | scalar 3 | 199.2 | 72.5 | 2.75× faster |
| in-place bitwise and | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,309.5 | 1,566.5 | 2.75× faster |
| array equal | 1,024 elements | 1,391.5 | 505.7 | 2.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,022.8 | 1,461.7 | 2.75× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,512.5 | 912.5 | 2.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,687.5 | 7,150.0 | 2.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,228.0 | 1,898.5 | 2.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,625.0 | 7,125.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 473.4 | 171.9 | 2.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,372.7 | 4,854.5 | 2.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,800.0 | 7,187.5 | 2.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,400.0 | 4,863.6 | 2.76× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,087.0 | 394.5 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 750.4 | 272.3 | 2.76× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,936.4 | 1,790.9 | 2.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 20,225.0 | 7,337.5 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 694.5 | 251.6 | 2.76× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,470.5 | 16,104.5 | 2.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.6 | 102.7 | 2.76× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,018.2 | 5,072.7 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.4 | 1,161.3 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,144.9 | 775.8 | 2.76× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,281.0 | 1,909.5 | 2.77× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,009.1 | 5,063.6 | 2.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,977.0 | 1,798.5 | 2.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,825.0 | 7,162.5 | 2.77× faster |
| Array method: astype | 1,024 elements | 656.8 | 237.1 | 2.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,775.0 | 7,137.5 | 2.77× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,167.0 | 782.0 | 2.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 20,433.3 | 2.77× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,165.0 | 781.0 | 2.77× faster |
| 3D vector addition | pre-existing rows | 285.7 | 103.0 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.5 | 248.4 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: full array fill | 8 × 3, float64 | 532.0 | 191.5 | 2.78× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 347,669.0 | 125,107.5 | 2.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 59,866.7 | 21,533.3 | 2.78× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 1,190.0 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,566.7 | 20,333.3 | 2.78× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,270.2 | 1,175.4 | 2.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 59,633.3 | 21,433.3 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,477.7 | 1,249.2 | 2.78× faster |
| 3D vector component-wise division | pre-existing rows | 295.1 | 105.9 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 59,900.0 | 21,500.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,512.1 | 901.6 | 2.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.2 | 102.0 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,334.8 | 5,140.2 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 477.3 | 171.1 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,733.3 | 20,333.3 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,833.3 | 20,366.7 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,330.5 | 5,134.8 | 2.79× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,892.3 | 678.0 | 2.79× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 319,700.0 | 114,520.0 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 59,933.3 | 21,466.7 | 2.79× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 498,790.5 | 178,650.5 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.1 | 249.2 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,136.7 | 764.8 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.2 | 924.2 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 248.4 | 2.80× faster |
| 2D vector component-wise division | pre-existing rows | 295.9 | 105.8 | 2.80× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 5,036.4 | 1,800.0 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 742.2 | 265.2 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.7 | 163.2 | 2.80× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,971.0 | 3,918.5 | 2.80× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,331.3 | 5,114.5 | 2.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,856.5 | 4,586.5 | 2.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 648.7 | 231.3 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,376.0 | 1,558.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.4 | 803.5 | 2.81× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 315,396.8 | 112,241.0 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,263.5 | 117,136.3 | 2.81× faster |
| mod | 1,024 elements | 7,552.4 | 2,685.4 | 2.81× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,870.5 | 664.7 | 2.81× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,164.5 | 413.8 | 2.81× faster |
| remainder | 1,024 elements | 7,554.1 | 2,682.9 | 2.82× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 330,474.3 | 117,338.5 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 484.4 | 171.9 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 644.3 | 228.5 | 2.82× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 14,200.0 | 5,036.4 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,582.8 | 915.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,264.8 | 802.0 | 2.82× faster |
| operator.xor | 3 elements | 284.3 | 100.7 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 2,000.0 | 2.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 396.3 | 140.3 | 2.83× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,182.0 | 1,126.0 | 2.83× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.5 | 243.0 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,654,400.0 | 584,580.0 | 2.83× faster |
| where | 3 elements | 558.8 | 197.4 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,004.7 | 354.7 | 2.83× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,867.2 | 658.7 | 2.83× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.3 | 99.9 | 2.84× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,635.2 | 4,807.4 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,193.7 | 1,125.8 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,625.8 | 925.0 | 2.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,920.0 | 96,140.0 | 2.84× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 212,280.0 | 74,720.0 | 2.84× faster |
| operator.left shift | 3 elements | 284.7 | 100.2 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,636.3 | 927.0 | 2.84× faster |
| Array method: readonly_view | 3 elements | 192.0 | 67.5 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 320,107.3 | 112,536.2 | 2.84× faster |
| diag | 32 elements | 1,061.8 | 373.3 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.0 | 792.6 | 2.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 242,140.0 | 85,000.0 | 2.85× faster |
| copy | 1,024 elements | 568.7 | 199.5 | 2.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 273,780.0 | 96,020.0 | 2.85× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,187.0 | 767.0 | 2.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,176.7 | 1,464.0 | 2.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,904.8 | 1,368.5 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 721.5 | 252.7 | 2.85× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,036.0 | 713.0 | 2.86× faster |
| Output reuse: round | 8 × 3, float64 | 615.5 | 215.5 | 2.86× faster |
| integer operator.multiply | 3 elements, int64 | 283.7 | 99.2 | 2.86× faster |
| operator.right shift | 3 elements | 285.9 | 100.0 | 2.86× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,022.0 | 1,056.0 | 2.86× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 240,360.0 | 83,980.0 | 2.86× faster |
| Output reuse: divide | 8 × 3, float64 | 411.5 | 143.8 | 2.86× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,177.8 | 2,157.7 | 2.86× faster |
| interp.unordered | 1,024 elements | 40,892.8 | 14,264.5 | 2.87× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 754,666.7 | 263,200.0 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 414.0 | 144.3 | 2.87× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,080.0 | 1,769.8 | 2.87× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 184,530.0 | 64,269.5 | 2.87× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 196,539.5 | 68,443.8 | 2.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 752.0 | 261.7 | 2.87× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,170,880.0 | 407,280.0 | 2.87× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 241,280.0 | 83,920.0 | 2.88× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,122.8 | 1,086.0 | 2.88× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,197.0 | 764.0 | 2.88× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 242,160.0 | 84,080.0 | 2.88× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,178.0 | 756.0 | 2.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 413.8 | 143.5 | 2.88× faster |
| vstack | 3 elements | 1,444.8 | 501.0 | 2.88× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,278.9 | 1,136.8 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.9 | 781.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,001.0 | 346.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.0 | 677.3 | 2.89× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,190.0 | 1,104.0 | 2.89× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,026.0 | 355.0 | 2.89× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 162,277.7 | 56,146.3 | 2.89× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,515.0 | 2,600.0 | 2.89× faster |
| ones like | 1,024 elements | 1,128.8 | 390.5 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 732.8 | 253.5 | 2.89× faster |
| Contour: assign row | 40 × 2, float64 | 199.5 | 69.0 | 2.89× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,033.0 | 357.0 | 2.89× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 101,000.0 | 34,900.0 | 2.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 3,800.0 | 2.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,966.3 | 96,331.2 | 2.90× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,022.5 | 353.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,345.5 | 464.5 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.7 | 780.5 | 2.90× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 219,680.0 | 75,720.0 | 2.90× faster |
| integer operator.add | 3 elements, int64 | 287.6 | 99.1 | 2.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,465.0 | 1,538.5 | 2.90× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,126.3 | 1,077.2 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,066.4 | 711.7 | 2.90× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,894.3 | 996.7 | 2.90× faster |
| Contour: bound column add | 40 × 2, float64 | 363.0 | 125.0 | 2.90× faster |
| integer operator.bitwise and | 3 elements, int64 | 289.8 | 99.8 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 127,338,216.7 | 43,832,866.7 | 2.91× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,264,440.0 | 435,220.0 | 2.91× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 99,260.0 | 34,160.0 | 2.91× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,540.5 | 42,477.0 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 397.7 | 136.7 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 736.3 | 253.1 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,495.3 | 1,545.3 | 2.91× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,014.0 | 348.5 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,955.5 | 671.9 | 2.91× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,777.0 | 4,390.0 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 392.3 | 134.8 | 2.91× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,495.0 | 1,887.5 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 261.4 | 89.8 | 2.91× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,919.2 | 658.7 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,955.5 | 671.1 | 2.91× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,007.8 | 345.7 | 2.92× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 97,020.0 | 33,280.0 | 2.92× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 285,220.0 | 97,820.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.8 | 668.4 | 2.92× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,474.8 | 1,534.3 | 2.92× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.2 | 135.5 | 2.92× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,672.0 | 1,600.5 | 2.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 122,414.2 | 41,933.5 | 2.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 3,800.0 | 2.92× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,037.0 | 355.0 | 2.92× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 327,737.7 | 112,140.2 | 2.92× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,550.5 | 1,898.0 | 2.92× faster |
| integer operator.invert | 3 elements, int64 | 262.2 | 89.6 | 2.93× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 418.5 | 143.0 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 702.0 | 239.8 | 2.93× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,011.8 | 89,365.0 | 2.93× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,062.0 | 703.0 | 2.93× faster |
| 2D vector negation | pre-existing rows | 260.9 | 88.9 | 2.93× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 442,366.7 | 150,600.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 769.0 | 261.5 | 2.94× faster |
| Output reuse: maximum | 8 × 3, float64 | 397.0 | 135.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| frombuffer.offset | 3 elements | 359.7 | 122.2 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 4,085.7 | 2.94× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,975.5 | 89,638.2 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,993.8 | 676.2 | 2.95× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,067.7 | 1,379.4 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 220.5 | 74.7 | 2.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,104.0 | 374.2 | 2.95× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 774,366.7 | 262,500.0 | 2.95× faster |
| floor divide | 1,024 elements | 7,741.7 | 2,624.2 | 2.95× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,142.1 | 1,064.9 | 2.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,014.3 | 4,071.4 | 2.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,014.3 | 4,071.4 | 2.95× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 349,333.5 | 118,351.0 | 2.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 756.6 | 256.3 | 2.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 11,985.7 | 4,057.1 | 2.95× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 286,297.5 | 96,897.7 | 2.95× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 771.5 | 261.0 | 2.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,888.3 | 638.5 | 2.96× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.7 | 142.0 | 2.96× faster |
| int64 | scalar 1,024 | 223.0 | 75.2 | 2.96× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,326.2 | 447.5 | 2.96× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 104,240.0 | 35,160.0 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.0 | 772.7 | 2.97× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 582.0 | 196.0 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 297.7 | 100.2 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,548.4 | 858.2 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 689.5 | 232.0 | 2.97× faster |
| fliplr | 1,024 elements | 316.5 | 106.5 | 2.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,343.3 | 1,459.5 | 2.98× faster |
| atleast 2d | 1,024 elements | 414.8 | 139.2 | 2.98× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 95,980.0 | 32,160.0 | 2.98× faster |
| Arguments: eye dtype | 8 × 3, int64 | 770.0 | 257.7 | 2.99× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 774.8 | 259.2 | 2.99× faster |
| sign | 1,024 elements | 976.9 | 326.9 | 2.99× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 45,053.8 | 15,075.3 | 2.99× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 265,407.7 | 88,763.3 | 2.99× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.3 | 231.0 | 2.99× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,156.1 | 1,054.4 | 2.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,136.3 | 713.7 | 2.99× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,777.7 | 20,263.5 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,750.0 | 8,250.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place subtract | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,800.0 | 8,262.5 | 3.00× faster |
| logical and: int64 / float scalar first | 576 elements | 1,136.5 | 378.5 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,345.7 | 4,776.2 | 3.00× faster |
| linalg.norm | 1,024 elements | 1,243.0 | 413.6 | 3.01× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 625.3 | 208.0 | 3.01× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 101,160.0 | 33,620.0 | 3.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 350,355.3 | 116,361.7 | 3.01× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,000.0 | 8,300.0 | 3.01× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,612.1 | 867.2 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,371.5 | 787.1 | 3.01× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,062.5 | 8,312.5 | 3.02× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,564,066.7 | 518,266.7 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,100.0 | 10,300.0 | 3.02× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 718.4 | 237.9 | 3.02× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,173.5 | 388.3 | 3.02× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,650.5 | 4,846.5 | 3.02× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,941.0 | 642.0 | 3.02× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,082.5 | 1,019.3 | 3.02× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,229.0 | 737.0 | 3.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,048.8 | 346.5 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 418.0 | 138.0 | 3.03× faster |
| intp | scalar 1,024 | 234.0 | 77.3 | 3.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,100.0 | 10,266.7 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 268.8 | 88.6 | 3.03× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,449.1 | 807.0 | 3.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,066.7 | 10,233.3 | 3.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,603.5 | 857.0 | 3.04× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,718.0 | 2,537.5 | 3.04× faster |
| Output reuse: take | 8 × 3, float64 | 1,030.5 | 338.7 | 3.04× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,450.9 | 805.3 | 3.04× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,046.0 | 671.5 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,643.8 | 1,195.7 | 3.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,066.7 | 29,866.7 | 3.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,732.0 | 4,502.0 | 3.05× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,961.4 | 970.2 | 3.05× faster |
| 3D vector negation | pre-existing rows | 276.6 | 90.6 | 3.05× faster |
| intp | scalar 3 | 223.0 | 73.0 | 3.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 14,035.5 | 4,586.7 | 3.06× faster |
| normalize | 1,024 elements | 1,997.2 | 652.6 | 3.06× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,481.5 | 15,823.5 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 29,700.0 | 3.07× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 907.7 | 295.7 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,066.7 | 29,666.7 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,100.0 | 29,633.3 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,060.0 | 670.0 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,579.7 | 1,163.7 | 3.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,699.2 | 877.3 | 3.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 208.0 | 3.08× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 326,675.5 | 106,070.0 | 3.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,336.0 | 1,406.5 | 3.08× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,975.4 | 964.9 | 3.08× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 33,100.0 | 10,733.3 | 3.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,494.5 | 13,779.5 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,750.8 | 4,455.5 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,741.8 | 4,452.0 | 3.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,382.8 | 1,419.7 | 3.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 13,190.5 | 4,272.3 | 3.09× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 633.2 | 205.1 | 3.09× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,990.0 | 644.5 | 3.09× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 426,066.7 | 137,966.7 | 3.09× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,007.0 | 971.9 | 3.09× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,714,280.0 | 876,940.0 | 3.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 640.2 | 206.6 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,402.8 | 1,098.0 | 3.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,408.5 | 13,681.5 | 3.10× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,763.5 | 9,922.0 | 3.10× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 95,780.0 | 30,880.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,869.5 | 602.7 | 3.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,673.0 | 105,638.5 | 3.10× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,114.0 | 1,003.5 | 3.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 647.7 | 208.6 | 3.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,366.8 | 106,175.3 | 3.11× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,150.9 | 1,012.3 | 3.11× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 817,380.0 | 262,560.0 | 3.11× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 98,460.0 | 31,600.0 | 3.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 605.5 | 194.3 | 3.12× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,241.7 | 398.2 | 3.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,355.5 | 434.5 | 3.12× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,131.6 | 1,003.5 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,015.0 | 325.0 | 3.12× faster |
| Arguments: array dtype | 512 × 3, int64 | 91,155.0 | 29,170.0 | 3.12× faster |
| int64 | scalar 3 | 221.3 | 70.8 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 719.5 | 230.1 | 3.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,259.5 | 106,243.5 | 3.13× faster |
| Arguments: searchsorted right | 8 elements | 674.5 | 215.5 | 3.13× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,463.5 | 787.0 | 3.13× faster |
| Arguments: diag offset | 512 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 641.0 | 204.7 | 3.13× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,100.0 | 7,687.5 | 3.13× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,678.0 | 107,351.0 | 3.14× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,112.5 | 7,687.5 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,363.3 | 4,578.9 | 3.14× faster |
| atleast 2d | 3 elements | 416.5 | 132.7 | 3.14× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,490.0 | 1,111.0 | 3.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,384.5 | 1,395.5 | 3.14× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,238.7 | 394.0 | 3.14× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,573,733.3 | 500,500.0 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,209.0 | 4,517.6 | 3.15× faster |
| diag | 3 elements | 828.2 | 263.0 | 3.15× faster |
| Output reuse: clip | 512 × 3, float64 | 2,332.5 | 740.5 | 3.15× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,305.3 | 1,049.1 | 3.15× faster |
| Output reuse: floor divide | 8 × 3, float64 | 647.0 | 205.3 | 3.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,400.0 | 23,600.0 | 3.15× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,648.0 | 1,474.3 | 3.15× faster |
| trace | 32 × 32 | 789.0 | 250.3 | 3.15× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 247,340.0 | 78,400.0 | 3.15× faster |
| trace | 1 × 3 | 777.8 | 246.2 | 3.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,434.0 | 1,403.5 | 3.16× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,413.0 | 1,395.8 | 3.16× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 831,033.3 | 262,766.7 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 579.6 | 183.2 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 581.0 | 183.4 | 3.17× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,060.0 | 650.0 | 3.17× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,214.0 | 698.5 | 3.17× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.0 | 1,780.0 | 3.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,183.7 | 1,003.0 | 3.17× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,616,033.3 | 508,900.0 | 3.18× faster |
| squeeze | 1 × 3 | 277.3 | 87.2 | 3.18× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 43,150.0 | 13,575.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 638.3 | 200.8 | 3.18× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 436,100.0 | 137,133.3 | 3.18× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 644.5 | 202.3 | 3.19× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,384.2 | 107,475.5 | 3.19× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 32,645.5 | 10,243.0 | 3.19× faster |
| integer operator.equal | 3 elements, int64 | 288.3 | 90.5 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 644.9 | 202.3 | 3.19× faster |
| integer operator.greater equal | 3 elements, int64 | 291.6 | 91.5 | 3.19× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,171.7 | 681.3 | 3.19× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,666.5 | 1,463.5 | 3.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.3 | 996.8 | 3.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 925.0 | 290.0 | 3.19× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,702.0 | 847.0 | 3.19× faster |
| integer operator.not equal | 3 elements, int64 | 288.3 | 90.3 | 3.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 465.5 | 145.8 | 3.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 634.0 | 198.4 | 3.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,430.0 | 760.0 | 3.20× faster |
| diagonal | 1 × 3 | 513.2 | 160.5 | 3.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,090.0 | 966.3 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 637.1 | 199.2 | 3.20× faster |
| Arguments: interp boundaries | 8 elements | 1,086.0 | 339.5 | 3.20× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 343,665.5 | 107,406.5 | 3.20× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| integer operator.less equal | 3 elements, int64 | 289.1 | 90.3 | 3.20× faster |
| random.rand | 3 elements | 434.0 | 135.5 | 3.20× faster |
| logical and: int64 / float scalar | 576 elements | 1,138.7 | 355.5 | 3.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,161.0 | 97,074.5 | 3.21× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 848,766.7 | 264,733.3 | 3.21× faster |
| Contour: flatnonzero sparse | 16,384 elements | 4,008.3 | 1,250.0 | 3.21× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,664.5 | 1,454.0 | 3.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,268.4 | 707.0 | 3.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 565.8 | 176.2 | 3.21× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,072.7 | 645.5 | 3.21× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,155.0 | 5,030.0 | 3.21× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 886,900.0 | 275,933.3 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 691.4 | 214.8 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,143.0 | 664.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,293.0 | 710.2 | 3.23× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,091.8 | 956.5 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 692.2 | 214.1 | 3.23× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 99,560.0 | 30,780.0 | 3.23× faster |
| unique: return counts | 512 elements | 7,735.0 | 2,390.0 | 3.24× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,310.0 | 1,640.0 | 3.24× faster |
| diagonal | 32 × 32 | 494.0 | 152.5 | 3.24× faster |
| fliplr | 3 elements | 321.0 | 99.0 | 3.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,400.0 | 740.0 | 3.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 647.7 | 199.6 | 3.24× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,185.5 | 981.2 | 3.25× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 442,866.7 | 136,400.0 | 3.25× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,489.5 | 766.7 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,059.5 | 2,171.5 | 3.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,520.0 | 1,390.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,181.3 | 670.3 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,646.9 | 4,193.8 | 3.25× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,519.0 | 63,454.5 | 3.25× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 344,303.5 | 105,743.8 | 3.26× faster |
| sort | 3 elements, non-monotonic | 649.7 | 199.5 | 3.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,705.0 | 830.0 | 3.26× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,007.7 | 1,228.7 | 3.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,841.0 | 6,696.0 | 3.26× faster |
| Arguments: fromiter count | 512 Python integers | 8,875.0 | 2,720.0 | 3.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,308.0 | 80,641.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,184.0 | 668.8 | 3.27× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 102,620.0 | 31,420.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,184.4 | 668.8 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,182.4 | 668.0 | 3.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,675.0 | 4,184.8 | 3.27× faster |
| Output reuse: less equal | 8 × 3, float64 | 402.0 | 123.0 | 3.27× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,193.7 | 976.8 | 3.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,031.0 | 81,300.8 | 3.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,650.0 | 4,170.0 | 3.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,389.5 | 729.8 | 3.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 316,946.5 | 96,798.5 | 3.27× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 98,220.0 | 29,980.0 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,185.9 | 667.2 | 3.28× faster |
| Output reuse: sum | 512 × 3, float64 | 4,113.7 | 1,255.5 | 3.28× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 47,263.0 | 14,410.0 | 3.28× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,347.7 | 1,020.3 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 402.3 | 122.5 | 3.28× faster |
| eye | 32 × 32 | 1,113.3 | 339.0 | 3.28× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,084.8 | 939.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,486.8 | 756.2 | 3.29× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,003.5 | 62,036.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 560.7 | 170.5 | 3.29× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,512.0 | 1,067.5 | 3.29× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,179.7 | 661.8 | 3.29× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,456.1 | 745.6 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,612.5 | 5,950.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,346.5 | 1,621.9 | 3.30× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,575.0 | 61,743.2 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,309.1 | 4,036.4 | 3.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,540.0 | 770.0 | 3.30× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,813.5 | 1,155.2 | 3.30× faster |
| arange | 3 elements | 320.6 | 97.1 | 3.30× faster |
| integer operator.greater | 3 elements, int64 | 300.9 | 91.1 | 3.30× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,464.5 | 4,976.0 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,366.8 | 1,621.9 | 3.31× faster |
| copy | 3 elements | 366.5 | 110.8 | 3.31× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,113.8 | 4,861.2 | 3.31× faster |
| Arguments: diag offset | 8 × 3, float64 | 733.7 | 221.3 | 3.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,581.5 | 80,317.5 | 3.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,577.3 | 80,288.2 | 3.32× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,969.2 | 4,508.2 | 3.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,589.5 | 779.7 | 3.32× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,253.7 | 678.5 | 3.32× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 468.5 | 141.0 | 3.32× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 207,181.7 | 62,291.5 | 3.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 461.5 | 138.8 | 3.33× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,710.0 | 1,115.0 | 3.33× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,203.7 | 962.7 | 3.33× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,760.0 | 1,430.0 | 3.33× faster |
| squared distance | 1,024 elements | 1,490.2 | 447.5 | 3.33× faster |
| flip | 3 elements | 390.5 | 117.2 | 3.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,933.3 | 25,200.0 | 3.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,092.5 | 928.3 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 569.1 | 170.8 | 3.33× faster |
| Output reuse: greater | 8 × 3, float64 | 403.5 | 121.0 | 3.33× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,790.7 | 80,601.2 | 3.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,347.8 | 1,002.2 | 3.34× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 78,533.3 | 23,500.0 | 3.34× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,533.3 | 23,500.0 | 3.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,433.3 | 23,466.7 | 3.34× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,218.2 | 663.6 | 3.34× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 78,366.7 | 23,433.3 | 3.34× faster |
| Output reuse: less | 8 × 3, float64 | 405.5 | 121.2 | 3.34× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,091.2 | 923.7 | 3.35× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,020.0 | 10,761.5 | 3.35× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 78,666.7 | 23,500.0 | 3.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.3 | 120.7 | 3.35× faster |
| integer operator.less | 3 elements, int64 | 301.8 | 90.1 | 3.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,174.7 | 947.3 | 3.35× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 139.3 | 3.35× faster |
| searchsorted | 3 elements | 670.5 | 199.7 | 3.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.8 | 121.7 | 3.36× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 465.0 | 138.5 | 3.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,282.5 | 2,169.0 | 3.36× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,119.2 | 928.5 | 3.36× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,028.5 | 1,198.5 | 3.36× faster |
| Output reuse: all | 512 × 3, float64 | 4,697.3 | 1,397.0 | 3.36× faster |
| vecdot | 3 elements | 508.8 | 151.2 | 3.36× faster |
| logical and: int64 / int scalar first | 576 elements | 1,209.7 | 359.5 | 3.37× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 95,180.0 | 28,260.0 | 3.37× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,435,400.0 | 1,018,640.0 | 3.37× faster |
| inner | 1,024 elements | 994.5 | 294.7 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 467.0 | 138.3 | 3.38× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,639.0 | 6,697.0 | 3.38× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,938.7 | 869.2 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 569.6 | 168.3 | 3.38× faster |
| squared length | 1,024 elements | 897.2 | 265.1 | 3.38× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,177.5 | 938.8 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,146.1 | 633.6 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,135.0 | 335.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,993.8 | 883.1 | 3.39× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,825.0 | 7,025.0 | 3.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,787.5 | 7,012.5 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,241.5 | 955.4 | 3.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,197.0 | 942.0 | 3.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,650.0 | 3.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,171.0 | 934.0 | 3.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,066.2 | 903.1 | 3.40× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,527.5 | 10,750.5 | 3.40× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 17,283.0 | 5,086.0 | 3.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,170.5 | 932.5 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 572.6 | 168.4 | 3.40× faster |
| logical and: int64 / int scalar | 576 elements | 1,215.8 | 357.5 | 3.40× faster |
| Array method: any | 3 elements | 787.7 | 231.5 | 3.40× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 584.9 | 171.9 | 3.40× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,381.5 | 993.5 | 3.40× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,116.5 | 5,903.5 | 3.41× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,170.3 | 930.0 | 3.41× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,820.0 | 1,120.0 | 3.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,930.9 | 4,084.4 | 3.41× faster |
| flatnonzero | 3 elements | 803.3 | 235.5 | 3.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,076.7 | 902.0 | 3.41× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,050.0 | 7,050.0 | 3.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,643.5 | 1,067.7 | 3.41× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,062.5 | 7,050.0 | 3.41× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 582.7 | 170.6 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 574.4 | 168.2 | 3.42× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,156.0 | 924.0 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 619.9 | 181.4 | 3.42× faster |
| flip | 1,024 elements | 400.0 | 117.0 | 3.42× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,732,766.7 | 506,800.0 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 710.5 | 207.8 | 3.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,622.5 | 1,059.0 | 3.42× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,430,940.0 | 1,002,160.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 588.2 | 171.8 | 3.42× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,224.6 | 940.0 | 3.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,098.5 | 903.1 | 3.43× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,286.5 | 1,540.5 | 3.43× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,479,080.0 | 1,012,900.0 | 3.43× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,204.7 | 930.5 | 3.44× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,860.0 | 830.0 | 3.45× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,303.7 | 958.7 | 3.45× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,012,739.0 | 293,837.2 | 3.45× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,550.0 | 7,112.5 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,095.2 | 895.8 | 3.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,163.6 | 3,518.2 | 3.46× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 356,720.0 | 103,160.0 | 3.46× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 123,333.3 | 35,633.3 | 3.46× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,806.0 | 1,965.5 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 594.7 | 171.6 | 3.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,300.0 | 7,012.5 | 3.47× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,350.0 | 7,025.0 | 3.47× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,118.5 | 899.5 | 3.47× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,655.5 | 477.2 | 3.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,959.5 | 5,464.0 | 3.47× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,550.0 | 7,075.0 | 3.47× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.0 | 898.3 | 3.47× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 209,360.0 | 60,320.0 | 3.47× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,054.5 | 3,472.7 | 3.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,642.7 | 473.2 | 3.47× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,245.5 | 3,527.3 | 3.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,250.0 | 1,800.0 | 3.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,004.0 | 5,472.5 | 3.47× faster |
| matmul | 1,024 elements | 928.0 | 267.0 | 3.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,081.8 | 3,472.7 | 3.48× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,090.9 | 3,472.7 | 3.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,108.6 | 605.5 | 3.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,209.3 | 3,792.2 | 3.48× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,980.5 | 1,142.7 | 3.48× faster |
| operator.matmul | 1,024 elements | 1,005.0 | 288.3 | 3.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,112.3 | 892.3 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 655.0 | 3.49× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,181.8 | 3,490.9 | 3.49× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 7,000.0 | 2,004.5 | 3.49× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 938,266.7 | 268,000.0 | 3.50× faster |
| Array method: sum | 3 elements | 411.2 | 117.3 | 3.50× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,443,260.0 | 981,520.0 | 3.51× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,300.8 | 55,949.0 | 3.51× faster |
| cumprod | 1,024 elements | 4,528.6 | 1,290.6 | 3.51× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,915.7 | 545.8 | 3.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,106.2 | 884.6 | 3.51× faster |
| Arguments: full like array fill | 8 × 3, float64 | 672.8 | 191.5 | 3.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,851.2 | 810.9 | 3.52× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,286.0 | 650.0 | 3.52× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,710.5 | 486.0 | 3.52× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,370.5 | 956.3 | 3.52× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 584.3 | 165.8 | 3.52× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,374.0 | 957.0 | 3.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 3,600.0 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 596.5 | 169.1 | 3.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,565.0 | 1,010.0 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 316,690.0 | 89,652.8 | 3.53× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,795.8 | 508.3 | 3.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,158.5 | 893.8 | 3.53× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,298.7 | 54,059.0 | 3.54× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,800.0 | 508.3 | 3.54× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,015.7 | 569.0 | 3.54× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 456.0 | 128.7 | 3.54× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.2 | 876.7 | 3.55× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,976.0 | 5,913.0 | 3.55× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.2 | 876.0 | 3.55× faster |
| dot | 1,024 elements | 975.7 | 274.6 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 611.8 | 172.2 | 3.55× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,955,800.0 | 550,360.0 | 3.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| eye | 2 × 2 | 807.3 | 227.0 | 3.56× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,900.7 | 4,751.5 | 3.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 903.5 | 253.9 | 3.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 927.0 | 260.2 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 598.6 | 167.9 | 3.57× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,691.0 | 8,324.5 | 3.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,054.3 | 575.8 | 3.57× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,107.8 | 590.2 | 3.57× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector addition | existing row, tuple as left operand | 475.9 | 133.1 | 3.57× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,045.0 | 572.0 | 3.58× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,158.0 | 603.0 | 3.58× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,070.0 | 578.0 | 3.58× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,032.0 | 567.0 | 3.58× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,849.5 | 516.0 | 3.58× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,683.7 | 54,593.5 | 3.58× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,131.3 | 594.5 | 3.58× faster |
| array equiv | 3 elements | 1,130.0 | 314.8 | 3.59× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,007.5 | 837.5 | 3.59× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,196.8 | 889.7 | 3.59× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,188.0 | 886.7 | 3.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,231.0 | 2,010.0 | 3.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,110.9 | 586.7 | 3.60× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.0 | 887.0 | 3.60× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,352.7 | 931.5 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 932.7 | 3.60× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,816.7 | 504.2 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 920.7 | 255.5 | 3.60× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,166.0 | 601.0 | 3.60× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,151.5 | 1,984.0 | 3.60× faster |
| 3D vector subtraction | existing row, tuple as left operand | 495.7 | 137.5 | 3.61× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,179.0 | 604.0 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,105.1 | 583.2 | 3.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,600.0 | 3.61× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,936.5 | 536.3 | 3.61× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 115,582.3 | 32,005.8 | 3.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,200.0 | 3.62× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,407.2 | 53,397.7 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,001.6 | 552.3 | 3.62× faster |
| ptp | 3 elements | 1,640.7 | 452.8 | 3.62× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.8 | 134.6 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,404.7 | 939.3 | 3.62× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,070.0 | 571.0 | 3.63× faster |
| 2D vector subtraction | existing row, tuple as left operand | 490.0 | 135.1 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,599.7 | 992.2 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.9 | 788.3 | 3.63× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,097.0 | 577.5 | 3.63× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,994.8 | 549.3 | 3.63× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,137.5 | 863.8 | 3.63× faster |
| array equal | 3 elements | 965.5 | 265.5 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.5 | 789.1 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,594.5 | 987.0 | 3.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 926.2 | 253.9 | 3.65× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,276.5 | 623.7 | 3.65× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,025.8 | 555.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,011.3 | 824.2 | 3.65× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,240.0 | 2,526.8 | 3.66× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,227.5 | 1,975.0 | 3.66× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,115.8 | 851.3 | 3.66× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 192,280.0 | 52,520.0 | 3.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 912.5 | 249.2 | 3.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 929.3 | 253.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,600.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,440.8 | 938.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,743.4 | 4,017.2 | 3.67× faster |
| clip | 1,024 elements | 2,076.1 | 565.5 | 3.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,525.3 | 687.5 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,033.2 | 553.1 | 3.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,866.0 | 779.7 | 3.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,030.5 | 4,361.0 | 3.68× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,808.0 | 2,396.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 457.8 | 124.4 | 3.68× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 94,220.0 | 25,600.0 | 3.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,838.8 | 1,042.0 | 3.68× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,950.0 | 800.0 | 3.69× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 93,300.0 | 25,300.0 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 487.4 | 132.0 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,880.5 | 779.7 | 3.69× faster |
| coplanar: integer points | 10,000 elements | 69,161.7 | 18,709.2 | 3.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,100.0 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,629.5 | 979.0 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,643.3 | 982.5 | 3.71× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,854.2 | 500.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,332.8 | 628.1 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,102.7 | 566.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,475.7 | 934.2 | 3.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 1,800.0 | 3.72× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 93,466.7 | 25,100.0 | 3.72× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,156.3 | 310.0 | 3.73× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 201,220.0 | 53,900.0 | 3.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,850.0 | 1,030.0 | 3.74× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,423,020.0 | 915,640.0 | 3.74× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,022.5 | 541.0 | 3.74× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,720.5 | 994.5 | 3.74× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,097.7 | 560.2 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,138.7 | 570.7 | 3.75× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,423,100.0 | 645,300.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 477.9 | 127.3 | 3.76× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,748.5 | 998.0 | 3.76× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 482.1 | 128.1 | 3.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,938.3 | 1,046.2 | 3.76× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,879.0 | 1,030.0 | 3.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 7,105.5 | 1,886.5 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 467.3 | 124.0 | 3.77× faster |
| Array method: all | 1,024 elements | 1,193.0 | 316.4 | 3.77× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,647.0 | 1,762.5 | 3.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,763.5 | 53,979.5 | 3.77× faster |
| 2D vector cross product | pre-existing rows | 354.6 | 93.9 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 403.9 | 106.9 | 3.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,632.0 | 960.7 | 3.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,100.0 | 3.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,822.0 | 1,008.2 | 3.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,100.0 | 3.79× faster |
| Output reuse: mean | 512 × 3, float64 | 5,418.3 | 1,427.8 | 3.79× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 190,880.0 | 50,180.0 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,225.4 | 584.8 | 3.81× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,402.0 | 1,682.0 | 3.81× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,459,960.0 | 909,020.0 | 3.81× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,890.5 | 1,022.0 | 3.81× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,907,966.7 | 500,933.3 | 3.81× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,914.3 | 502.2 | 3.81× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 95,966.7 | 25,166.7 | 3.81× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,881.0 | 31,687.8 | 3.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,633.5 | 952.2 | 3.82× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 25,570.0 | 6,699.5 | 3.82× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,285.3 | 598.2 | 3.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,068.0 | 52,898.2 | 3.82× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,126.0 | 555.5 | 3.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,747.7 | 53,180.5 | 3.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,561.0 | 1,973.5 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| diff | 1,024 elements | 1,736.0 | 452.7 | 3.83× faster |
| 2D vector addition | existing row, tuple as right operand | 471.1 | 122.8 | 3.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 316,098.5 | 82,398.0 | 3.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,969.2 | 773.8 | 3.84× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,987.8 | 517.5 | 3.84× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,075.0 | 540.0 | 3.84× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,848.0 | 1,001.0 | 3.84× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,296.2 | 52,334.0 | 3.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,970.8 | 772.3 | 3.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,599.0 | 415.5 | 3.85× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,880.0 | 1,008.0 | 3.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,961.5 | 769.2 | 3.85× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,042.5 | 1,050.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 474.2 | 123.1 | 3.85× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,914.5 | 497.0 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 503.3 | 130.6 | 3.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 620.0 | 3.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,610.0 | 47,877.0 | 3.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,966.2 | 769.2 | 3.86× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,071.0 | 537.0 | 3.86× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,930.0 | 500.0 | 3.86× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,873.0 | 485.0 | 3.86× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,792.0 | 464.0 | 3.86× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,214.0 | 573.0 | 3.86× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,150.7 | 297.5 | 3.87× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,843.3 | 993.3 | 3.87× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,029.8 | 31,249.5 | 3.87× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,200.0 | 568.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 323.5 | 3.88× faster |
| 3D vector addition | existing row, tuple as right operand | 491.1 | 126.5 | 3.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 317,917.7 | 81,889.0 | 3.88× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,206.0 | 568.0 | 3.88× faster |
| rollaxis | 16 × 64 | 549.0 | 141.2 | 3.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,991.0 | 512.2 | 3.89× faster |
| rollaxis | 1 × 3 | 546.3 | 140.5 | 3.89× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,073.5 | 533.0 | 3.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,401.2 | 3,958.6 | 3.89× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,203.0 | 566.0 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,108.6 | 540.2 | 3.90× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,894.0 | 485.0 | 3.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,998.5 | 511.5 | 3.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,106.0 | 539.0 | 3.91× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,118.0 | 542.0 | 3.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,611.0 | 1,691.0 | 3.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,951.6 | 1,521.9 | 3.91× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 186,073.8 | 47,523.3 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 26,276.0 | 6,704.0 | 3.92× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,594.0 | 1,681.5 | 3.92× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,216.0 | 565.0 | 3.92× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,504.5 | 638.5 | 3.92× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,237.0 | 570.0 | 3.92× faster |
| interp | 3 elements | 719.3 | 183.3 | 3.92× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,234.0 | 569.0 | 3.93× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,238.0 | 570.0 | 3.93× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,240.0 | 570.0 | 3.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,250.0 | 6,420.0 | 3.93× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,896.0 | 482.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,235.9 | 568.4 | 3.93× faster |
| interp.unordered | 3 elements | 725.0 | 184.3 | 3.93× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 120,500.0 | 30,620.0 | 3.94× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,219.3 | 30,526.5 | 3.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,253.0 | 572.0 | 3.94× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,008.0 | 509.5 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,261.0 | 573.0 | 3.95× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 99,166.7 | 25,100.0 | 3.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,514.3 | 2,152.4 | 3.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 8,319.0 | 2,100.0 | 3.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,701.2 | 429.0 | 3.97× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,864.0 | 470.0 | 3.97× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,084.5 | 30,278.5 | 3.97× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,705.3 | 429.8 | 3.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,861.9 | 1,981.0 | 3.97× faster |
| 3D vector addition | existing row, tuple as left operand | 518.6 | 130.5 | 3.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,552.7 | 46,178.2 | 3.97× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,501.8 | 45,844.7 | 3.98× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 8,400.0 | 2,109.5 | 3.98× faster |
| identity | 32 × 32 | 1,459.5 | 366.5 | 3.98× faster |
| distance | 1,024 elements | 1,903.2 | 477.6 | 3.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,470.0 | 6,390.0 | 3.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,619.0 | 2,161.9 | 3.99× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,217.0 | 556.0 | 3.99× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 8,376.2 | 2,100.0 | 3.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,871.4 | 1,971.4 | 3.99× faster |
| take | 3 elements | 648.0 | 162.2 | 3.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 125,538.7 | 31,415.2 | 4.00× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,316.5 | 579.2 | 4.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,847.2 | 962.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 250.0 | 4.00× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,879.5 | 30,453.8 | 4.00× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,042.9 | 2,009.5 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,225.0 | 555.5 | 4.01× faster |
| stack | 1,024 elements | 2,023.8 | 504.8 | 4.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,756.8 | 47,274.3 | 4.01× faster |
| nonzero | 1,024 elements | 2,982.8 | 743.0 | 4.01× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,004.5 | 30,379.2 | 4.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,040.5 | 47,815.2 | 4.02× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,835.5 | 30,068.0 | 4.02× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,358,660.0 | 835,320.0 | 4.02× faster |
| unique: return index | 512 elements | 13,510.0 | 3,360.0 | 4.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 109,160.0 | 27,140.0 | 4.02× faster |
| ix | 1,024 elements | 1,606.4 | 398.6 | 4.03× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,816.0 | 449.0 | 4.04× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,752.5 | 83,186.5 | 4.05× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,771.0 | 1,672.5 | 4.05× faster |
| broadcast arrays | 3 elements | 969.0 | 239.0 | 4.05× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,232.2 | 47,161.0 | 4.05× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,314,620.0 | 324,040.0 | 4.06× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,916.0 | 471.0 | 4.07× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 134,115.5 | 32,965.7 | 4.07× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,800.0 | 4,862.5 | 4.07× faster |
| Arguments: full dtype | 8 × 3, int64 | 694.5 | 170.5 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,525.0 | 4,787.5 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,612.5 | 4,800.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 517.9 | 126.7 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 570.0 | 4.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,385.5 | 46,798.7 | 4.09× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 330.0 | 4.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,537.5 | 4,775.0 | 4.09× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,799.5 | 927.2 | 4.10× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,833.7 | 935.0 | 4.10× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,718.8 | 418.7 | 4.10× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,103.5 | 1,242.1 | 4.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,837.5 | 4,825.0 | 4.11× faster |
| hstack | 1,024 elements | 1,597.0 | 388.1 | 4.12× faster |
| broadcast arrays | 1,024 elements | 981.2 | 238.2 | 4.12× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,060.0 | 500.0 | 4.12× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,625.0 | 4,762.5 | 4.12× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,035.0 | 493.5 | 4.12× faster |
| unique: return index | 8 elements | 3,020.0 | 730.0 | 4.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,840.0 | 926.7 | 4.14× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,915.0 | 462.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,725.0 | 1,380.0 | 4.15× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,210,060.0 | 773,760.0 | 4.15× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,832.3 | 923.5 | 4.15× faster |
| Arguments: index range | 512 × 3, float64 | 18,760.0 | 4,520.0 | 4.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,525.0 | 6,390.0 | 4.15× faster |
| isneginf | 1,024 elements | 1,346.0 | 324.2 | 4.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,420.0 | 3,470.0 | 4.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 589.3 | 141.8 | 4.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,825.0 | 4,762.5 | 4.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 570.0 | 4.18× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,307.2 | 43,083.7 | 4.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 2,700.0 | 4.19× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,770.0 | 3,290.0 | 4.19× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 167,376.2 | 39,974.5 | 4.19× faster |
| argsort | 3 elements, non-monotonic | 815.0 | 194.5 | 4.19× faster |
| Array protocol: repr | 1,024 int64 elements | 16,335.0 | 3,897.1 | 4.19× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,500,960.0 | 835,120.0 | 4.19× faster |
| ix | 3 elements | 1,576.9 | 376.1 | 4.19× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 610,260.0 | 145,440.0 | 4.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,890.0 | 6,400.0 | 4.20× faster |
| Output reuse: std | 512 × 3, float64 | 14,092.7 | 3,352.5 | 4.20× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,340.0 | 45,500.0 | 4.21× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 530,221.5 | 125,776.5 | 4.22× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,425.8 | 812.5 | 4.22× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,472.3 | 586.3 | 4.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,112.3 | 1,212.3 | 4.22× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,075.0 | 6,420.0 | 4.22× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,709.0 | 405.0 | 4.22× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,473.0 | 586.0 | 4.22× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,360.0 | 45,340.0 | 4.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 2,700.0 | 4.22× faster |
| argmax | 3 elements | 726.0 | 171.7 | 4.23× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,666.7 | 13,400.0 | 4.23× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,591.5 | 848.5 | 4.23× faster |
| Output reuse: var | 512 × 3, float64 | 13,524.5 | 3,191.0 | 4.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,140.0 | 6,400.0 | 4.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,204.0 | 42,724.0 | 4.24× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,293.8 | 47,925.8 | 4.24× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,654,620.0 | 861,540.0 | 4.24× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,733.3 | 13,366.7 | 4.24× faster |
| argmin | 3 elements | 725.0 | 170.7 | 4.25× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,194.2 | 42,672.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,305.0 | 1,013.8 | 4.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 13,366.7 | 4.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,933.3 | 13,400.0 | 4.25× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,380.0 | 7,620.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,275.0 | 6,410.0 | 4.26× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,273.7 | 1,238.6 | 4.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,311.7 | 308.0 | 4.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,194.0 | 47,433.2 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 510.0 | 4.26× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 201,960.0 | 47,340.0 | 4.27× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,737.0 | 1,344.0 | 4.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 13,266.7 | 4.27× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,179,360.0 | 744,460.0 | 4.27× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,619.0 | 379.0 | 4.27× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,754.4 | 410.5 | 4.27× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 13,233.3 | 4.27× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,895.0 | 4,181.0 | 4.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 13,233.3 | 4.28× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,232.8 | 47,413.2 | 4.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 57,166.7 | 13,333.3 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 520.0 | 4.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,015.7 | 47,565.5 | 4.29× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,691.5 | 1,791.5 | 4.29× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,610.0 | 375.0 | 4.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,292.7 | 42,220.2 | 4.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,479.0 | 343.3 | 4.31× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,180,000.0 | 273,540.0 | 4.31× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,289.5 | 1,224.6 | 4.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 2,700.0 | 4.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,177.7 | 271.3 | 4.34× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,780.7 | 43,930.8 | 4.34× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,617,520.0 | 371,860.0 | 4.35× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,283,100.0 | 294,160.0 | 4.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,655.5 | 41,154.5 | 4.37× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 193,120.0 | 44,220.0 | 4.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,517.5 | 43,573.5 | 4.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,792.2 | 46,145.0 | 4.37× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,735.0 | 47,260.2 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,750.0 | 400.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 194,388.2 | 44,399.5 | 4.38× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,016.3 | 2,510.7 | 4.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,265.0 | 3,250.0 | 4.39× faster |
| full like | 3 elements | 771.5 | 175.8 | 4.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 230.0 | 4.39× faster |
| diff | 3 elements | 1,404.2 | 319.3 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,704.0 | 43,765.7 | 4.40× faster |
| Arguments: std correction | 512 × 3, float64 | 14,355.0 | 3,260.0 | 4.40× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,021.1 | 1,138.6 | 4.41× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,752.6 | 1,077.2 | 4.41× faster |
| dot | 3 elements | 415.0 | 94.0 | 4.42× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,304.5 | 521.7 | 4.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,921.5 | 661.3 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: var correction | 512 × 3, float64 | 13,690.0 | 3,090.0 | 4.43× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 597,780.0 | 134,900.0 | 4.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,898.8 | 653.9 | 4.43× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,375.0 | 310.0 | 4.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,737.5 | 5,350.0 | 4.44× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,921.1 | 1,108.8 | 4.44× faster |
| around | 3 elements | 683.8 | 154.0 | 4.44× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,993,260.0 | 448,900.0 | 4.44× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,061.5 | 5,868.0 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,471.8 | 41,071.3 | 4.44× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,191.2 | 1,168.4 | 4.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,728.1 | 1,063.2 | 4.45× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,751.7 | 45,361.0 | 4.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,135.0 | 480.0 | 4.45× faster |
| Arguments: full like dtype | 8 × 3, int64 | 878.5 | 197.5 | 4.45× faster |
| inner | 3 elements | 546.8 | 122.7 | 4.45× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,837.5 | 5,350.0 | 4.46× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,194.7 | 1,164.9 | 4.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,590.0 | 6,410.0 | 4.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,760.0 | 3,080.0 | 4.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,589.2 | 42,193.7 | 4.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,735.5 | 42,449.0 | 4.47× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,153.5 | 40,733.5 | 4.47× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,772.2 | 25,439.0 | 4.47× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,189.7 | 266.0 | 4.47× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,475.7 | 42,127.7 | 4.47× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,870.2 | 1,087.7 | 4.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,857.8 | 42,178.3 | 4.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,936.0 | 42,195.5 | 4.48× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,493.0 | 40,307.8 | 4.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,346.7 | 45,165.0 | 4.48× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,368.4 | 1,198.2 | 4.48× faster |
| 2D vector dot product | pre-existing rows | 414.0 | 92.4 | 4.48× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,451.5 | 6,123.2 | 4.48× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,725.0 | 5,287.5 | 4.49× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,322.8 | 1,186.0 | 4.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,482.0 | 45,099.5 | 4.49× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,740.2 | 46,043.3 | 4.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,798.2 | 1,068.4 | 4.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,052.6 | 1,124.6 | 4.49× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,263.7 | 42,101.5 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,983.8 | 42,221.7 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 500.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 402,660.0 | 89,420.0 | 4.50× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,977.2 | 1,105.3 | 4.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,700.0 | 5,262.5 | 4.50× faster |
| Array method: all | 3 elements | 709.5 | 157.5 | 4.50× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,186.7 | 45,311.0 | 4.51× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,518.8 | 45,118.0 | 4.51× faster |
| identity | 2 × 2 | 1,142.7 | 253.2 | 4.51× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,035.1 | 1,115.8 | 4.51× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,250.0 | 720.0 | 4.51× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,272.7 | 45,030.0 | 4.51× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,966.5 | 42,301.5 | 4.51× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,324.0 | 24,880.7 | 4.51× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,612.5 | 5,225.0 | 4.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,296.8 | 45,191.7 | 4.52× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,782.5 | 1,057.9 | 4.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,260.0 | 22,560.0 | 4.53× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,637.5 | 5,212.5 | 4.53× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,550.0 | 5,187.5 | 4.54× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 220.0 | 4.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,783.6 | 612.1 | 4.55× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,593.3 | 24,738.7 | 4.55× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,147.4 | 1,129.8 | 4.56× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,154.5 | 4,418.5 | 4.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,721.0 | 39,356.5 | 4.57× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,672.0 | 366.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 861.5 | 188.0 | 4.58× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,621.2 | 39,117.2 | 4.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,642.7 | 357.5 | 4.60× faster |
| flatnonzero | 1,024 elements | 3,527.5 | 767.3 | 4.60× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,683.0 | 366.0 | 4.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,858.2 | 24,529.0 | 4.60× faster |
| Output reuse: stack | 512 × 3, float64 | 4,537.5 | 985.7 | 4.60× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 582,430.0 | 126,420.8 | 4.61× faster |
| full | 3 elements | 590.0 | 128.0 | 4.61× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,316.5 | 285.6 | 4.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,480.0 | 39,126.7 | 4.61× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 650.0 | 4.62× faster |
| broadcast shapes | 1,024 elements | 999.3 | 216.5 | 4.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,500.0 | 2,700.0 | 4.63× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,353.5 | 939.0 | 4.64× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,032.7 | 38,809.8 | 4.64× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,356.5 | 938.5 | 4.64× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,375.1 | 295.9 | 4.65× faster |
| mean: empty rows | 576 elements | 4,250.5 | 914.0 | 4.65× faster |
| 3D vector dot product | pre-existing rows | 416.3 | 89.3 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 891.8 | 190.7 | 4.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,757.4 | 589.1 | 4.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,819.3 | 38,549.3 | 4.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,241.8 | 24,100.2 | 4.70× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,138,360.0 | 667,880.0 | 4.70× faster |
| meshgrid | two 32-element vectors | 7,711.3 | 1,640.0 | 4.70× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,395.0 | 2,206.5 | 4.71× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,450.0 | 944.0 | 4.71× faster |
| round | 3 elements | 619.3 | 131.3 | 4.72× faster |
| integer operator.matmul | 3 elements, int64 | 502.6 | 106.4 | 4.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,239.2 | 262.2 | 4.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,153,640.0 | 667,000.0 | 4.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,607.5 | 339.7 | 4.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,992.2 | 38,023.0 | 4.73× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 1,249,366.7 | 263,633.3 | 4.74× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,426.0 | 37,816.7 | 4.74× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,054.0 | 2,109.8 | 4.77× faster |
| Arguments: ones dtype | 8 × 3, int64 | 656.8 | 137.7 | 4.77× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,731,500.0 | 782,560.0 | 4.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,750.0 | 23,622.5 | 4.77× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,080,140.0 | 853,500.0 | 4.78× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,076.8 | 2,106.5 | 4.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,131.2 | 653.1 | 4.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,490.0 | 23,644.5 | 4.80× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,565.5 | 23,862.8 | 4.80× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,825.0 | 380.0 | 4.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.5 | 567.2 | 4.81× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,202.5 | 3,778.0 | 4.82× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,568.0 | 948.0 | 4.82× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,824.5 | 37,682.3 | 4.83× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 117,767.5 | 24,382.2 | 4.83× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 36,620.0 | 7,580.0 | 4.83× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,041.0 | 21,525.5 | 4.83× faster |
| broadcast shapes | 3 elements | 967.8 | 199.7 | 4.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.3 | 560.2 | 4.86× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 1,356,100.0 | 279,166.7 | 4.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 933.2 | 192.0 | 4.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,642.2 | 337.5 | 4.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 992.7 | 204.0 | 4.87× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,500.0 | 3,800.0 | 4.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,950.0 | 400.0 | 4.87× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,431,220.0 | 908,100.0 | 4.88× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,907.0 | 1,005.3 | 4.88× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,625.5 | 945.0 | 4.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,497.8 | 714.2 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 500.0 | 4.90× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 220.0 | 4.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,576.2 | 1,542.9 | 4.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 360.0 | 4.92× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 320,866.7 | 65,200.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,576.2 | 1,538.1 | 4.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,581.0 | 1,538.1 | 4.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,321.8 | 268.0 | 4.93× faster |
| degrees | 1,024 elements | 1,226.8 | 248.4 | 4.94× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,585.7 | 1,533.3 | 4.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,891.8 | 584.4 | 4.95× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,952.6 | 1,000.0 | 4.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 2,500.0 | 4.96× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,709.5 | 949.5 | 4.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 2,500.0 | 4.96× faster |
| rad2deg | 1,024 elements | 1,227.6 | 247.3 | 4.96× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,905.3 | 987.7 | 4.97× faster |
| radians | 1,024 elements | 1,223.8 | 246.4 | 4.97× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,724.5 | 749.3 | 4.97× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 105,087.5 | 21,137.7 | 4.97× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,980.7 | 1,001.8 | 4.97× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 984,539.7 | 197,920.0 | 4.97× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,360.0 | 2,080.0 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,495.7 | 701.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 400.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 400.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 400.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,650.0 | 330.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| deg2rad | 1,024 elements | 1,228.0 | 245.3 | 5.01× faster |
| stack | 3 elements | 1,433.7 | 285.9 | 5.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,601.7 | 715.7 | 5.03× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 20,675.0 | 4,102.5 | 5.04× faster |
| outer | 1,024 elements | 6,992.2 | 1,386.8 | 5.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,881.5 | 571.0 | 5.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,333.3 | 263.7 | 5.05× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,986.0 | 980.7 | 5.08× faster |
| integer true divide | 3 elements, int64 | 578.8 | 113.8 | 5.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,473,040.0 | 878,180.0 | 5.09× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,660.0 | 2,680.0 | 5.10× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,350.0 | 2,030.0 | 5.10× faster |
| integer divide | 3 elements, int64 | 583.3 | 113.9 | 5.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 400.0 | 5.12× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,524.6 | 1,075.4 | 5.14× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,000.0 | 1,360.0 | 5.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,777.8 | 345.3 | 5.15× faster |
| operator.matmul | 3 elements | 548.0 | 106.2 | 5.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 2,500.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,853.2 | 357.7 | 5.18× faster |
| hstack | 3 elements | 1,036.4 | 200.0 | 5.18× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,043.9 | 971.9 | 5.19× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 15,614.5 | 3,008.0 | 5.19× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,591.5 | 306.5 | 5.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,975.0 | 380.0 | 5.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 2,500.0 | 5.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,750.9 | 1,103.5 | 5.21× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,170,760.0 | 224,500.0 | 5.21× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,384.0 | 837.5 | 5.23× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,538.0 | 675.7 | 5.24× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,394.5 | 837.5 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,728.5 | 710.0 | 5.25× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,763.0 | 335.5 | 5.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,749.0 | 713.3 | 5.26× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,970.8 | 755.0 | 5.26× faster |
| isposinf | 1,024 elements | 1,690.0 | 320.8 | 5.27× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,959.0 | 371.5 | 5.27× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 274,535.7 | 51,842.0 | 5.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 395,640.0 | 74,480.0 | 5.31× faster |
| matmul | 3 elements | 496.9 | 93.2 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 15,160.0 | 2,840.0 | 5.34× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,409,700.0 | 450,660.0 | 5.35× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,220.0 | 786.5 | 5.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,935.0 | 360.0 | 5.37× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,880,880.0 | 906,520.0 | 5.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,959.8 | 735.2 | 5.39× faster |
| Arguments: isclose atol | 512 × 3, float64 | 12,040.0 | 2,235.0 | 5.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 360.0 | 5.39× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,462.5 | 5,275.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 12,050.0 | 2,230.0 | 5.40× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,375.0 | 5,250.0 | 5.40× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 186,060.0 | 34,380.0 | 5.41× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 194,600.0 | 35,920.0 | 5.42× faster |
| array | 1,024 elements | 22,140.5 | 4,082.4 | 5.42× faster |
| sum | 1,024 elements | 1,178.0 | 215.6 | 5.46× faster |
| Output reuse: amin | 512 × 3, float64 | 9,348.5 | 1,708.0 | 5.47× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 281,794.7 | 51,440.3 | 5.48× faster |
| Output reuse: amax | 512 × 3, float64 | 9,367.0 | 1,708.5 | 5.48× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 813,060.0 | 148,280.0 | 5.48× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 410,440.0 | 74,840.0 | 5.48× faster |
| moveaxis | 16 × 64 | 1,781.8 | 324.5 | 5.49× faster |
| Array method: any | 1,024 elements | 1,269.2 | 231.0 | 5.49× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| all | 1,024 elements | 1,675.9 | 304.6 | 5.50× faster |
| Arguments: unique options | 512 elements | 21,080.0 | 3,830.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,109.5 | 1,291.5 | 5.50× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,127,340.0 | 204,500.0 | 5.51× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 40,116.8 | 7,212.0 | 5.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,738.3 | 312.5 | 5.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 1,850.0 | 5.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,639.3 | 294.0 | 5.58× faster |
| moveaxis | 1 × 3 | 1,791.3 | 321.3 | 5.58× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 30,340.5 | 5,433.5 | 5.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,639.2 | 293.5 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| Array method: mean | 1,024 elements | 1,708.0 | 305.0 | 5.60× faster |
| clip | 3 elements | 1,306.7 | 233.2 | 5.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,023.8 | 717.5 | 5.61× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,777,166.7 | 495,166.7 | 5.61× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,972.3 | 529.2 | 5.62× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 441,860.0 | 78,640.0 | 5.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,778.5 | 316.0 | 5.63× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,782.2 | 670.7 | 5.64× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,430.0 | 2,380.0 | 5.64× faster |
| indices | 32 × 32 | 2,661.3 | 471.5 | 5.64× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,440.0 | 2,380.0 | 5.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,969.2 | 524.6 | 5.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,773.0 | 312.5 | 5.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,125.0 | 3,362.5 | 5.69× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 165.0 | 5.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,162.5 | 3,362.5 | 5.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| zeros like | 1,024 elements | 920.2 | 161.3 | 5.70× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,863.8 | 676.0 | 5.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 1,800.0 | 5.72× faster |
| 3D vector squared length | pre-existing rows | 462.8 | 80.8 | 5.73× faster |
| argwhere | 1,024 elements | 4,096.5 | 715.4 | 5.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 2,200.0 | 5.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,840.0 | 669.3 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,162.5 | 3,337.5 | 5.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,212.5 | 3,337.5 | 5.76× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,330.0 | 230.0 | 5.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 1,850.0 | 5.78× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 140.0 | 5.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,450.0 | 250.0 | 5.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,516.5 | 260.3 | 5.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 317.0 | 5.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 310.0 | 5.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 310.0 | 5.84× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 1,083,580.0 | 185,500.0 | 5.84× faster |
| linspace: dtype=int64 | 512 samples | 4,330.0 | 740.0 | 5.85× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,473.3 | 763.5 | 5.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,539.8 | 262.5 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,735.0 | 3,700.0 | 5.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,006,760.0 | 341,040.0 | 5.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,950.0 | 2,200.0 | 5.89× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 776,350.3 | 131,819.8 | 5.89× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 298,969.8 | 50,535.8 | 5.92× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 280,473.3 | 47,271.7 | 5.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 886.0 | 149.0 | 5.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,247.5 | 713.7 | 5.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,881.5 | 316.0 | 5.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,335.5 | 223.8 | 5.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,550.0 | 2,100.0 | 5.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,264.3 | 211.0 | 5.99× faster |
| 2D vector squared length | pre-existing rows | 458.6 | 76.5 | 6.00× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,709,440.0 | 618,340.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 1,800.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,978,633.3 | 495,700.0 | 6.01× faster |
| squared length | 3 elements | 461.5 | 76.8 | 6.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,300.0 | 9,366.7 | 6.01× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 762,275.5 | 126,815.7 | 6.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,263.0 | 210.0 | 6.01× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 2,981,300.0 | 495,066.7 | 6.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,280.0 | 710.5 | 6.02× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,010.0 | 333.5 | 6.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,332.0 | 221.0 | 6.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 59,300.0 | 9,800.0 | 6.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,300.0 | 9,300.0 | 6.05× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,887.5 | 2,783.5 | 6.07× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,615.0 | 595.0 | 6.08× faster |
| Arguments: split axis | 512 × 3, float64 | 3,950.0 | 650.0 | 6.08× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,593,360.0 | 918,800.0 | 6.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,586,100.0 | 753,340.0 | 6.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 2,100.0 | 6.10× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,979,640.0 | 324,360.0 | 6.10× faster |
| broadcast to | 1,024 elements | 1,790.0 | 293.2 | 6.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 59,233.3 | 9,700.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,873,120.0 | 469,940.0 | 6.11× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,690,940.0 | 603,580.0 | 6.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 1,600.0 | 6.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 300.0 | 6.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 165,084.3 | 26,736.5 | 6.17× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,188.0 | 678.0 | 6.18× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,414.3 | 714.3 | 6.18× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 760.0 | 6.18× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,564,660.0 | 896,880.0 | 6.20× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 140.0 | 6.21× faster |
| Output reuse: amin | 8 × 3, float64 | 1,349.3 | 217.0 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,353.1 | 217.6 | 6.22× faster |
| expand dims | 1,024 elements | 1,082.5 | 174.0 | 6.22× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,273.0 | 685.7 | 6.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,510.9 | 402.3 | 6.24× faster |
| split | 1,024 elements | 4,805.8 | 769.3 | 6.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 1,600.0 | 6.25× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,404.8 | 704.8 | 6.25× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 817,974.2 | 130,480.0 | 6.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 1,600.0 | 6.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,465.0 | 710.8 | 6.28× faster |
| integer operator.true divide | 3 elements, int64 | 647.2 | 102.9 | 6.29× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,180.0 | 4,955.0 | 6.29× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,978.0 | 791.0 | 6.29× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 306,755.0 | 48,737.7 | 6.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,480.0 | 870.0 | 6.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 330.0 | 6.30× faster |
| tile | 1,024 elements | 2,504.3 | 397.3 | 6.30× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,973.5 | 787.5 | 6.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,000.0 | 950.0 | 6.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,442.6 | 227.7 | 6.33× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 849.2 | 133.7 | 6.35× faster |
| Arguments: split axis | 8 × 3, float64 | 3,943.0 | 620.7 | 6.35× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,540.0 | 870.0 | 6.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,675.0 | 4,970.0 | 6.37× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,564.0 | 402.3 | 6.37× faster |
| broadcast to | 3 elements | 1,816.2 | 284.7 | 6.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 125.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,458.7 | 695.0 | 6.42× faster |
| expand dims | 3 elements | 1,073.3 | 167.3 | 6.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,210.9 | 344.1 | 6.42× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,135.5 | 487.8 | 6.43× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 269,300.0 | 41,807.8 | 6.44× faster |
| integer divide | 1,024 elements, int64 | 1,754.2 | 272.3 | 6.44× faster |
| array split | 1,024 elements | 4,413.0 | 683.7 | 6.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,343.0 | 207.8 | 6.46× faster |
| integer true divide | 1,024 elements, int64 | 1,752.4 | 270.5 | 6.48× faster |
| linspace: dtype=bool | 512 samples | 4,020.0 | 620.0 | 6.48× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 246,120.0 | 37,900.0 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 2,300.0 | 6.50× faster |
| ones like | 3 elements | 891.5 | 137.0 | 6.51× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 302,886.5 | 46,482.5 | 6.52× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 510,972.0 | 78,370.0 | 6.52× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,099.2 | 15,810.0 | 6.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 2,300.0 | 6.52× faster |
| amax | 3 elements | 936.3 | 143.2 | 6.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,350.0 | 206.3 | 6.55× faster |
| amin | 3 elements | 938.6 | 143.3 | 6.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 900.0 | 6.56× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,491.8 | 683.3 | 6.57× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 832,748.0 | 126,576.0 | 6.58× faster |
| cross | 1,024 × 3 | 17,666.5 | 2,682.2 | 6.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 850.0 | 6.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,360.2 | 206.2 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,095,100.0 | 620,260.0 | 6.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,812.2 | 274.4 | 6.60× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,892.2 | 6,329.0 | 6.62× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 561,686.0 | 84,844.0 | 6.62× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,587.3 | 692.3 | 6.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,850.0 | 4,200.0 | 6.63× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 14,812.0 | 2,233.5 | 6.63× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,463.8 | 15,597.8 | 6.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,860.0 | 280.0 | 6.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 300.0 | 6.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 300.0 | 6.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,313.0 | 196.8 | 6.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,840.0 | 34,860.0 | 6.68× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,075.0 | 610.0 | 6.68× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,535.9 | 229.7 | 6.69× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,126.5 | 2,261.8 | 6.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 2,300.0 | 6.70× faster |
| split | 3 elements | 4,040.8 | 602.3 | 6.71× faster |
| ones | 3 elements | 603.6 | 90.0 | 6.71× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,289.3 | 15,392.2 | 6.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 958.5 | 142.7 | 6.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,672.0 | 693.5 | 6.74× faster |
| diagflat | 32 elements | 2,914.2 | 432.3 | 6.74× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,499,320.0 | 518,460.0 | 6.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 120.0 | 6.75× faster |
| outer | 3 elements | 1,270.7 | 188.3 | 6.75× faster |
| meshgrid | two 3-element vectors | 7,055.3 | 1,044.0 | 6.76× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,403.2 | 15,297.5 | 6.76× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,366.5 | 939.8 | 6.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,364.1 | 348.8 | 6.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 900.0 | 6.78× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 636,408.0 | 93,708.0 | 6.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 914.7 | 134.5 | 6.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,353.9 | 346.1 | 6.80× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,888.5 | 15,272.7 | 6.80× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,760.0 | 34,300.0 | 6.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 2,250.0 | 6.84× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,333,100.0 | 632,320.0 | 6.85× faster |
| array split | 3 elements | 3,649.0 | 532.0 | 6.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 240.0 | 6.92× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 245,280.0 | 35,440.0 | 6.92× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,936.8 | 279.5 | 6.93× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,820.0 | 4,440.0 | 6.94× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,435,180.0 | 492,420.0 | 6.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 2,200.0 | 6.98× faster |
| cumsum | 3 elements | 933.7 | 133.7 | 6.98× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,340.5 | 906.8 | 6.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,208.0 | 172.5 | 7.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,119.5 | 5,440.0 | 7.01× faster |
| fabs | 1,024 elements | 1,581.2 | 225.2 | 7.02× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 379,833.3 | 54,066.7 | 7.03× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,550.5 | 10,894.5 | 7.03× faster |
| isclose | 1,024 elements | 11,776.5 | 1,675.0 | 7.03× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,138,320.0 | 161,620.0 | 7.04× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 1,000.0 | 7.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,650.0 | 800.0 | 7.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,074.2 | 152.0 | 7.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 440.0 | 7.07× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,143,840.0 | 161,680.0 | 7.07× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 490.0 | 7.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,270.3 | 179.3 | 7.09× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,235,520.0 | 315,340.0 | 7.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 2,100.0 | 7.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 2,100.0 | 7.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,687.2 | 518.7 | 7.11× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,155,440.0 | 583,700.0 | 7.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,518.4 | 212.9 | 7.13× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,151,780.0 | 161,380.0 | 7.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 330.0 | 7.15× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 319,866.7 | 44,666.7 | 7.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,150.0 | 300.0 | 7.17× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 335,700.0 | 46,766.7 | 7.18× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,950.0 | 550.0 | 7.18× faster |
| isneginf | 3 elements | 932.2 | 129.2 | 7.21× faster |
| any | 3 elements | 1,233.5 | 171.0 | 7.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 2,100.0 | 7.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 2,100.0 | 7.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 697,092.0 | 96,118.0 | 7.25× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 46,692.0 | 6,420.5 | 7.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 2,100.0 | 7.29× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,668.5 | 229.0 | 7.29× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,057.0 | 144.5 | 7.31× faster |
| Array method: mean | 3 elements | 1,448.0 | 197.5 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 300.0 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 339,366.7 | 46,233.3 | 7.34× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 340.0 | 7.35× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,284.3 | 310.5 | 7.36× faster |
| determinant | 3 × 3 | 1,500.5 | 203.7 | 7.37× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,880,340.0 | 255,020.0 | 7.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 2,100.0 | 7.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,546.9 | 209.4 | 7.39× faster |
| prod | 3 elements | 985.5 | 133.2 | 7.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| random.uniform | 3 elements | 1,277.3 | 172.0 | 7.43× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,780.3 | 1,450.5 | 7.43× faster |
| linalg.det | 3 × 3 | 1,515.6 | 203.9 | 7.43× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,341.0 | 180.0 | 7.45× faster |
| allclose | 1,024 elements | 13,351.0 | 1,791.2 | 7.45× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,405.0 | 725.0 | 7.46× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,994.0 | 10,571.5 | 7.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 2,100.0 | 7.48× faster |
| Output reuse: logical or | 8 × 3, float64 | 928.0 | 123.7 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,994.5 | 932.5 | 7.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,868.7 | 249.0 | 7.51× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,825.0 | 5,431.5 | 7.52× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,969.3 | 261.8 | 7.52× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 17,022.5 | 2,261.0 | 7.53× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 340,466.7 | 45,133.3 | 7.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,870.0 | 1,700.0 | 7.57× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 2,020.0 | 266.0 | 7.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 250.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 250.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 250.0 | 7.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,186.5 | 419.2 | 7.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,098.7 | 275.7 | 7.61× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,850.0 | 900.0 | 7.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,580.0 | 1,650.0 | 7.62× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 2,020.5 | 265.0 | 7.62× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,742.0 | 227.5 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 300.0 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,109.0 | 144.3 | 7.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,630.0 | 1,640.0 | 7.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,814.8 | 752.2 | 7.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,119,760.0 | 144,000.0 | 7.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| linspace: dtype=bool | 8 samples | 3,245.0 | 415.0 | 7.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,745.0 | 3,390.0 | 7.89× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,135,260.0 | 143,540.0 | 7.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 123,527.0 | 15,614.8 | 7.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,705.0 | 3,360.0 | 7.95× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,456.0 | 684.5 | 7.97× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,192,720.0 | 149,480.0 | 7.98× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,101,220.0 | 137,660.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,220.0 | 3,400.0 | 8.01× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,559.0 | 194.2 | 8.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 360.0 | 8.03× faster |
| mean | 1,024 elements | 2,014.2 | 250.3 | 8.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,297,060.0 | 657,320.0 | 8.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,510.0 | 435.0 | 8.07× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,684.5 | 702.5 | 8.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,844.7 | 721.0 | 8.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,175.0 | 3,350.0 | 8.11× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 635,138.0 | 78,198.0 | 8.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,306,120.0 | 652,680.0 | 8.13× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,920.0 | 850.0 | 8.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,896.5 | 24,916.8 | 8.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,453.0 | 25,276.5 | 8.17× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 278,600.0 | 34,066.7 | 8.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,115.2 | 136.0 | 8.20× faster |
| argwhere | 3 elements | 1,508.7 | 183.9 | 8.20× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 291,166.7 | 35,400.0 | 8.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| linspace: endpoint=False | 512 samples | 3,055.0 | 370.0 | 8.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,735.0 | 330.0 | 8.29× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,210.7 | 266.5 | 8.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,889.8 | 24,669.7 | 8.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,355.2 | 24,581.8 | 8.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,121.0 | 133.5 | 8.40× faster |
| roll | 1,024 elements | 4,122.2 | 489.8 | 8.42× faster |
| diagflat | 3 elements | 2,776.3 | 329.8 | 8.42× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,287.0 | 24,565.7 | 8.44× faster |
| linspace | 1,024 elements | 3,454.8 | 408.0 | 8.47× faster |
| all | 3 elements | 1,163.7 | 136.6 | 8.52× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 526,560.0 | 61,740.0 | 8.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 1,200.0 | 8.54× faster |
| cumprod | 3 elements | 847.5 | 98.8 | 8.58× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,971.2 | 229.5 | 8.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,625.0 | 1,585.0 | 8.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,030.0 | 2,910.0 | 8.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,655.0 | 3,440.0 | 8.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 1,150.0 | 8.65× faster |
| linspace: retstep=True | 512 samples | 3,295.0 | 380.0 | 8.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,237.7 | 718.8 | 8.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,891.2 | 217.2 | 8.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,915.0 | 2,860.0 | 8.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 223,928.8 | 25,700.0 | 8.71× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 34,566.7 | 3,966.7 | 8.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,254.0 | 256.0 | 8.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,018.5 | 228.5 | 8.83× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,405.3 | 159.0 | 8.84× faster |
| zeros like | 3 elements | 744.4 | 84.2 | 8.84× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 270.0 | 8.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 1,100.0 | 8.91× faster |
| isposinf | 3 elements | 1,148.8 | 128.7 | 8.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,789.8 | 58,209.0 | 8.93× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,900.8 | 24,831.0 | 8.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 225,033.0 | 25,087.3 | 8.97× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 200.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,896.5 | 1,652.8 | 9.01× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,302,700.0 | 144,500.0 | 9.02× faster |
| sum | 3 elements | 959.8 | 106.4 | 9.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 12,000.0 | 1,328.6 | 9.03× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,747.2 | 24,824.8 | 9.05× faster |
| tile | 3 elements | 1,889.8 | 207.5 | 9.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 1,314.3 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 350.0 | 9.14× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 32,960.0 | 3,605.0 | 9.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,417.5 | 155.0 | 9.15× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,411.8 | 262.5 | 9.19× faster |
| interp.periodic | 3 elements | 6,420.5 | 697.5 | 9.21× faster |
| sum | 16,384 values, packed bool | 6,358.0 | 689.8 | 9.22× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,160,180.0 | 125,820.0 | 9.22× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,638.3 | 24,546.3 | 9.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,974.5 | 24,575.0 | 9.24× faster |
| linspace: dtype=float64 | 512 samples | 3,510.0 | 380.0 | 9.24× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,507.8 | 26,733.8 | 9.26× faster |
| indices | 2 × 2 | 1,770.5 | 190.5 | 9.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 330.0 | 9.30× faster |
| linspace: endpoint=False | 8 samples | 2,605.0 | 280.0 | 9.30× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,527.0 | 701.5 | 9.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,369.5 | 25,715.0 | 9.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 1,100.0 | 9.36× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,374,040.0 | 146,620.0 | 9.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,576.5 | 701.0 | 9.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,932,560.0 | 311,440.0 | 9.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 600.0 | 9.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,780.0 | 3,050.0 | 9.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,223.0 | 25,070.3 | 9.46× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,710.0 | 24,788.3 | 9.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,655.0 | 3,000.0 | 9.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 500.0 | 9.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,753.5 | 494.0 | 9.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,990.5 | 828.6 | 9.64× faster |
| Arguments: interp period | 8 elements | 6,595.5 | 683.5 | 9.65× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 290.0 | 9.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,754.0 | 697.0 | 9.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,360.0 | 3,430.0 | 9.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,990.5 | 819.0 | 9.76× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 30,116.8 | 3,083.8 | 9.77× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,591.7 | 24,503.8 | 9.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,900.8 | 40,570.5 | 9.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,840.5 | 697.5 | 9.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 1,300.0 | 9.85× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,810.0 | 3,430.0 | 9.86× faster |
| 2D vector squared distance | pre-existing rows | 737.0 | 74.6 | 9.88× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 400,926.3 | 40,449.3 | 9.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 1,300.0 | 9.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| squared distance | 3 elements | 737.7 | 73.6 | 10.02× faster |
| any | 1,024 elements | 1,709.3 | 170.5 | 10.02× faster |
| 3D vector squared distance | pre-existing rows | 740.5 | 73.8 | 10.03× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 339,233.3 | 33,800.0 | 10.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 404,919.0 | 40,299.0 | 10.05× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,935.0 | 885.0 | 10.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 1,300.0 | 10.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 1,300.0 | 10.15× faster |
| var | 1,024 elements | 5,961.5 | 586.8 | 10.16× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 257,660.7 | 25,282.7 | 10.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,760.0 | 270.0 | 10.22× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 303,266.7 | 29,633.3 | 10.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,200.0 | 800.0 | 10.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 338,666.7 | 32,833.3 | 10.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| Arguments: unique equal nan | 8 elements | 5,072.3 | 490.5 | 10.34× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 509,080.0 | 49,100.0 | 10.37× faster |
| nanmax | 3 elements, finite/NaN | 1,817.3 | 175.0 | 10.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 256,376.3 | 24,688.2 | 10.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,395.0 | 230.0 | 10.41× faster |
| column stack | 1,024 elements | 8,980.8 | 860.5 | 10.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 300.0 | 10.50× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 259,000.0 | 24,666.7 | 10.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 400.0 | 10.50× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 518,180.0 | 49,240.0 | 10.52× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,853.0 | 271.0 | 10.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 440,419.5 | 41,606.3 | 10.59× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 19,661.8 | 1,848.0 | 10.64× faster |
| nanmin | 3 elements, finite/NaN | 1,846.5 | 173.3 | 10.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| distance | 3 elements | 1,167.2 | 109.3 | 10.68× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,033.3 | 2,900.0 | 10.70× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,920.5 | 363.5 | 10.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 449,420.5 | 41,656.5 | 10.79× faster |
| std | 1,024 elements | 6,348.5 | 586.8 | 10.82× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 280.0 | 10.82× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,756.0 | 5,134.8 | 10.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,100.0 | 2,800.0 | 11.11× faster |
| Arguments: unique options | 8 elements | 8,884.3 | 798.3 | 11.13× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,908.0 | 261.3 | 11.13× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,445,480.0 | 308,840.0 | 11.16× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,465.0 | 310.0 | 11.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,133.3 | 8,133.3 | 11.20× faster |
| 3D vector distance | pre-existing rows | 1,220.5 | 108.6 | 11.24× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 512,380.0 | 45,540.0 | 11.25× faster |
| 2D vector distance | pre-existing rows | 1,218.7 | 108.0 | 11.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 240.0 | 11.48× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,500.7 | 8,570.5 | 11.49× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,146.7 | 446.7 | 11.52× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,071.8 | 266.5 | 11.53× faster |
| linalg.norm | 3 elements | 819.1 | 71.0 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,538.5 | 476.0 | 11.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 5,179.0 | 442.5 | 11.70× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,282.6 | 194.5 | 11.74× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 7,733.3 | 11.78× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 3,111.3 | 263.8 | 11.80× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,445.0 | 290.0 | 11.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| roll | 3 elements | 3,799.5 | 316.0 | 12.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,515.0 | 15,890.0 | 12.05× faster |
| 3D vector length (norm) | pre-existing rows | 864.4 | 70.9 | 12.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,602,900.0 | 622,500.0 | 12.21× faster |
| Arguments: size axis | 512 × 3, float64 | 1,470.0 | 120.0 | 12.25× faster |
| mean | 3 elements | 1,740.3 | 140.5 | 12.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D vector length (norm) | pre-existing rows | 865.9 | 69.7 | 12.43× faster |
| random.randint | 3 elements | 2,515.0 | 201.8 | 12.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 300.0 | 12.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 300.0 | 12.67× faster |
| sum | 128 values, packed bool | 1,432.7 | 113.0 | 12.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,825.2 | 458.2 | 12.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,520.0 | 19,780.0 | 12.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,620.0 | 19,860.0 | 12.82× faster |
| Output reuse: mean | 8 × 3, float64 | 2,351.5 | 182.3 | 12.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 254,460.0 | 19,660.0 | 12.94× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 257,000.0 | 19,840.0 | 12.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| linspace | 3 elements | 2,817.5 | 215.3 | 13.08× faster |
| normalize | 3 elements | 1,304.9 | 99.6 | 13.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,702.8 | 434.0 | 13.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 8,252,780.0 | 620,140.0 | 13.31× faster |
| 3D vector normalization | pre-existing rows | 1,335.6 | 100.0 | 13.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| Arguments: size axis | 8 × 3, float64 | 1,508.8 | 112.5 | 13.41× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,432.5 | 106.5 | 13.45× faster |
| arange: fractional step | 10,000 elements | 31,025.2 | 2,300.0 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,903.7 | 214.5 | 13.54× faster |
| arange: integer step float dtype | 10,000 elements | 32,265.0 | 2,379.8 | 13.56× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 334,750.7 | 24,587.0 | 13.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 334,204.5 | 24,499.7 | 13.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,176.0 | 24,681.2 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,634.0 | 407.5 | 13.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,057.8 | 1,946.3 | 13.90× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,322.2 | 24,410.2 | 13.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 300.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 200.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,500.2 | 7,860.7 | 14.06× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,016.5 | 424.5 | 14.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| arange: float stop | 10,000 elements | 33,061.0 | 2,325.5 | 14.22× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,191.5 | 1,754.5 | 14.36× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,125.0 | 1,325.0 | 14.43× faster |
| nansum | 3 elements, finite/NaN | 2,520.7 | 174.0 | 14.49× faster |
| Arguments: std correction | 8 × 3, float64 | 5,965.8 | 411.2 | 14.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,250.0 | 1,325.0 | 14.53× faster |
| unique: return counts | 8 elements | 5,240.0 | 360.0 | 14.56× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 14,049.7 | 964.8 | 14.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,672.5 | 25,215.0 | 14.66× faster |
| vstack | 1,024 elements | 10,609.5 | 723.2 | 14.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 500.0 | 14.70× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,385.0 | 230.0 | 14.72× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,864,240.0 | 261,300.0 | 14.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,222.5 | 24,751.5 | 14.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 500.0 | 14.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 500.0 | 14.80× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 28,287.2 | 1,909.0 | 14.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,450.0 | 500.0 | 14.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,260.2 | 1,828.7 | 14.91× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,970.2 | 264.7 | 15.00× faster |
| 2D vector normalization | pre-existing rows | 1,325.2 | 88.1 | 15.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,890.5 | 391.3 | 15.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| arange: float dtype | 10,000 elements | 32,440.0 | 2,124.8 | 15.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,650.0 | 500.0 | 15.30× faster |
| unique: axis=0, return counts | 512 × 2 | 139,840.0 | 9,060.0 | 15.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 450.0 | 15.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 450.0 | 15.56× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,559.0 | 741.2 | 15.59× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 254,227.8 | 16,084.8 | 15.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 500.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,221.5 | 386.3 | 16.11× faster |
| unique: axis=0, return index | 512 × 2 | 153,075.0 | 9,450.0 | 16.20× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,667.7 | 782.0 | 16.20× faster |
| Array protocol: contains | 3 int64 elements | 993.4 | 61.3 | 16.20× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 9,666.7 | 596.0 | 16.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 400.0 | 16.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,460.0 | 9,330.0 | 16.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,110.0 | 730.0 | 16.59× faster |
| coplanar: integer points | 576 elements | 18,858.0 | 1,128.8 | 16.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,550.0 | 450.0 | 16.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,366.7 | 3,300.0 | 17.08× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 260,816.8 | 15,258.5 | 17.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 400.0 | 17.25× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,487.3 | 659.0 | 17.43× faster |
| arange: descending float | 10,000 elements | 38,708.3 | 2,216.2 | 17.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,233.3 | 3,166.7 | 17.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 400.0 | 18.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,517.0 | 138.3 | 18.21× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 17,631.3 | 966.5 | 18.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 400.0 | 18.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 400.0 | 18.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,821.5 | 2,049.0 | 19.92× faster |
| concatenate | 1,024 elements | 9,465.7 | 450.0 | 21.03× faster |
| unique: axis=0, return index | 8 × 2 | 14,975.0 | 710.0 | 21.09× faster |
| var | 3 elements | 5,026.5 | 234.8 | 21.41× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 15,834.2 | 723.3 | 21.89× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,180.0 | 1,440.0 | 22.35× faster |
| std | 3 elements | 5,403.5 | 238.3 | 22.68× faster |
| unique: axis=0, return counts | 8 × 2 | 18,020.0 | 790.0 | 22.81× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 44,863.0 | 1,948.7 | 23.02× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,827.3 | 1,810.2 | 23.66× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,073.0 | 1,786.2 | 24.11× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,540.0 | 1,440.0 | 24.68× faster |
| arange: integer step | 10,000 elements | 34,064.8 | 1,376.7 | 24.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,939.3 | 757.8 | 24.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,805.0 | 830.0 | 25.07× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,720.0 | 3,880.0 | 26.47× faster |
| allclose | 3 elements | 10,566.0 | 396.8 | 26.63× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 55,260.2 | 2,057.7 | 26.85× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,878.5 | 381.0 | 28.55× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,881.3 | 345.3 | 28.62× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,848.7 | 340.5 | 28.92× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 56,032.0 | 1,861.5 | 30.10× faster |
| isclose | 3 elements | 9,044.0 | 267.2 | 33.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 33,881.5 | 995.0 | 34.05× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,913.5 | 953.2 | 34.53× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 33,874.8 | 956.8 | 35.41× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,693.5 | 273.8 | 35.41× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,630.0 | 229.5 | 37.60× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,636.0 | 225.0 | 38.38× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 29,418.0 | 757.3 | 38.85× faster |
| unique | 3 elements | 6,700.0 | 148.2 | 45.22× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 69,066.0 | 1,505.5 | 45.88× faster |
| cross | 3 elements | 10,197.0 | 123.3 | 82.68× faster |
| 3D vector cross product | pre-existing rows | 10,231.0 | 123.0 | 83.15× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,391.8 | 212.3 | 110.21× faster |
| Array protocol: repr | 3 int64 elements | 11,613.0 | 84.3 | 137.81× faster |
| coplanar | 4 points | 12,924.5 | 82.8 | 156.19× faster |
| coplanar | 1,024 points | 837,697.2 | 1,193.0 | 702.18× faster |
| get vector math | Python setting | — | 52.7 | — |
| set vector math | Python setting | — | 51.7 | — |
| vector math | Python setting | — | 854.5 | — |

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

# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-28 14:19 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4581/5042**
Output reuse at or above 2.0× NumPy: **754/1372**
Median nvarray vs NumPy: **2.51× faster** · Average nvarray vs NumPy: **3.80× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: ravel multi index order **NumPy wins** | 512 coordinates, F order | 2,680.0 | 18,070.0 | 6.74× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 396.3 | 2,114.5 | 5.34× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 2,280.0 | 11,890.0 | 5.21× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,300.0 | 42,360.0 | 3.44× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,420.0 | 42,440.0 | 3.42× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,180.0 | 50,300.0 | 3.31× slower |
| rint **NumPy wins** | 1,024 elements | 463.0 | 1,486.0 | 3.21× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 47,080.0 | 3.20× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,120.0 | 45,140.0 | 3.20× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,160.0 | 45,160.0 | 3.19× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,120.0 | 47,580.0 | 3.15× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,740.0 | 44,560.0 | 3.02× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 37,720.0 | 2.76× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,060.0 | 37,620.0 | 2.68× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 39,320.0 | 2.66× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,800.0 | 39,220.0 | 2.65× slower |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 825.5 | 2,178.2 | 2.64× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,187.5 | 3,117.5 | 2.63× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,185.8 | 3,110.8 | 2.62× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,100.0 | 39,600.0 | 2.62× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,192.2 | 3,117.0 | 2.61× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,194.2 | 3,117.5 | 2.61× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 35,140.0 | 2.58× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,211.2 | 3,111.3 | 2.57× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,212.2 | 3,113.5 | 2.57× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,860.0 | 32,780.0 | 2.55× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 32,760.0 | 2.54× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,165.2 | 33,144.0 | 2.52× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,360.0 | 41,060.0 | 2.51× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,020.0 | 35,100.0 | 2.50× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 37,000.0 | 2.50× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,100.0 | 32,740.0 | 2.50× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 402.7 | 1,001.7 | 2.49× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,155.2 | 12,813.7 | 2.49× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,170.3 | 12,831.7 | 2.48× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 36,600.0 | 2.48× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,300.0 | 32,800.0 | 2.47× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,120.0 | 36,700.0 | 2.43× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,200.0 | 34,460.0 | 2.43× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,200.0 | 34,200.0 | 2.41× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 34,780.0 | 2.37× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,380.0 | 38,400.0 | 2.34× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,700.0 | 34,320.0 | 2.33× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,980.0 | 34,280.0 | 2.29× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,165.0 | 11,801.5 | 2.28× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,080.0 | 34,420.0 | 2.28× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,620.0 | 31,060.0 | 2.28× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,020.0 | 29,140.0 | 2.24× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 26,411.8 | 58,922.8 | 2.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,180.0 | 36,040.0 | 2.23× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 36,060.0 | 2.22× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 15,986.3 | 35,487.5 | 2.22× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,160.0 | 31,020.0 | 2.19× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,900.0 | 32,620.0 | 2.19× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,200.0 | 32,660.0 | 2.15× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,560.0 | 30,900.0 | 2.12× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 28,440.0 | 2.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,240.0 | 33,560.0 | 2.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 26,400.0 | 2.05× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 26,580.0 | 2.04× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,600.0 | 33,920.0 | 2.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,960.0 | 28,480.0 | 2.04× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,833.8 | 7,782.7 | 2.03× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,020.0 | 26,420.0 | 2.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,500.0 | 33,420.0 | 2.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 16,880.0 | 34,180.0 | 2.02× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,920.0 | 29,980.0 | 2.01× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,869.4 | 7,732.8 | 2.00× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,260.0 | 30,080.0 | 1.97× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,940.0 | 31,080.0 | 1.95× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,580.0 | 28,280.0 | 1.94× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,300.0 | 35,440.0 | 1.94× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,183.3 | 9,987.3 | 1.93× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,500.0 | 49,060.0 | 1.92× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,240.0 | 36,960.0 | 1.92× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,220.0 | 30,740.0 | 1.90× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,140.0 | 32,440.0 | 1.89× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,580.0 | 31,300.0 | 1.89× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,778.0 | 29,684.0 | 1.88× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,760.0 | 23,980.0 | 1.88× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 24,000.0 | 1.88× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,742.7 | 29,530.8 | 1.88× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,640.0 | 36,820.0 | 1.87× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,500.0 | 30,880.0 | 1.87× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 16,780.0 | 31,360.0 | 1.87× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,960.0 | 27,880.0 | 1.86× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 16,052.0 | 29,850.7 | 1.86× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 52,680.0 | 97,800.0 | 1.86× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,940.8 | 29,450.2 | 1.85× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,160.0 | 27,940.0 | 1.84× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,280.0 | 28,040.0 | 1.84× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,966.7 | 9,081.8 | 1.83× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,600.0 | 46,560.0 | 1.82× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 27,360.0 | 49,720.0 | 1.82× slower |
| interp **NumPy wins** | 1,024 elements | 4,829.7 | 8,769.0 | 1.82× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,834.1 | 6,956.1 | 1.81× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,220.0 | 32,820.0 | 1.80× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,720.0 | 42,400.0 | 1.79× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,200.0 | 34,300.0 | 1.79× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,900.0 | 28,320.0 | 1.78× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,800.0 | 28,060.0 | 1.78× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,100.0 | 30,240.0 | 1.77× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,980.0 | 42,400.0 | 1.77× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,560.0 | 39,860.0 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 319.3 | 563.7 | 1.77× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,440.0 | 29,000.0 | 1.76× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 330.0 | 580.0 | 1.76× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,460.0 | 34,200.0 | 1.76× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 25,720.0 | 1.75× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,660.0 | 29,180.0 | 1.75× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 15,480.0 | 27,020.0 | 1.75× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 17,000.0 | 29,640.0 | 1.74× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,500.0 | 28,720.0 | 1.74× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,660.0 | 25,500.0 | 1.74× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,840.0 | 39,700.0 | 1.74× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,860.0 | 29,240.0 | 1.73× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,520.0 | 28,600.0 | 1.73× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 54,060.0 | 93,420.0 | 1.73× slower |
| round **NumPy wins** | 1,024 elements | 862.9 | 1,483.3 | 1.72× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 17,020.0 | 29,140.0 | 1.71× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,100.0 | 46,000.0 | 1.70× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 53,220.0 | 90,320.0 | 1.70× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 55,220.0 | 93,420.0 | 1.69× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,880.0 | 43,680.0 | 1.69× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,120.0 | 30,540.0 | 1.69× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,720.0 | 43,100.0 | 1.68× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 18,460.0 | 30,900.0 | 1.67× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,440.0 | 32,480.0 | 1.67× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,200.0 | 40,280.0 | 1.66× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,080.0 | 41,640.0 | 1.66× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,840.0 | 32,820.0 | 1.65× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,880.0 | 90,700.0 | 1.65× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,600.0 | 32,340.0 | 1.65× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,800.0 | 26,060.0 | 1.65× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,520.0 | 37,080.0 | 1.65× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 41,700.0 | 68,660.0 | 1.65× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,382.8 | 20,368.7 | 1.64× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 673.5 | 1.64× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,820.0 | 32,580.0 | 1.64× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,980.0 | 31,160.0 | 1.64× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,600.0 | 43,660.0 | 1.64× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 19,140.0 | 31,400.0 | 1.64× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 670.5 | 1.64× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,381.2 | 20,264.8 | 1.64× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,880.0 | 25,940.0 | 1.63× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 413.5 | 675.0 | 1.63× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,720.0 | 38,700.0 | 1.63× slower |
| around **NumPy wins** | 1,024 elements | 932.0 | 1,520.0 | 1.63× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,840.0 | 37,220.0 | 1.63× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,458.5 | 2,373.2 | 1.63× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 26,020.0 | 42,300.0 | 1.63× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 43,060.0 | 69,420.0 | 1.61× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 416.5 | 671.0 | 1.61× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,296.5 | 8,532.8 | 1.61× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,360.0 | 27,960.0 | 1.61× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,911.0 | 7,887.0 | 1.61× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,780.0 | 41,260.0 | 1.60× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,660.0 | 82,460.0 | 1.60× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,280.0 | 27,500.0 | 1.59× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,880.0 | 41,080.0 | 1.59× slower |
| trunc **NumPy wins** | 1,024 elements | 464.5 | 737.2 | 1.59× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,948.7 | 7,841.3 | 1.58× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,260.0 | 41,180.0 | 1.57× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,002.0 | 7,835.2 | 1.57× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,420.0 | 22,580.0 | 1.57× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,220.0 | 37,840.0 | 1.56× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,640.0 | 22,780.0 | 1.56× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,820.0 | 35,480.0 | 1.55× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,840.0 | 35,500.0 | 1.55× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 639.5 | 1.55× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 24,320.0 | 37,680.0 | 1.55× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 410.5 | 634.0 | 1.54× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,740.0 | 24,280.0 | 1.54× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.0 | 632.0 | 1.54× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 412.0 | 635.0 | 1.54× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,147.5 | 7,913.5 | 1.54× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,260.0 | 40,180.0 | 1.53× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,480.0 | 35,880.0 | 1.53× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 44,240.0 | 67,580.0 | 1.53× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,080.0 | 35,100.0 | 1.52× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,180.0 | 35,140.0 | 1.52× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 45,020.0 | 68,100.0 | 1.51× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 50,760.0 | 76,460.0 | 1.51× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,860.0 | 35,880.0 | 1.50× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,140.0 | 24,200.0 | 1.50× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,313.5 | 1,965.6 | 1.50× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 41,800.0 | 62,460.0 | 1.49× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,317.2 | 1,964.9 | 1.49× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 45,660.0 | 68,040.0 | 1.49× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,324.9 | 1,969.6 | 1.49× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,620.0 | 39,440.0 | 1.48× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 2,966.7 | 4,316.7 | 1.46× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,060.0 | 86,960.0 | 1.45× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,100.0 | 39,160.0 | 1.45× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,066.7 | 28,866.7 | 1.44× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,040.0 | 38,700.0 | 1.43× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 458.0 | 648.0 | 1.41× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,320.0 | 20,120.0 | 1.41× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 458.5 | 644.0 | 1.40× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 28,479.5 | 39,579.7 | 1.39× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,620.0 | 20,300.0 | 1.39× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,780.0 | 21,780.0 | 1.38× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 33,500.0 | 46,000.0 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 561.0 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 410.0 | 561.0 | 1.37× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 47,020.0 | 64,320.0 | 1.37× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,818.5 | 5,209.0 | 1.36× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,060.0 | 21,840.0 | 1.36× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 2,010.0 | 2,730.0 | 1.36× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 600.0 | 1.35× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.5 | 601.5 | 1.35× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 447.5 | 604.0 | 1.35× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 445.5 | 601.0 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 412.0 | 555.5 | 1.35× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.0 | 599.5 | 1.35× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 601.5 | 1.34× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,933.3 | 79,066.6 | 1.34× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 600.5 | 1.34× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,166.7 | 22,900.1 | 1.33× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 26,833.3 | 1.33× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 551.0 | 1.33× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 454.5 | 604.0 | 1.33× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 33,466.7 | 44,400.0 | 1.33× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 46,680.0 | 61,900.0 | 1.33× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 446.5 | 592.0 | 1.33× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,260.0 | 2,990.0 | 1.32× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 458.5 | 606.0 | 1.32× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,166.7 | 22,566.7 | 1.31× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,417.7 | 1,853.9 | 1.31× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,166.6 | 26,366.6 | 1.31× slower |
| Arguments: round negative decimals **NumPy wins** | 512 × 3, float64 | 2,270.0 | 2,950.0 | 1.30× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,066.7 | 11,733.3 | 1.29× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,333.8 | 10,752.8 | 1.29× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,410.2 | 3,102.3 | 1.29× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 18,300.0 | 1.29× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,600.0 | 18,720.0 | 1.28× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,324.0 | 10,661.4 | 1.28× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,325.9 | 10,657.0 | 1.28× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,330.2 | 10,660.2 | 1.28× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,338.4 | 10,668.3 | 1.28× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,364.7 | 10,700.0 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 522.5 | 1.28× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,540.0 | 18,580.0 | 1.28× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,344.8 | 10,663.1 | 1.28× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.0 | 520.5 | 1.28× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,363.2 | 10,668.3 | 1.28× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,363.1 | 10,660.1 | 1.27× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,342.4 | 10,633.3 | 1.27× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,351.4 | 10,626.7 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 522.5 | 1.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 408.5 | 518.5 | 1.27× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,900.0 | 20,180.0 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 522.0 | 1.27× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,439.7 | 10,694.7 | 1.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 518.5 | 1.27× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,600.0 | 74,133.4 | 1.27× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,492.6 | 6,944.0 | 1.26× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 411.0 | 519.0 | 1.26× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 412.5 | 520.0 | 1.26× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,940.0 | 20,060.0 | 1.26× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,700.0 | 18,480.0 | 1.26× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,136.4 | 6,454.6 | 1.26× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 411.5 | 517.0 | 1.26× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,525.4 | 6,941.0 | 1.26× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 413.0 | 518.5 | 1.26× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,237.5 | 9,075.0 | 1.25× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,237.5 | 9,075.0 | 1.25× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,561.6 | 10,719.6 | 1.25× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.5 | 509.5 | 1.25× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,133.3 | 11,383.3 | 1.25× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,508.6 | 10,604.6 | 1.25× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 412.5 | 514.0 | 1.25× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,526.3 | 10,610.0 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.5 | 518.0 | 1.24× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,580.6 | 10,670.7 | 1.24× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,536.0 | 10,611.5 | 1.24× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,545.2 | 10,618.5 | 1.24× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,552.3 | 10,616.5 | 1.24× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,543.0 | 10,603.5 | 1.24× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,340.0 | 20,280.0 | 1.24× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,180.0 | 20,080.0 | 1.24× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,544.9 | 10,571.5 | 1.24× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,564.8 | 10,587.1 | 1.24× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,582.3 | 10,599.1 | 1.24× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 420.5 | 519.0 | 1.23× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,584.3 | 10,593.3 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 520.2 | 637.1 | 1.22× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,287.5 | 4,018.0 | 1.22× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,200.0 | 24,633.3 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 3,400.0 | 1.21× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,846.2 | 7,082.5 | 1.21× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,371.4 | 10,071.4 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,833.2 | 4,608.0 | 1.20× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,118.2 | 6,145.4 | 1.20× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,355.9 | 4,025.8 | 1.20× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,009.5 | 3,604.8 | 1.20× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,799.8 | 6,923.3 | 1.19× slower |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 373.0 | 444.5 | 1.19× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,166.7 | 3,771.4 | 1.19× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,471.4 | 10,085.7 | 1.19× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 530.9 | 628.3 | 1.18× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,427.7 | 1,684.1 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 3,300.0 | 1.18× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 20,455.0 | 24,105.0 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 408.5 | 479.0 | 1.17× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,754.2 | 3,229.2 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 3,400.0 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.0 | 478.0 | 1.17× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 488.5 | 571.0 | 1.17× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,009.5 | 1,179.2 | 1.17× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 490.0 | 572.0 | 1.17× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 490.5 | 572.0 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 408.0 | 474.5 | 1.16× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 490.5 | 569.5 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 474.0 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 409.5 | 475.0 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 413.5 | 478.5 | 1.16× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,836.3 | 11,375.5 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 415.5 | 480.0 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 474.0 | 1.15× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 415.0 | 478.5 | 1.15× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 412.5 | 475.5 | 1.15× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 454.0 | 522.0 | 1.15× slower |
| right shift **NumPy wins** | 1,024 elements | 539.1 | 614.9 | 1.14× slower |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 389.7 | 444.5 | 1.14× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,414.8 | 1,613.3 | 1.14× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 840.0 | 956.5 | 1.14× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,415.8 | 1,611.9 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 51.9 | 59.1 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 3,300.1 | 1.14× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,869.8 | 3,263.5 | 1.14× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 483.0 | 546.0 | 1.13× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 13,625.0 | 1.13× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,062.5 | 13,587.5 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 456.5 | 514.0 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 455.5 | 512.5 | 1.13× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 5,850.0 | 1.12× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,125.0 | 13,625.0 | 1.12× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 457.5 | 514.0 | 1.12× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,000.0 | 13,462.5 | 1.12× slower |
| tan **NumPy wins** | 1,024 elements | 3,742.4 | 4,194.4 | 1.12× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,025.0 | 13,475.0 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,499.9 | 2,800.0 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 2,800.0 | 1.12× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 51.8 | 58.1 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.1 | 2,800.0 | 1.12× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,050.0 | 13,475.0 | 1.12× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 464.5 | 518.0 | 1.12× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,100.0 | 13,487.5 | 1.11× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,350.1 | 1,500.1 | 1.11× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 462.0 | 513.0 | 1.11× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,176.2 | 3,519.0 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 465.0 | 514.0 | 1.11× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 465.0 | 514.0 | 1.11× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 547.4 | 605.1 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 465.5 | 514.5 | 1.11× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 490.0 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,131.2 | 13,364.4 | 1.10× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 2,750.0 | 1.10× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 488.0 | 1.10× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 490.0 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 461.5 | 505.5 | 1.10× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,950.6 | 2,128.5 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 9 | 3,171.4 | 3,452.4 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 447.0 | 486.5 | 1.09× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,766.7 | 3,004.2 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 483.5 | 1.08× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 17,250.0 | 1.08× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 17,250.0 | 1.08× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,933.3 | 17,250.0 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.1 | 4,200.0 | 1.08× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,866.7 | 17,083.3 | 1.08× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 446.5 | 480.5 | 1.08× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,883.3 | 17,083.3 | 1.08× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 28,140.0 | 30,260.0 | 1.08× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 809.5 | 869.7 | 1.07× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 447.0 | 479.5 | 1.07× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,933.3 | 17,066.7 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 480.0 | 514.0 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 450.0 | 481.5 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,631.6 | 2,810.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.3 | 82.5 | 1.07× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 479.5 | 511.5 | 1.07× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 16,016.7 | 17,083.3 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.1 | 9,799.8 | 1.07× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,038.1 | 3,228.6 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.3 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.5 | 82.3 | 1.06× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 5,299.9 | 1.06× slower |
| Contour: isfinite all **NumPy wins** | 4,096 elements | 1,154.2 | 1,222.9 | 1.06× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,450.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 147,340.0 | 155,600.0 | 1.06× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 570.0 | 600.0 | 1.05× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,402.0 | 1,474.0 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.1 | 4,099.9 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,100.0 | 12,700.0 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,540.2 | 4,759.2 | 1.05× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,954.1 | 2,047.8 | 1.05× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,386.0 | 1,452.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 453.5 | 475.0 | 1.05× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,600.0 | 42,466.7 | 1.05× slower |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,145.7 | 6,411.3 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 456.5 | 475.0 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 457.0 | 475.5 | 1.04× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 16,666.7 | 17,333.3 | 1.04× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,396.0 | 1,450.0 | 1.04× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 567.0 | 588.5 | 1.04× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 76,524.0 | 79,352.0 | 1.04× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 461.0 | 478.0 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,350.0 | 12,800.0 | 1.04× slower |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 385.5 | 399.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.2 | 20,700.0 | 1.03× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,161.0 | 2,235.3 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 206,235.0 | 213,304.0 | 1.03× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 59,894.0 | 61,944.0 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,406.0 | 1,452.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 460.5 | 475.0 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,599.8 | 9,900.0 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 474.5 | 488.5 | 1.03× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 59,464.0 | 61,108.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,549.9 | 13,900.0 | 1.03× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 76,688.0 | 78,574.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 9 | 3,166.7 | 3,242.9 | 1.02× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,299.9 | 4,400.0 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 466.0 | 476.5 | 1.02× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,800.8 | 6,945.2 | 1.02× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,226.5 | 7,377.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 462.0 | 471.5 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,299.8 | 20,700.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 462.0 | 471.0 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,786.5 | 9,972.8 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 455.0 | 463.5 | 1.02× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 60,550.0 | 61,570.0 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 4,248.3 | 4,316.0 | 1.02× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,192.7 | 2,226.2 | 1.02× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,426.1 | 1,447.6 | 1.02× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,646.0 | 60,540.0 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 442.0 | 448.0 | 1.01× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 59,652.0 | 60,428.0 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 467.0 | 472.5 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.0 | 448.0 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 444.0 | 448.5 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.5 | 451.0 | 1.01× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,484.0 | 62,088.0 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.5 | 447.0 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 445.0 | 448.5 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.1 | 13,900.0 | 1.01× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 76,334.0 | 76,860.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 447.0 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 444.0 | 447.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 445.5 | 447.5 | 1.00× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 62,124.0 | 62,328.0 | 1.00× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 93,354.0 | 93,546.0 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.0 | 443.5 | 1.00× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 444.5 | 445.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.2 | 50.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.1 | 50.1 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 443.5 | same speed |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 442.5 | 442.5 | same speed |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 448.5 | 448.5 | 1.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,066.7 | 41,033.4 | 1.00× faster |
| log10 | 1,024 elements | 4,716.0 | 4,708.8 | 1.00× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 447.5 | 446.0 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 444.5 | 443.0 | 1.00× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 409.5 | 1.00× faster |
| arcsinh | 1,024 elements | 6,731.2 | 6,705.3 | 1.00× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 61,968.0 | 61,666.0 | 1.00× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,251.5 | 26,103.5 | 1.01× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 526.0 | 522.5 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 446.0 | 443.0 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.0 | 442.0 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,093.5 | 10,019.8 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,444.0 | 26,246.5 | 1.01× faster |
| power | 1,024 elements | 6,919.4 | 6,859.9 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 80,652.0 | 79,956.0 | 1.01× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,100.0 | 52,633.4 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 447.5 | 443.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.2 | 10,999.9 | 1.01× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,498.6 | 5,446.6 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,749.9 | 14,599.9 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,245.3 | 8,157.2 | 1.01× faster |
| pow | 1,024 elements | 6,924.8 | 6,850.7 | 1.01× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 129,480.0 | 128,040.0 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,217.8 | 8,120.7 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,164.2 | 8,063.1 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 61,750.0 | 60,898.0 | 1.01× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,568.6 | 5,490.0 | 1.01× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,249.5 | 8,124.8 | 1.02× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,535.4 | 5,449.4 | 1.02× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,494.8 | 5,408.2 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,210.9 | 8,079.7 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,304.8 | 8,170.3 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 89,858.0 | 88,402.0 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,212.9 | 8,075.9 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,640.3 | 10,457.8 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,138.7 | 7,013.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,188.3 | 3,131.6 | 1.02× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,640.0 | 27,140.0 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 78,806.0 | 77,342.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,680.6 | 8,517.8 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 452.0 | 443.5 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,551.5 | 5,445.7 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,268.9 | 8,107.3 | 1.02× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,198.0 | 9,018.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.1 | 14,700.0 | 1.02× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,263.7 | 8,098.1 | 1.02× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,196.0 | 9,004.0 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,312.8 | 8,138.3 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,653.5 | 10,428.2 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,270.4 | 8,094.9 | 1.02× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,963.6 | 8,772.7 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,999.9 | 13,700.0 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,528.1 | 5,406.5 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,336.2 | 8,150.6 | 1.02× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 78,700.0 | 76,918.0 | 1.02× faster |
| Array method: max | 1,024 elements | 520.0 | 508.2 | 1.02× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,597.0 | 5,466.9 | 1.02× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,535.7 | 5,405.5 | 1.02× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,166.7 | 37,266.6 | 1.02× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 487.5 | 476.0 | 1.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,983.0 | 6,817.0 | 1.02× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 65,260.0 | 63,636.0 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,283.4 | 8,072.2 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,813.5 | 8,587.5 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,245.6 | 8,030.3 | 1.03× faster |
| random.uniform | 1,024 elements | 4,782.0 | 4,656.8 | 1.03× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 79,270.0 | 77,180.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.1 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,185.2 | 7,964.3 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,039.0 | 6,846.7 | 1.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,019.0 | 16,551.8 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,302.0 | 7,094.5 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,294.7 | 8,056.7 | 1.03× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,954.5 | 8,690.9 | 1.03× faster |
| Array method: min | 1,024 elements | 524.1 | 508.5 | 1.03× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,927.3 | 8,654.5 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 473.0 | 458.5 | 1.03× faster |
| Arguments: ravel multi index modes | 8 elements | 660.3 | 640.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 195.9 | 189.7 | 1.03× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,400.0 | 261,700.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,244.0 | 8,942.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 42,433.3 | 41,033.4 | 1.03× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,570.3 | 8,286.8 | 1.03× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,963.6 | 8,663.6 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,462.2 | 5,278.7 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.1 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,476.0 | 9,156.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,157.5 | 4,981.5 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,842.0 | 7,574.0 | 1.04× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,766.7 | 261,400.1 | 1.04× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,612.6 | 8,314.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Contour: read-only buffer | 100 × 2, float64 | 351.5 | 339.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 8,099.9 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,000.1 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.1 | 7,899.9 | 1.04× faster |
| sinh | 1,024 elements | 4,932.0 | 4,750.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,474.5 | 8,152.8 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,749.9 | 1.04× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 347.5 | 334.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,999.8 | 8,650.0 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,460.7 | 4,286.7 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,836.0 | 7,528.0 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,882.0 | 7,572.0 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,868.0 | 7,558.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,142.8 | 3,979.5 | 1.04× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,886.0 | 7,572.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,489.2 | 4,310.2 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 84,368.0 | 80,998.0 | 1.04× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,100.0 | 8,736.4 | 1.04× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 401,520.0 | 385,440.0 | 1.04× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,450.6 | 8,111.7 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,324.0 | 4,148.0 | 1.04× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,480.3 | 4,296.5 | 1.04× faster |
| arccos | 1,024 elements | 4,225.8 | 4,046.4 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,498.9 | 8,136.8 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,499.7 | 8,137.2 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 10,999.9 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,525.3 | 11,019.3 | 1.05× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 83,252.0 | 79,572.0 | 1.05× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,644.0 | 74,146.0 | 1.05× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,518.2 | 8,133.9 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,872.0 | 7,512.0 | 1.05× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,118.2 | 8,700.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,200.0 | 1.05× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,940.7 | 10,434.1 | 1.05× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,510.1 | 8,112.3 | 1.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,924.0 | 7,552.0 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 394.5 | 1.05× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,521.6 | 8,119.7 | 1.05× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,953.3 | 10,434.1 | 1.05× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 79,090.0 | 75,296.0 | 1.05× faster |
| integer positive | 1,024 elements, int64 | 434.8 | 413.9 | 1.05× faster |
| log1p | 1,024 elements | 4,872.8 | 4,636.8 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,886.0 | 7,504.0 | 1.05× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,012.0 | 7,620.0 | 1.05× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,820.0 | 7,434.0 | 1.05× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,916.0 | 7,522.0 | 1.05× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,408.0 | 11,787.1 | 1.05× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,395.0 | 2,275.0 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 25,066.6 | 23,799.9 | 1.05× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,020.0 | 29,440.0 | 1.05× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,446.0 | 8,962.0 | 1.05× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,488.0 | 9,000.0 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,992.0 | 7,580.0 | 1.05× faster |
| integer absolute | 1,024 elements, int64 | 433.5 | 411.1 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,878.0 | 7,468.0 | 1.05× faster |
| sin | 1,024 elements | 4,141.4 | 3,924.3 | 1.06× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,601.7 | 8,150.3 | 1.06× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,592.2 | 8,135.2 | 1.06× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,558.0 | 9,044.0 | 1.06× faster |
| integer abs | 1,024 elements, int64 | 434.9 | 411.5 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 83,194.0 | 78,698.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,466.0 | 8,954.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 8,699.9 | 1.06× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,024.0 | 7,582.0 | 1.06× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 70,518.0 | 66,632.0 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 50,766.7 | 47,966.7 | 1.06× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,416.7 | 18,333.3 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,194.2 | 3,015.5 | 1.06× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,542.3 | 8,063.3 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,942.0 | 7,494.0 | 1.06× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,800.0 | 130,000.0 | 1.06× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,625.6 | 8,136.3 | 1.06× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,623.7 | 8,134.1 | 1.06× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,816.1 | 5,485.1 | 1.06× faster |
| isfinite | 1,024 elements | 438.5 | 413.5 | 1.06× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,366.6 | 64,433.4 | 1.06× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,524.0 | 8,976.0 | 1.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,460.0 | 84,300.0 | 1.06× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,572.5 | 8,077.8 | 1.06× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,582.0 | 9,028.0 | 1.06× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,599.8 | 8,099.9 | 1.06× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,745.8 | 1,643.8 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,293.4 | 3,098.0 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,280.5 | 3,083.6 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.1 | 8,600.1 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,064.0 | 7,578.0 | 1.06× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,558.0 | 8,978.0 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,146.5 | 8,581.5 | 1.07× faster |
| arctan | 1,024 elements | 3,609.8 | 3,386.0 | 1.07× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,821.8 | 13,894.5 | 1.07× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 573.5 | 537.5 | 1.07× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 5,821.6 | 5,455.2 | 1.07× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,590.0 | 8,986.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,399.8 | 8,800.1 | 1.07× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,574.0 | 8,962.0 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,574.0 | 8,958.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,585.5 | 7,096.5 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.1 | 7,950.0 | 1.07× faster |
| Arguments: unique equal nan | 512 elements | 7,860.0 | 7,350.0 | 1.07× faster |
| log2 | 1,024 elements | 3,140.5 | 2,935.8 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,097.0 | 5,697.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 139,166.7 | 130,000.1 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,400.0 | 22,766.6 | 1.07× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,868.2 | 5,474.1 | 1.07× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,483.3 | 18,166.7 | 1.07× faster |
| ravel multi index | 3 elements | 674.3 | 628.2 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,833.6 | 8,228.9 | 1.07× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,814.1 | 5,413.2 | 1.07× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 5,816.3 | 5,410.0 | 1.08× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 69,982.0 | 65,088.0 | 1.08× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,700.0 | 4,366.7 | 1.08× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,666.6 | 34,033.3 | 1.08× faster |
| log | 1,024 elements | 3,160.0 | 2,932.5 | 1.08× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,893.5 | 5,468.8 | 1.08× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,850.0 | 18,416.7 | 1.08× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,190.5 | 4,814.3 | 1.08× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,180.9 | 4,804.8 | 1.08× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,697.5 | 2,499.5 | 1.08× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,748.0 | 9,022.0 | 1.08× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,500.0 | 31,000.0 | 1.08× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,881.8 | 8,218.2 | 1.08× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,872.7 | 8,209.1 | 1.08× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,780.4 | 8,113.6 | 1.08× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,176.2 | 4,781.0 | 1.08× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,758.0 | 9,010.0 | 1.08× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,200.0 | 4,800.0 | 1.08× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 5,868.2 | 5,416.4 | 1.08× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,633.3 | 31,033.3 | 1.08× faster |
| Array method: tolist | 3 elements | 95.2 | 87.8 | 1.08× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,872.7 | 8,181.8 | 1.08× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 88,540.0 | 81,640.0 | 1.08× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,863.9 | 5,406.7 | 1.08× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,133.3 | 37,000.0 | 1.08× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,720.0 | 8,958.0 | 1.09× faster |
| expm1 | 1,024 elements | 2,996.7 | 2,761.0 | 1.09× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 18,333.3 | 1.09× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,881.8 | 8,181.8 | 1.09× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,833.3 | 18,266.7 | 1.09× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 69,100.0 | 63,600.0 | 1.09× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,737.5 | 4,354.2 | 1.09× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,758.0 | 8,966.0 | 1.09× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 529.5 | 486.5 | 1.09× faster |
| cos | 1,024 elements | 2,864.5 | 2,630.4 | 1.09× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,790.0 | 8,984.0 | 1.09× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,700.0 | 4,312.5 | 1.09× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,642.5 | 2,424.5 | 1.09× faster |
| integer operator.positive | 1,024 elements, int64 | 441.7 | 405.2 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,030.1 | 8,284.4 | 1.09× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,834.0 | 8,996.0 | 1.09× faster |
| squared length | 16,384 values, stepped bool | 5,096.0 | 4,661.3 | 1.09× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 486.5 | 444.5 | 1.09× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 486.5 | 444.5 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,200.0 | 1.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.6 | 406.0 | 1.10× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,695.0 | 2,455.0 | 1.10× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 53,866.7 | 49,066.7 | 1.10× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,200.0 | 15,666.6 | 1.10× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 33,366.6 | 1.10× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 15,633.3 | 1.10× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 18,100.0 | 1.10× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,870.0 | 8,974.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,920.0 | 9,018.0 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.1 | 499.9 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,203.5 | 6,546.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,966.7 | 84,466.7 | 1.10× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,640.0 | 1,490.0 | 1.10× faster |
| integer less equal | 1,024 elements, int64 | 449.6 | 408.4 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,433.4 | 84,866.6 | 1.10× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 489.5 | 444.5 | 1.10× faster |
| Contour: read-only buffer | 36 × 2, float64 | 352.5 | 320.0 | 1.10× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,100.0 | 9,168.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,133.3 | 84,533.4 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,223.0 | 6,555.0 | 1.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 488.5 | 443.0 | 1.10× faster |
| fmin.different | 1,024 elements | 520.0 | 471.5 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,366.7 | 41,133.3 | 1.10× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,966.7 | 45,300.0 | 1.10× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 24,540.0 | 22,245.0 | 1.10× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 491.0 | 445.0 | 1.10× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 16,100.0 | 1.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 490.0 | 444.0 | 1.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 490.0 | 444.0 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,122.0 | 9,170.0 | 1.10× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,938.0 | 9,000.0 | 1.10× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,633.4 | 84,766.7 | 1.10× faster |
| exp | 1,024 elements | 2,310.7 | 2,091.5 | 1.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 494.0 | 447.0 | 1.11× faster |
| Contour: read-only buffer | 12 × 2, float64 | 351.5 | 318.0 | 1.11× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 491.5 | 444.5 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,700.0 | 4,250.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 94.0 | 85.0 | 1.11× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 493.5 | 446.0 | 1.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,400.0 | 7,590.0 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,233.3 | 31,833.3 | 1.11× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 533.0 | 481.5 | 1.11× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 490.5 | 443.0 | 1.11× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,968.0 | 9,000.0 | 1.11× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,127.3 | 8,236.4 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,166.7 | 31,733.3 | 1.11× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 493.5 | 445.0 | 1.11× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,136.4 | 8,236.4 | 1.11× faster |
| integer less | 1,024 elements, int64 | 450.3 | 405.8 | 1.11× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 351.8 | 317.0 | 1.11× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,433.3 | 35,533.3 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 94,000.0 | 84,666.7 | 1.11× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 489.5 | 440.5 | 1.11× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 488.5 | 439.0 | 1.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,005.9 | 1,801.6 | 1.11× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,361.9 | 4,814.3 | 1.11× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,472.3 | 1,321.5 | 1.11× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 385.5 | 346.0 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,794.1 | 2,506.6 | 1.11× faster |
| integer greater | 1,024 elements, int64 | 451.2 | 404.4 | 1.12× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,433.4 | 17,416.7 | 1.12× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,466.7 | 17,433.3 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,361.9 | 4,800.0 | 1.12× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,566.7 | 31,833.3 | 1.12× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,233.3 | 31,500.0 | 1.12× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 490.0 | 438.0 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,402.5 | 5,722.0 | 1.12× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 491.0 | 438.5 | 1.12× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 76,966.7 | 68,700.0 | 1.12× faster |
| Array method: transpose | 3 elements | 176.7 | 157.7 | 1.12× faster |
| Array method: tobytes | 3 elements | 82.0 | 73.1 | 1.12× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 494.0 | 440.5 | 1.12× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,600.0 | 68,266.7 | 1.12× faster |
| integer greater equal | 1,024 elements, int64 | 452.3 | 403.0 | 1.12× faster |
| fmin | 1,024 elements | 552.0 | 491.8 | 1.12× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,333.4 | 31,466.7 | 1.12× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,833.3 | 31,900.0 | 1.12× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 40,133.3 | 35,633.3 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 95.7 | 85.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,805.5 | 2,489.1 | 1.13× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,633.3 | 17,416.7 | 1.13× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,343.0 | 26,887.8 | 1.13× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,633.3 | 31,566.7 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 458.3 | 405.9 | 1.13× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,000.0 | 35,433.3 | 1.13× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,148.0 | 8,984.0 | 1.13× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 41,200.0 | 36,466.7 | 1.13× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,033.3 | 68,166.7 | 1.13× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,750.0 | 17,466.7 | 1.13× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 15,700.0 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,010.9 | 1,776.6 | 1.13× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,181.0 | 4,576.2 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 360.5 | 1.13× faster |
| Contour: minimum identical | 16,384 elements | 3,825.0 | 3,375.0 | 1.13× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,666.0 | 3,234.0 | 1.13× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,640.0 | 27,020.0 | 1.13× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 500.0 | 440.5 | 1.14× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,033.3 | 35,266.7 | 1.14× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,313.3 | 2,915.2 | 1.14× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,427.1 | 11,792.5 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,400.0 | 35,466.7 | 1.14× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 506.0 | 444.0 | 1.14× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,433.4 | 35,466.7 | 1.14× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,066.7 | 7,950.0 | 1.14× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,050.0 | 7,933.4 | 1.14× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 501.0 | 439.0 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,219.0 | 4,566.7 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,214.3 | 4,561.9 | 1.14× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 530.0 | 463.5 | 1.14× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 362.0 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 99,200.0 | 86,733.4 | 1.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,037.5 | 7,900.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 178.0 | 155.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 48,128.3 | 42,023.0 | 1.15× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,209.5 | 4,547.6 | 1.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,555.0 | 8,337.5 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 378.5 | 330.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 207.2 | 180.7 | 1.15× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,700.0 | 4,100.0 | 1.15× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,766.7 | 35,533.3 | 1.15× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 78,333.3 | 68,200.1 | 1.15× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,720.8 | 4,104.2 | 1.15× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 395.5 | 343.5 | 1.15× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,433.4 | 35,100.0 | 1.15× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,729.2 | 4,104.2 | 1.15× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,466.7 | 35,100.0 | 1.15× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,900.0 | 35,466.6 | 1.15× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 163,833.4 | 141,966.6 | 1.15× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,741.7 | 4,108.3 | 1.15× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 41,066.7 | 35,566.7 | 1.15× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,533.3 | 35,100.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,832.0 | 1,584.0 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 47,904.7 | 41,414.8 | 1.16× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,416.7 | 8,133.3 | 1.16× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,633.4 | 59,266.7 | 1.16× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 388.0 | 334.8 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,543.7 | 8,218.7 | 1.16× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 579.0 | 498.5 | 1.16× faster |
| Arguments: identity dtype | 512 × 512, int64 | 22,130.0 | 19,045.0 | 1.16× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 389.2 | 334.7 | 1.16× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 337.5 | 290.0 | 1.16× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,600.0 | 118,166.7 | 1.16× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,250.0 | 6,225.0 | 1.16× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 272,600.0 | 234,000.1 | 1.16× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,966.7 | 35,133.3 | 1.17× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,300.0 | 58,566.7 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 273,200.1 | 233,766.7 | 1.17× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 300,900.0 | 257,400.0 | 1.17× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,859.0 | 2,445.0 | 1.17× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,466.7 | 33,733.4 | 1.17× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 386.8 | 330.5 | 1.17× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 138,300.0 | 118,133.3 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 194.0 | 165.5 | 1.17× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 462.5 | 394.5 | 1.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,276.0 | 9,612.8 | 1.17× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 8,874.0 | 7,564.0 | 1.17× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,262.5 | 6,187.5 | 1.17× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,852.1 | 2,429.2 | 1.17× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,533.3 | 8,116.7 | 1.17× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,347.6 | 4,552.4 | 1.17× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,666.6 | 31,200.0 | 1.18× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 31,166.7 | 1.18× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,316.9 | 1,967.7 | 1.18× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,852.1 | 2,420.8 | 1.18× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 80,966.6 | 68,700.0 | 1.18× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,091.7 | 4,316.7 | 1.18× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 537.5 | 455.5 | 1.18× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 460.5 | 390.0 | 1.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,513.8 | 1,281.5 | 1.18× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 8,886.0 | 7,522.0 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,092.6 | 7,692.6 | 1.18× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,665.0 | 8,174.0 | 1.18× faster |
| integer operator.equal | 1,024 elements, int64 | 467.0 | 394.9 | 1.18× faster |
| Contour: bound column add | 1,000 × 2, float64 | 557.5 | 471.0 | 1.18× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,423.8 | 4,576.2 | 1.19× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 72,000.0 | 60,733.3 | 1.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,516.9 | 1,278.5 | 1.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,337.5 | 7,850.0 | 1.19× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,033.6 | 7,593.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 482.7 | 405.6 | 1.19× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 44,007.5 | 36,967.0 | 1.19× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 539.5 | 453.0 | 1.19× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,266.7 | 33,799.9 | 1.19× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,321.5 | 1,947.7 | 1.19× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 164,199.9 | 137,733.3 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,854.2 | 2,393.7 | 1.19× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 166,500.0 | 139,433.3 | 1.19× faster |
| Contour: minimum identical | 10,000 elements | 2,520.0 | 2,110.0 | 1.19× faster |
| searchsorted | 1,024 elements | 9,541.5 | 7,987.2 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 118.0 | 98.7 | 1.19× faster |
| Array method: tolist | 1,024 elements | 9,453.7 | 7,907.9 | 1.20× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 16,633.3 | 1.20× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,533.3 | 33,833.3 | 1.20× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 16,566.7 | 1.20× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,008.3 | 4,175.0 | 1.20× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 324,166.7 | 270,166.7 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.0 | 300.0 | 1.20× faster |
| integer operator.greater | 1,024 elements, int64 | 471.1 | 392.6 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 14,800.0 | 1.20× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,000.0 | 832.5 | 1.20× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,154.5 | 4,290.9 | 1.20× faster |
| integer operator.less equal | 1,024 elements, int64 | 474.9 | 395.2 | 1.20× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,800.0 | 14,800.0 | 1.20× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,172.7 | 4,300.0 | 1.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,012.5 | 1,672.7 | 1.20× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 82,333.3 | 68,400.1 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 140.2 | 116.5 | 1.20× faster |
| Arguments: sort axis | 512 × 3, float64 | 17,220.0 | 14,300.0 | 1.20× faster |
| Arguments: interp boundaries | 512 elements | 1,945.0 | 1,615.0 | 1.20× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 44,031.0 | 36,560.0 | 1.20× faster |
| integer operator.less | 1,024 elements, int64 | 477.2 | 396.2 | 1.20× faster |
| integer operator.greater equal | 1,024 elements, int64 | 472.9 | 392.6 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,479.8 | 3,717.5 | 1.21× faster |
| hypot | 1,024 elements | 3,048.5 | 2,529.6 | 1.21× faster |
| Array method: reshape | 1,024 elements | 151.2 | 125.4 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,316.9 | 1,920.0 | 1.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,890.9 | 5,709.1 | 1.21× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,733.3 | 32,900.0 | 1.21× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,731.8 | 4,741.8 | 1.21× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,330.8 | 1,921.5 | 1.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,300.0 | 7,662.5 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,966.7 | 4,091.7 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,115.5 | 217,429.3 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,998.4 | 1,642.2 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,507.0 | 205,006.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,300.1 | 1.22× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,870.8 | 2,356.3 | 1.22× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 573.5 | 470.0 | 1.22× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.5 | 208.5 | 1.22× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,621.5 | 204,347.5 | 1.22× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,133.3 | 32,833.3 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 526.5 | 430.5 | 1.22× faster |
| unique | 1,024 elements | 12,466.5 | 10,188.0 | 1.22× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,366.7 | 32,966.6 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 528.7 | 430.9 | 1.23× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,002.5 | 816.5 | 1.23× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 624,100.0 | 506,833.4 | 1.23× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 79,600.0 | 64,600.0 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,041.5 | 2,467.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,000.0 | 60,833.3 | 1.23× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,333.4 | 14,866.7 | 1.23× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,966.7 | 62,400.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,082.8 | 1,688.3 | 1.23× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,845.8 | 2,306.3 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,338.0 | 7,564.0 | 1.23× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,729.2 | 1,400.0 | 1.24× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 329,333.4 | 266,633.3 | 1.24× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,342.0 | 7,562.0 | 1.24× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,222.7 | 989.7 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,050.0 | 1,657.8 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,026.5 | 1,638.0 | 1.24× faster |
| integer operator.not equal | 1,024 elements, int64 | 489.0 | 395.2 | 1.24× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,376.0 | 7,578.0 | 1.24× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 326,633.3 | 263,933.3 | 1.24× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,330.0 | 7,538.0 | 1.24× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,852.1 | 2,304.2 | 1.24× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,056.0 | 2,468.5 | 1.24× faster |
| where | 1,024 elements | 1,142.6 | 922.8 | 1.24× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,850.0 | 2,300.0 | 1.24× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 324,933.3 | 261,966.7 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,722.7 | 7,837.5 | 1.24× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,372.0 | 7,554.0 | 1.24× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,854.2 | 2,300.0 | 1.24× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 7,516.7 | 1.24× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,027.3 | 5,654.5 | 1.24× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 295.3 | 237.5 | 1.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,512.5 | 7,650.0 | 1.24× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,833.3 | 61,766.6 | 1.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,933.3 | 18,433.3 | 1.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 270,945.5 | 217,592.7 | 1.25× faster |
| isinf | 1,024 elements | 463.5 | 372.0 | 1.25× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,133.4 | 35,400.0 | 1.25× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,374.0 | 7,516.0 | 1.25× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,300.0 | 14,666.7 | 1.25× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 255,420.2 | 204,605.2 | 1.25× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 77,033.3 | 61,700.0 | 1.25× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 174,533.3 | 139,733.3 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 499.9 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,452.0 | 7,560.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,723.0 | 1,375.5 | 1.25× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,416.7 | 7,516.7 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,746.5 | 2,989.1 | 1.25× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,321.5 | 1,850.8 | 1.25× faster |
| determinant | 32 × 32 | 6,381.6 | 5,085.3 | 1.25× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,321.5 | 1,849.2 | 1.26× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,326.2 | 1,850.8 | 1.26× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 175,600.0 | 139,700.0 | 1.26× faster |
| linalg.det | 32 × 32 | 6,391.1 | 5,084.0 | 1.26× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,329.2 | 1,850.8 | 1.26× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 300.0 | 238.3 | 1.26× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 336,700.0 | 267,133.3 | 1.26× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 80,600.0 | 63,900.0 | 1.26× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 80,600.0 | 63,900.0 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,336.7 | 1,059.6 | 1.26× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,700.0 | 35,400.0 | 1.26× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 78,100.0 | 61,833.4 | 1.26× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,927.3 | 5,481.8 | 1.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,887.5 | 8,612.5 | 1.26× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,725.0 | 7,687.5 | 1.27× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 6,490.0 | 1.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,295.5 | 8,125.5 | 1.27× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,321.0 | 8,142.5 | 1.27× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,233.3 | 35,633.3 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,633.3 | 35,933.3 | 1.27× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,687.5 | 7,625.0 | 1.27× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 174,833.3 | 137,600.0 | 1.27× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 82,466.7 | 64,900.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,209.1 | 5,672.7 | 1.27× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,009.2 | 1,580.0 | 1.27× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,250.0 | 5,700.0 | 1.27× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 31,466.7 | 24,733.3 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 699.9 | 550.1 | 1.27× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,275.0 | 5,712.5 | 1.27× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,432.0 | 1,124.0 | 1.27× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 339,866.7 | 266,700.1 | 1.27× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,300.0 | 18,283.3 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.7 | 76.7 | 1.27× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,028.6 | 2,376.2 | 1.27× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,023.8 | 2,371.4 | 1.28× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 83,100.1 | 65,100.0 | 1.28× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,000.5 | 783.5 | 1.28× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,433.4 | 35,500.0 | 1.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,812.5 | 7,662.5 | 1.28× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 456.0 | 356.0 | 1.28× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 456.5 | 356.0 | 1.28× faster |
| Contour: minimum identical | 4,096 elements | 1,154.2 | 900.0 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,434.0 | 1,118.0 | 1.28× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 74,266.6 | 57,866.6 | 1.28× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,004.0 | 782.0 | 1.28× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,844.7 | 2,993.0 | 1.28× faster |
| Array method: ravel | 3 elements | 98.6 | 76.7 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,154.5 | 5,563.6 | 1.29× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,200.0 | 35,100.0 | 1.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,845.3 | 2,982.4 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 306.3 | 237.5 | 1.29× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 3,866.7 | 1.30× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,758.3 | 2,129.2 | 1.30× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,766.7 | 2,133.3 | 1.30× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,833.4 | 63,866.7 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,372.7 | 5,681.8 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 181,100.0 | 139,500.0 | 1.30× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,800.0 | 7,548.0 | 1.30× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 340,166.7 | 261,633.3 | 1.30× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,016.7 | 3,858.3 | 1.30× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,300.0 | 14,066.7 | 1.30× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 80,700.0 | 61,966.7 | 1.30× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,016.7 | 3,850.0 | 1.30× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,812.0 | 7,526.0 | 1.30× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,300.0 | 10,200.0 | 1.30× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,225.0 | 10,137.5 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,066.6 | 57,500.0 | 1.31× faster |
| fmax | 1,024 elements | 545.7 | 418.0 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,154.5 | 5,472.7 | 1.31× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,933.4 | 35,133.3 | 1.31× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 180,233.3 | 137,833.3 | 1.31× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,950.0 | 8,362.5 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,181.8 | 5,481.8 | 1.31× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,555.5 | 4,988.5 | 1.31× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,416.5 | 152,469.5 | 1.31× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,966.6 | 17,466.7 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,494.7 | 3,414.5 | 1.32× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,476.9 | 1,121.5 | 1.32× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 648,133.4 | 492,066.7 | 1.32× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,616.7 | 14,133.3 | 1.32× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,679.5 | 7,334.7 | 1.32× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,500.0 | 5,672.7 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,324.2 | 2,509.4 | 1.32× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,084.0 | 1,572.0 | 1.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,589.0 | 4,967.2 | 1.33× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,078.0 | 1,566.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,700.0 | 34,433.3 | 1.33× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 81,866.7 | 61,666.7 | 1.33× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.0 | 335.0 | 1.33× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 670,933.4 | 505,000.0 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 439,785.2 | 330,867.7 | 1.33× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,564.0 | 10,204.5 | 1.33× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 609.5 | 458.5 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 733.5 | 551.5 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 442,137.0 | 332,419.3 | 1.33× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,675.0 | 8,025.0 | 1.33× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,090.0 | 1,570.0 | 1.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 288,937.7 | 216,937.3 | 1.33× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 442,928.5 | 332,447.8 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,433.3 | 15,333.4 | 1.33× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,390.9 | 5,545.5 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,743.4 | 1,307.8 | 1.33× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,381.8 | 5,536.4 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,300.0 | 17,450.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 290,381.3 | 217,244.0 | 1.34× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,730.7 | 15,495.3 | 1.34× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.0 | 331.0 | 1.34× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,776.5 | 10,281.0 | 1.34× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,078.0 | 1,550.0 | 1.34× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.5 | 330.5 | 1.34× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,200.0 | 2,380.0 | 1.34× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 664,733.4 | 494,233.3 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 58,866.7 | 43,700.0 | 1.35× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,233.3 | 32,833.4 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.5 | 80.5 | 1.35× faster |
| Contour: column slice add | 1,000 × 2, float64 | 805.5 | 597.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 58,966.7 | 43,700.1 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,728.5 | 1,280.9 | 1.35× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 188,500.0 | 139,633.3 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,534.5 | 3,358.8 | 1.35× faster |
| isnan | 1,024 elements | 462.3 | 342.2 | 1.35× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 446,456.0 | 330,537.5 | 1.35× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 86,400.0 | 63,966.6 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,166.7 | 43,766.7 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,337.5 | 4,687.5 | 1.35× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,937.5 | 8,087.5 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,500.0 | 15,133.3 | 1.35× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 193,700.0 | 142,900.0 | 1.36× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 888.0 | 655.0 | 1.36× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 445.0 | 328.0 | 1.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 15,133.3 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,217.2 | 1,632.8 | 1.36× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,140,200.0 | 1,575,380.0 | 1.36× faster |
| Contour: isfinite all | 2,048 elements | 976.3 | 718.6 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,666.7 | 15,200.0 | 1.36× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 88,066.6 | 64,766.7 | 1.36× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,800.1 | 35,133.4 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,644.5 | 3,412.7 | 1.36× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 46,433.3 | 34,100.0 | 1.36× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 89,066.6 | 65,400.0 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,533.3 | 44,433.3 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 673,133.3 | 493,333.4 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 481,561.3 | 352,590.7 | 1.37× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,387.5 | 4,675.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,800.0 | 43,766.7 | 1.37× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,337.5 | 4,637.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 58,833.4 | 43,000.0 | 1.37× faster |
| squared length | 16,384 values, packed bool | 784.7 | 573.5 | 1.37× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 45,033.3 | 32,900.0 | 1.37× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 89,433.4 | 65,333.4 | 1.37× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,275.0 | 9,687.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,933.3 | 43,000.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,866.6 | 42,933.3 | 1.37× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 359,533.3 | 262,133.3 | 1.37× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 366,633.4 | 266,900.0 | 1.37× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,099.9 | 800.0 | 1.37× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,674.5 | 1,217.2 | 1.38× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,766.6 | 23,800.0 | 1.38× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,246.0 | 11,072.5 | 1.38× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,237.5 | 9,612.5 | 1.38× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,555.4 | 6,922.9 | 1.38× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 49,566.7 | 35,900.0 | 1.38× faster |
| count nonzero | 16,384 values, packed bool | 783.0 | 567.0 | 1.38× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,769.0 | 51,934.0 | 1.38× faster |
| Array method: reshape | 3 elements | 151.6 | 109.7 | 1.38× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,000.0 | 39,733.3 | 1.38× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,035.0 | 747.0 | 1.39× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,222.7 | 881.4 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,413.2 | 1,018.7 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,234.8 | 1,610.9 | 1.39× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 49,647.0 | 35,781.5 | 1.39× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,570.0 | 6,174.5 | 1.39× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,572.5 | 6,174.0 | 1.39× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,041.0 | 749.0 | 1.39× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,300.5 | 1,654.0 | 1.39× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 488,505.7 | 351,162.0 | 1.39× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 491,326.7 | 352,950.5 | 1.39× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 496,100.0 | 356,060.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 60,033.3 | 43,033.4 | 1.40× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,475.0 | 4,637.5 | 1.40× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,675.0 | 6,208.3 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,409.5 | 5,296.5 | 1.40× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 491,246.0 | 351,114.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,899.2 | 4,213.7 | 1.40× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,503.3 | 11,783.3 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,910.0 | 4,219.5 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,500.0 | 14,633.3 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,414.7 | 5,286.2 | 1.40× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 91,033.3 | 64,866.7 | 1.40× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 542.0 | 385.2 | 1.41× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,041.7 | 2,870.8 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,566.6 | 14,600.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,633.3 | 14,600.0 | 1.41× faster |
| iterable | 3 elements | 106.0 | 75.0 | 1.41× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,633.3 | 6,108.3 | 1.41× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 49,400.0 | 34,933.4 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,163.6 | 5,763.6 | 1.42× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,684.1 | 11,757.7 | 1.42× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,181.8 | 5,763.6 | 1.42× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 355.0 | 250.0 | 1.42× faster |
| Arguments: bincount minlength | 512 elements | 980.0 | 690.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 1,900.1 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.1 | 1,900.1 | 1.42× faster |
| float64 | scalar 3 | 111.0 | 78.0 | 1.42× faster |
| float64 | scalar 1,024 | 111.0 | 78.0 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,534.6 | 1,078.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.4 | 14,633.3 | 1.42× faster |
| iterable | 1,024 elements | 105.7 | 74.2 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,601.5 | 32,702.0 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 239,161.8 | 167,755.5 | 1.43× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 91,066.7 | 63,866.7 | 1.43× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,794.9 | 11,777.0 | 1.43× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,493.7 | 2,444.0 | 1.43× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,895.8 | 2,025.0 | 1.43× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,118.0 | 9,867.0 | 1.43× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 377,500.0 | 263,766.6 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,466.7 | 14,300.0 | 1.43× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 47,566.7 | 33,200.0 | 1.43× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,062.5 | 2,833.3 | 1.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,633.3 | 33,200.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,799.9 | 1,950.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 14,300.0 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 404.3 | 281.0 | 1.44× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,312.0 | 5,082.5 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,381.8 | 5,818.2 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,381.8 | 5,818.2 | 1.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,800.0 | 6,800.0 | 1.44× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 47,633.3 | 33,033.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,633.3 | 14,300.0 | 1.44× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,229.5 | 25,775.0 | 1.44× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,408.6 | 2,359.4 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,866.7 | 33,800.0 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,662.0 | 5,982.5 | 1.45× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,023.6 | 11,754.6 | 1.45× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,402.0 | 2,346.9 | 1.45× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,368.0 | 5,082.0 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,733.3 | 14,300.0 | 1.45× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,155.3 | 4,931.5 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,586.3 | 4,536.5 | 1.45× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 428,300.0 | 294,900.0 | 1.45× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,341.5 | 1,610.8 | 1.45× faster |
| argmax | 1,024 elements | 1,209.5 | 831.5 | 1.45× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,062.5 | 2,791.7 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,620.5 | 4,547.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.3 | 34,900.0 | 1.46× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 767.7 | 527.0 | 1.46× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,158.3 | 5,600.0 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,466.7 | 35,266.7 | 1.46× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 740.0 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,628.0 | 4,534.7 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,095.8 | 2,800.0 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,966.6 | 34,833.3 | 1.46× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,247.0 | 4,945.5 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,561.7 | 3,112.8 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,635.5 | 3,160.2 | 1.47× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,422.3 | 2,332.8 | 1.47× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,100.0 | 33,433.3 | 1.47× faster |
| bincount | 1,024 elements | 1,562.7 | 1,064.0 | 1.47× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,727.1 | 1,175.0 | 1.47× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 391,600.0 | 266,266.7 | 1.47× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,327,360.0 | 1,581,840.0 | 1.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,650.5 | 4,518.3 | 1.47× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 367.3 | 249.2 | 1.47× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,663.5 | 4,518.0 | 1.47× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 305.0 | 1.48× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,285.8 | 6,962.0 | 1.48× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,851.5 | 9,365.8 | 1.48× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,716.8 | 4,534.3 | 1.48× faster |
| signbit | 1,024 elements | 424.8 | 286.5 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,366.6 | 13,733.3 | 1.48× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,739.6 | 1,172.9 | 1.48× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,083.3 | 5,450.0 | 1.48× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,253.2 | 6,910.0 | 1.48× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,259.2 | 6,910.4 | 1.48× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,801.8 | 2,560.3 | 1.48× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,350.8 | 4,941.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.3 | 13,733.4 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.7 | 128.0 | 1.49× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,786.5 | 19,984.7 | 1.49× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,127.0 | 8,131.5 | 1.49× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,091.7 | 5,425.0 | 1.49× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 194.0 | 130.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,500.0 | 13,733.3 | 1.49× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 279,700.0 | 187,340.0 | 1.49× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,641.7 | 5,783.3 | 1.49× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,954.6 | 3,309.1 | 1.50× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,981.8 | 3,327.3 | 1.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,633.3 | 13,766.7 | 1.50× faster |
| zeros | 1,024 elements | 244.5 | 163.1 | 1.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,700.0 | 3,133.4 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 240.0 | 160.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,363.7 | 4,909.1 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.1 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 300.1 | 200.0 | 1.50× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,381.8 | 4,918.2 | 1.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,685.5 | 51,746.0 | 1.50× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,459.0 | 6,966.2 | 1.50× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,750.0 | 5,825.0 | 1.50× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,222.5 | 6,135.0 | 1.50× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 489.0 | 325.0 | 1.50× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,550.0 | 1,030.0 | 1.50× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 216.0 | 143.5 | 1.51× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 292,240.0 | 193,960.0 | 1.51× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,287.5 | 6,825.0 | 1.51× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 488.5 | 324.0 | 1.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,466.0 | 971.8 | 1.51× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,000.0 | 6,627.3 | 1.51× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,493.2 | 6,950.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,981.8 | 6,609.1 | 1.51× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,516.3 | 9,611.2 | 1.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 390,733.3 | 258,666.7 | 1.51× faster |
| unravel index | 1,024 elements | 1,993.2 | 1,318.3 | 1.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 258,340.0 | 170,640.0 | 1.51× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,030.5 | 2,661.5 | 1.51× faster |
| ptp | 1,024 elements | 1,756.2 | 1,159.2 | 1.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 258,780.0 | 170,780.0 | 1.52× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 493.5 | 325.0 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 259,240.0 | 170,720.0 | 1.52× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 199,980.0 | 131,560.0 | 1.52× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,572.7 | 4,963.6 | 1.53× faster |
| where(condition): 1d | 8 elements | 290.0 | 190.0 | 1.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 260,860.0 | 170,860.0 | 1.53× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,218.2 | 6,690.9 | 1.53× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,133.3 | 5,325.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,479.2 | 968.0 | 1.53× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,385.5 | 6,140.5 | 1.53× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,612.5 | 6,937.5 | 1.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.2 | 3,081.8 | 1.53× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,312.5 | 2,816.7 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,218.2 | 6,672.7 | 1.53× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 66,966.7 | 43,700.0 | 1.53× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,299.9 | 1,499.9 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 96,833.3 | 63,133.3 | 1.53× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,727.3 | 3,081.8 | 1.53× faster |
| Array method: astype | 3 elements | 212.8 | 138.7 | 1.53× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,662.5 | 6,912.5 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 1,750.0 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,254.5 | 9,236.3 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,272.7 | 9,245.5 | 1.54× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,246.0 | 26,053.5 | 1.54× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,525.0 | 6,812.5 | 1.54× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,909.1 | 5,118.2 | 1.55× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,800.0 | 5,045.5 | 1.55× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 502.5 | 325.0 | 1.55× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 310.5 | 200.8 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,245.4 | 9,200.0 | 1.55× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,927.3 | 5,118.2 | 1.55× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,425.0 | 920.0 | 1.55× faster |
| isfinite | 3 elements | 284.2 | 183.5 | 1.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,254.5 | 9,200.0 | 1.55× faster |
| sqrt | 1,024 elements | 623.4 | 401.6 | 1.55× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,834.0 | 1,180.4 | 1.55× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,835.1 | 1,180.4 | 1.55× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,672.7 | 4,927.3 | 1.56× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,825.0 | 6,950.0 | 1.56× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.0 | 188.5 | 1.56× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,881.8 | 3,127.3 | 1.56× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,009.1 | 5,127.3 | 1.56× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,009.1 | 5,118.2 | 1.56× faster |
| nvarray | 1,024 elements | 243.0 | 155.2 | 1.57× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,300.0 | 2,745.8 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 97,366.7 | 62,133.3 | 1.57× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.0 | 190.7 | 1.57× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 315.5 | 201.0 | 1.57× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.5 | 202.3 | 1.57× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,054.6 | 5,127.3 | 1.57× faster |
| Arguments: empty dtype | 512 × 3, int64 | 220.0 | 140.0 | 1.57× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,900.0 | 3,118.2 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 699.9 | 1.57× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,555.9 | 1,625.8 | 1.57× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,081.8 | 5,127.3 | 1.58× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,375.0 | 2,775.0 | 1.58× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,472.3 | 933.8 | 1.58× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,378.9 | 1,508.6 | 1.58× faster |
| divmod | 1,024 elements | 7,889.0 | 5,001.5 | 1.58× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 11,125.0 | 7,050.0 | 1.58× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,163.7 | 2,635.2 | 1.58× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 811.8 | 513.7 | 1.58× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,166.7 | 5,166.7 | 1.58× faster |
| take | 1,024 elements | 2,480.5 | 1,569.3 | 1.58× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,100.0 | 5,116.7 | 1.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 24,200.0 | 1.58× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,390.5 | 5,928.0 | 1.58× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,476.9 | 932.3 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,671.4 | 5,471.4 | 1.58× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,854.6 | 4,954.5 | 1.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 706.2 | 445.3 | 1.59× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 321.2 | 202.5 | 1.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,890.9 | 4,972.7 | 1.59× faster |
| Contour: minimum identical | 2,048 elements | 800.0 | 504.1 | 1.59× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,108.3 | 5,108.3 | 1.59× faster |
| Output reuse: prod **Below 2.0×** | 512 × 3, float64 | 3,845.5 | 2,420.0 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 197,340.0 | 124,000.0 | 1.59× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,450.0 | 2,795.8 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 378.1 | 237.5 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 378.1 | 237.5 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,714.3 | 5,471.5 | 1.59× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,150.0 | 5,116.7 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 96,366.7 | 60,500.0 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,418.2 | 5,909.1 | 1.59× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 313.8 | 196.8 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,436.4 | 5,909.1 | 1.60× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 788,700.0 | 493,833.3 | 1.60× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,427.5 | 15,917.2 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,018.2 | 5,018.2 | 1.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 500.1 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.1 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,826.8 | 1,141.2 | 1.60× faster |
| minimum | 1,024 elements | 503.9 | 314.8 | 1.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,027.5 | 5,013.5 | 1.60× faster |
| maximum | 1,024 elements | 506.2 | 315.8 | 1.60× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,040.5 | 5,009.5 | 1.61× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,495.8 | 2,800.0 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 742.2 | 461.7 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,627.3 | 5,981.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,628.6 | 5,357.1 | 1.61× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,136.5 | 705.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,800.0 | 5,457.2 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,609.1 | 5,954.5 | 1.61× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.5 | 190.7 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.3 | 177.5 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,928.6 | 5,514.3 | 1.62× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 223,906.0 | 138,274.8 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,685.7 | 5,357.1 | 1.62× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,575.0 | 2,820.8 | 1.62× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,231.0 | 1,992.0 | 1.62× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,508.3 | 2,775.0 | 1.62× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 835.5 | 514.0 | 1.63× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,566.7 | 2,808.3 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,253.3 | 11,816.1 | 1.63× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 301.5 | 185.0 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,757.2 | 5,371.4 | 1.63× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 387.5 | 237.5 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 740.6 | 453.9 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,156.6 | 1,934.0 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,179.5 | 11,741.4 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.1 | 550.1 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,169.9 | 1,936.3 | 1.64× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,282.2 | 783.2 | 1.64× faster |
| nvarray | 3 elements | 133.3 | 81.3 | 1.64× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 397.8 | 241.8 | 1.65× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,362.8 | 11,764.9 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,914.3 | 5,414.3 | 1.65× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 40,600.0 | 24,633.3 | 1.65× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,386.8 | 11,757.0 | 1.65× faster |
| arange: integer step float dtype | 10,000 elements | 3,438.3 | 2,084.5 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,766.7 | 57,433.3 | 1.65× faster |
| Contour: same column | 10,000 × 2, float64 | 165.0 | 100.0 | 1.65× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,291.5 | 1,993.0 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,904.2 | 1,758.3 | 1.65× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 282,673.0 | 170,862.7 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,933.4 | 57,333.4 | 1.66× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,247,980.0 | 1,353,800.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,512.5 | 4,512.5 | 1.66× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| prod | 1,024 elements | 2,179.8 | 1,306.2 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 94,033.4 | 56,333.4 | 1.67× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,519.1 | 1,508.6 | 1.67× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,328.9 | 1,394.5 | 1.67× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 16,421.0 | 9,830.5 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,017.2 | 1,206.3 | 1.67× faster |
| arange: float stop | 10,000 elements | 3,464.5 | 2,069.8 | 1.67× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 402.8 | 240.5 | 1.67× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,816.7 | 2,875.0 | 1.68× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 392.5 | 234.2 | 1.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,820.8 | 2,875.0 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 697,920.0 | 415,920.0 | 1.68× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 827,966.6 | 492,833.3 | 1.68× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,800.0 | 24,266.7 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,626.0 | 2,156.0 | 1.68× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,441.5 | 2,639.8 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,575.0 | 4,500.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,385.5 | 1,416.3 | 1.68× faster |
| empty | 3 elements | 132.4 | 78.6 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 701,120.0 | 416,020.0 | 1.69× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 727.0 | 431.3 | 1.69× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,645.4 | 5,127.3 | 1.69× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,663.6 | 5,136.3 | 1.69× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,910.0 | 44,403.0 | 1.69× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,349.2 | 1,390.8 | 1.69× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 290.0 | 171.2 | 1.69× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,761.3 | 7,534.0 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 100,766.7 | 59,466.7 | 1.69× faster |
| frombuffer.writable | 3 elements | 172.0 | 101.5 | 1.69× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,502.0 | 2,655.8 | 1.70× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,809.1 | 5,190.9 | 1.70× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,333.4 | 55,566.7 | 1.70× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 233,240.0 | 137,360.0 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 96,166.7 | 56,633.3 | 1.70× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,274.0 | 750.0 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.0 | 164.7 | 1.70× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,950.0 | 2,912.5 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.3 | 329.0 | 1.70× faster |
| arange: fractional step | 10,000 elements | 3,508.3 | 2,059.5 | 1.70× faster |
| sqrt out **Below 2.0×** | 512 elements | 460.0 | 270.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 714.8 | 419.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 31,600.0 | 18,533.4 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.0 | 173.0 | 1.71× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,275.0 | 747.5 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 702.3 | 411.7 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 711.7 | 417.2 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,762.5 | 4,550.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 172.7 | 101.3 | 1.71× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,032.5 | 13,499.5 | 1.71× faster |
| arange: descending float | 10,000 elements | 3,508.5 | 2,055.7 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,025.4 | 1,186.7 | 1.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,631.0 | 1,540.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,600.0 | 18,500.0 | 1.71× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,910.5 | 170,877.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,687.5 | 4,500.0 | 1.71× faster |
| zeros | 3 elements | 134.3 | 78.6 | 1.71× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,900.0 | 2,866.7 | 1.71× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 381.7 | 223.2 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,462.5 | 4,362.5 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,935.2 | 1,131.3 | 1.71× faster |
| arange: integer step float dtype | 576 elements | 501.5 | 293.0 | 1.71× faster |
| less equal | 1,024 elements | 607.3 | 354.4 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,393.4 | 1,395.3 | 1.72× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 283.5 | 165.2 | 1.72× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 117,218.0 | 68,324.0 | 1.72× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 379.0 | 220.8 | 1.72× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,900.0 | 24,400.0 | 1.72× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 410.2 | 238.8 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,700.0 | 18,433.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 31,833.4 | 18,500.0 | 1.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,660.5 | 1,544.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,933.3 | 18,533.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,533.3 | 18,300.0 | 1.72× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.0 | 189.7 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 299.5 | 173.8 | 1.72× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,838.1 | 1,066.0 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 702.0 | 407.0 | 1.72× faster |
| Contour: same column | 40 × 2, float64 | 157.0 | 91.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,700.0 | 18,366.7 | 1.73× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,826.0 | 2,215.5 | 1.73× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,899.9 | 1,099.9 | 1.73× faster |
| Contour: same column | 1,000 × 2, float64 | 156.5 | 90.5 | 1.73× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,715.5 | 2,148.5 | 1.73× faster |
| not equal | 1,024 elements | 608.9 | 352.0 | 1.73× faster |
| integer power | 3 elements, int64 | 264.7 | 153.0 | 1.73× faster |
| integer pow | 3 elements, int64 | 264.9 | 153.1 | 1.73× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 328.0 | 189.5 | 1.73× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,233.3 | 24,400.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 31,733.3 | 18,333.3 | 1.73× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,845.4 | 1,066.0 | 1.73× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.0 | 186.0 | 1.73× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 334.3 | 193.0 | 1.73× faster |
| less | 1,024 elements | 610.0 | 352.0 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,885.0 | 6,273.5 | 1.74× faster |
| equal | 1,024 elements | 609.1 | 350.9 | 1.74× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.5 | 187.5 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 333.5 | 192.0 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,537.5 | 4,337.5 | 1.74× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.5 | 189.5 | 1.74× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.5 | 188.2 | 1.74× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 120,036.0 | 68,944.0 | 1.74× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 379.0 | 217.5 | 1.74× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 389.5 | 223.5 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,635.9 | 1,512.5 | 1.74× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 775.0 | 444.5 | 1.74× faster |
| frombuffer | 1,024 elements | 174.0 | 99.7 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,700.0 | 4,412.5 | 1.75× faster |
| greater | 1,024 elements | 612.3 | 350.8 | 1.75× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.0 | 186.7 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.0 | 185.5 | 1.75× faster |
| frombuffer | 3 elements | 174.2 | 99.7 | 1.75× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 325.5 | 186.2 | 1.75× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 420.0 | 240.3 | 1.75× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,882.0 | 2,220.5 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.7 | 189.7 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,587.5 | 4,337.5 | 1.75× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,996.5 | 6,282.5 | 1.75× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,590.0 | 2,050.0 | 1.75× faster |
| greater equal | 1,024 elements | 612.6 | 349.8 | 1.75× faster |
| count nonzero | 3 elements | 223.5 | 127.5 | 1.75× faster |
| arange: bool | 1 elements | 218.3 | 124.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,400.0 | 7,071.4 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,400.0 | 7,071.4 | 1.75× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 530.0 | 1.75× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,046.0 | 6,294.4 | 1.75× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 333.0 | 189.7 | 1.75× faster |
| square | 1,024 elements | 464.7 | 264.7 | 1.76× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 334.0 | 190.2 | 1.76× faster |
| Arguments: unravel index order | 8 coordinates, F order | 673.7 | 383.7 | 1.76× faster |
| interp.periodic | 1,024 elements | 25,867.2 | 14,727.5 | 1.76× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 796.1 | 453.1 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,945.3 | 1,107.0 | 1.76× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,979.2 | 2,833.3 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,457.2 | 7,085.7 | 1.76× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,736.4 | 4,400.0 | 1.76× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 328.0 | 186.5 | 1.76× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,149.0 | 4,063.5 | 1.76× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 795.3 | 452.0 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.3 | 168.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,500.0 | 7,085.7 | 1.76× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,528.6 | 7,100.0 | 1.76× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 170.0 | 1.76× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,987.5 | 2,825.0 | 1.77× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.3 | 169.5 | 1.77× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 415.5 | 235.3 | 1.77× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,216.5 | 688.7 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 741.8 | 418.7 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,657.1 | 7,142.8 | 1.77× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,296.5 | 1,295.3 | 1.77× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 304.2 | 171.5 | 1.77× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,809.1 | 4,400.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,557.1 | 7,071.4 | 1.78× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 267.5 | 150.5 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 246,223.7 | 138,448.7 | 1.78× faster |
| arange: float dtype | 10,000 elements | 3,448.5 | 1,939.0 | 1.78× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,657.1 | 7,114.3 | 1.78× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,228.9 | 689.7 | 1.78× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 429.0 | 240.7 | 1.78× faster |
| Column-major output: add | 15 × 9, float64, transposed | 370.0 | 207.5 | 1.78× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 304.3 | 170.5 | 1.78× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 228,880.0 | 128,220.0 | 1.79× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 366.0 | 205.0 | 1.79× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 368.0 | 206.0 | 1.79× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,909.1 | 4,427.3 | 1.79× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 307.8 | 172.2 | 1.79× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.2 | 188.7 | 1.79× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,918.2 | 4,427.3 | 1.79× faster |
| copysign | 1,024 elements | 736.3 | 411.2 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.5 | 131.5 | 1.79× faster |
| Column-major output: square | 15 × 9, float64, transposed | 343.0 | 191.5 | 1.79× faster |
| arange: bool | 2 elements | 222.2 | 124.0 | 1.79× faster |
| squared length | 128 values, stepped bool | 251.0 | 140.0 | 1.79× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 520.0 | 290.0 | 1.79× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 304.5 | 169.7 | 1.79× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 277.8 | 154.8 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,463.7 | 1,928.9 | 1.80× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 412.7 | 229.7 | 1.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,162.5 | 5,100.0 | 1.80× faster |
| ravel multi index | 1,024 elements | 3,714.0 | 2,067.0 | 1.80× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 206.0 | 114.5 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 591.5 | 328.7 | 1.80× faster |
| Column-major output: add | 15 × 9, int64, transposed | 369.8 | 205.5 | 1.80× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 369.8 | 205.5 | 1.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 899.9 | 500.1 | 1.80× faster |
| in-place true divide | 1,024 elements | 899.9 | 500.1 | 1.80× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,517.0 | 1,954.5 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 382.0 | 212.0 | 1.80× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 431.3 | 239.2 | 1.80× faster |
| Arguments: ones dtype | 512 × 3, int64 | 920.0 | 510.0 | 1.80× faster |
| Column-major output: add | 16 × 8, float64, transposed | 372.8 | 206.5 | 1.81× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 352.3 | 195.0 | 1.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,785.0 | 22,019.0 | 1.81× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 377.8 | 208.8 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 249.7 | 137.7 | 1.81× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 919,700.1 | 506,933.4 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 739.8 | 407.4 | 1.82× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 576.3 | 317.2 | 1.82× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,559.5 | 13,518.0 | 1.82× faster |
| empty | 1,024 elements | 154.8 | 85.1 | 1.82× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,824.7 | 1,002.1 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.5 | 221.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,474.2 | 1,906.2 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,700.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,099.9 | 1,699.9 | 1.82× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,548.0 | 9,072.0 | 1.82× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 252,120.0 | 138,020.0 | 1.83× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,653.8 | 27,685.3 | 1.83× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 371.5 | 203.0 | 1.83× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 353.3 | 193.0 | 1.83× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 256.7 | 140.3 | 1.83× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 373.0 | 203.8 | 1.83× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 349.7 | 191.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 2,042.1 | 1,114.6 | 1.83× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.3 | 195.5 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.2 | 423.4 | 1.83× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 379.0 | 206.8 | 1.83× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 280.5 | 153.0 | 1.83× faster |
| argmin | 1,024 elements | 1,220.8 | 665.5 | 1.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,955,980.0 | 2,701,060.0 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 450.0 | 245.3 | 1.83× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 284.0 | 154.7 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,713.5 | 13,444.0 | 1.84× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 402.0 | 218.5 | 1.84× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 374.0 | 203.3 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 550.5 | 299.0 | 1.84× faster |
| Column-major output: square | 16 × 8, float64, transposed | 350.8 | 190.5 | 1.84× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 381.2 | 207.0 | 1.84× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 378.5 | 205.5 | 1.84× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,771.4 | 2,590.5 | 1.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,325.0 | 5,062.5 | 1.84× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,559.4 | 1,388.3 | 1.84× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,860.0 | 2,635.5 | 1.84× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 381.8 | 207.0 | 1.84× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 380.0 | 206.0 | 1.84× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 352.0 | 190.7 | 1.85× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,575.0 | 5,187.5 | 1.85× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.5 | 198.0 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,747.6 | 2,571.4 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 401.7 | 217.5 | 1.85× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 349.8 | 189.3 | 1.85× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 402.5 | 217.7 | 1.85× faster |
| Column-major output: add | 16 × 8, int64, transposed | 376.2 | 203.5 | 1.85× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 368.5 | 199.3 | 1.85× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 371.5 | 200.8 | 1.85× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.3 | 190.8 | 1.85× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 734.8 | 396.7 | 1.85× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 378.0 | 204.0 | 1.85× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 378.0 | 204.0 | 1.85× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.3 | 192.3 | 1.85× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 357.8 | 193.0 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,828.6 | 2,604.8 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,207.0 | 1,189.1 | 1.86× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.0 | 191.8 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 354.0 | 190.5 | 1.86× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 381.0 | 205.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 541.8 | 291.3 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 359.0 | 193.0 | 1.86× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.5 | 186.7 | 1.86× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 737.0 | 396.0 | 1.86× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 250.5 | 134.5 | 1.86× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 380.0 | 204.0 | 1.86× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 380.0 | 204.0 | 1.86× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.0 | 197.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 5,062.5 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 757.4 | 406.3 | 1.86× faster |
| minimum | 512 × 1, float64 | 447.0 | 239.7 | 1.86× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 358.5 | 192.3 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,640.4 | 1,415.8 | 1.86× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 741.2 | 397.3 | 1.87× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 364.0 | 195.0 | 1.87× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,662.5 | 5,175.0 | 1.87× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 365.5 | 195.8 | 1.87× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 740.0 | 396.2 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.2 | 289.0 | 1.87× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 740.8 | 396.2 | 1.87× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 400.2 | 214.0 | 1.87× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 495.0 | 264.5 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,534.5 | 122,047.5 | 1.87× faster |
| divide | 1,024 elements | 502.4 | 268.3 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 684.8 | 365.6 | 1.87× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 357.3 | 190.8 | 1.87× faster |
| Column-major output: less | 15 × 9, float64, transposed | 372.3 | 198.7 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 8,480.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,373.8 | 1,800.0 | 1.87× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 369.5 | 197.0 | 1.88× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 1,278.9 | 1.88× faster |
| arcsinh | 3 elements | 295.0 | 157.2 | 1.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 5,699.9 | 1.88× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 532.2 | 283.5 | 1.88× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 232,760.0 | 123,960.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,183.2 | 1,162.5 | 1.88× faster |
| log1p | 3 elements | 289.3 | 154.0 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,833.3 | 48,866.7 | 1.88× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 348.8 | 185.5 | 1.88× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.0 | 1,272.7 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,838.1 | 2,571.4 | 1.88× faster |
| Contour: fill rows | 40 × 2, float64 | 452.5 | 240.5 | 1.88× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 518.2 | 275.2 | 1.88× faster |
| true divide | 1,024 elements | 505.1 | 268.2 | 1.88× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.7 | 1,271.9 | 1.88× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 373.0 | 198.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,419.1 | 1,814.3 | 1.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 92,966.6 | 49,300.0 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 537.5 | 285.0 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,895.2 | 2,595.2 | 1.89× faster |
| size | 1,024 elements | 183.5 | 97.3 | 1.89× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,946.0 | 6,861.0 | 1.89× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,647.4 | 1,401.8 | 1.89× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 373.3 | 197.5 | 1.89× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 283.5 | 150.0 | 1.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,357.1 | 1,776.2 | 1.89× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 371.5 | 196.5 | 1.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,690.0 | 8,295.0 | 1.89× faster |
| sinh | 3 elements | 288.5 | 152.5 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 543.0 | 287.0 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 407.7 | 215.5 | 1.89× faster |
| exp | 3 elements | 275.5 | 145.5 | 1.89× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,405.9 | 1,270.3 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,000.0 | 48,566.7 | 1.89× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,009.5 | 2,642.9 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,333.3 | 16,499.9 | 1.90× faster |
| size | 3 elements | 183.8 | 96.8 | 1.90× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.3 | 1,269.5 | 1.90× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,885.7 | 2,571.4 | 1.90× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,171.5 | 1,668.7 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,866.7 | 16,766.7 | 1.90× faster |
| arcsin | 3 elements | 287.0 | 151.0 | 1.90× faster |
| square | 3 elements | 278.0 | 146.2 | 1.90× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,413.3 | 1,269.5 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 542.0 | 285.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,461.9 | 1,819.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,377.3 | 1,774.2 | 1.90× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,900.0 | 48,233.4 | 1.91× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,037.5 | 2,643.8 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,600.0 | 16,566.7 | 1.91× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 763.5 | 400.3 | 1.91× faster |
| integer operator.power | 3 elements, int64 | 278.5 | 146.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,700.0 | 48,066.6 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 516.8 | 270.8 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,000.0 | 2,619.0 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 547.7 | 286.8 | 1.91× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,070.0 | 560.0 | 1.91× faster |
| log10 | 3 elements | 285.2 | 149.2 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,495.2 | 1,828.6 | 1.91× faster |
| arange: integer step | 10,000 elements | 2,021.5 | 1,057.5 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,333.3 | 48,800.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,366.7 | 16,400.0 | 1.91× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 642.2 | 335.7 | 1.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 507.0 | 265.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,566.6 | 48,366.7 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,466.7 | 16,433.3 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 316.0 | 165.0 | 1.92× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 272.0 | 142.0 | 1.92× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 852,840.0 | 444,960.0 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,272.0 | 1,706.5 | 1.92× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,729.6 | 1,423.6 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 92,166.6 | 48,066.6 | 1.92× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,631.2 | 122,849.5 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,571.4 | 1,861.9 | 1.92× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,371.4 | 1,757.2 | 1.92× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,127.3 | 3,709.1 | 1.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,428.6 | 1,781.0 | 1.93× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,018.2 | 3,645.5 | 1.93× faster |
| Column-major output: less | 16 × 8, float64, transposed | 376.5 | 195.5 | 1.93× faster |
| expm1 | 3 elements | 287.5 | 149.3 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,328.6 | 6,400.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,357.1 | 6,414.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,533.3 | 16,366.7 | 1.93× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 331.5 | 172.0 | 1.93× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,036.4 | 3,645.5 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,438.1 | 1,780.9 | 1.93× faster |
| Arguments: empty like shape | 8 × 3, float64 | 281.0 | 145.5 | 1.93× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 90,533.3 | 46,866.7 | 1.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,542.9 | 1,833.3 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,833.4 | 16,466.6 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,533.3 | 16,300.0 | 1.93× faster |
| arctan | 3 elements | 284.5 | 147.0 | 1.94× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,414.3 | 6,414.3 | 1.94× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,414.3 | 6,414.3 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.8 | 1,312.1 | 1.94× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 419.5 | 216.5 | 1.94× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,063.6 | 3,645.5 | 1.94× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 126,388.0 | 65,218.0 | 1.94× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,781.0 | 1,951.0 | 1.94× faster |
| arctan2 | 3 elements | 286.0 | 147.5 | 1.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 8,125.0 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 691.4 | 356.6 | 1.94× faster |
| power | 3 elements | 288.1 | 148.6 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,471.4 | 6,428.6 | 1.94× faster |
| pow | 3 elements | 288.3 | 148.4 | 1.94× faster |
| Arguments: bincount minlength | 8 elements | 330.0 | 169.7 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 925.0 | 475.8 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.5 | 1,308.6 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,549.6 | 1,309.8 | 1.95× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,686.0 | 1,378.9 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,556.2 | 1,311.3 | 1.95× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,900.0 | 1,487.5 | 1.95× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 341.2 | 175.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,485.7 | 6,400.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,600.0 | 6,457.2 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 565.5 | 289.5 | 1.95× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.1 | 1,307.8 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,666.7 | 1,876.2 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,945.0 | 53,180.5 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,628.6 | 6,457.2 | 1.96× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,557.8 | 1,307.8 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 638.0 | 325.8 | 1.96× faster |
| copysign | 3 elements | 299.7 | 153.0 | 1.96× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,661.0 | 2,377.0 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,350.8 | 1,198.0 | 1.96× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 335,590.3 | 170,875.0 | 1.96× faster |
| random.randint | 1,024 elements | 8,156.5 | 4,150.3 | 1.97× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 364.8 | 185.5 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 284.8 | 1.97× faster |
| log2 | 3 elements | 280.8 | 142.8 | 1.97× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,918.8 | 1,483.3 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 590.0 | 299.8 | 1.97× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,404.2 | 1,729.2 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,452.4 | 1,752.4 | 1.97× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 370.5 | 188.0 | 1.97× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 345.0 | 175.0 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.8 | 1,191.4 | 1.97× faster |
| logical xor | 1,024 elements | 935.6 | 474.4 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,504.8 | 1,776.2 | 1.97× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,356.2 | 1,193.0 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,576.2 | 1,809.5 | 1.98× faster |
| log | 3 elements | 283.3 | 143.2 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,355.1 | 1,191.0 | 1.98× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 873.0 | 441.3 | 1.98× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,291.7 | 1,662.5 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,500.0 | 1,766.7 | 1.98× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 792.5 | 399.5 | 1.98× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,308.3 | 1,666.7 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,367.2 | 1,192.2 | 1.99× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,671.9 | 1,345.6 | 1.99× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,108.7 | 3,076.0 | 1.99× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,287.5 | 1,654.2 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,369.5 | 1,192.2 | 1.99× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,391.7 | 2,208.3 | 1.99× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,552.4 | 1,785.7 | 1.99× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 475.0 | 238.7 | 1.99× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 344.0 | 172.7 | 1.99× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,149.9 | 6,100.2 | 1.99× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,595.5 | 7,828.0 | 1.99× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 91,400.0 | 45,866.6 | 1.99× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 342.5 | 171.7 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,638.1 | 1,823.8 | 1.99× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,366.6 | 47,300.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 500.1 | 2.00× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 549.9 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,000.0 | 499.9 | 2.00× faster |
| squared length | 128 values, packed bool | 203.0 | 101.2 | 2.00× faster |
| Array method: flatten | 3 elements | 172.5 | 86.0 | 2.01× faster |
| bincount | 3 elements | 285.0 | 142.0 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 781.0 | 389.0 | 2.01× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,437.5 | 2,208.3 | 2.01× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 356.7 | 177.5 | 2.01× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,487.0 | 6,688.5 | 2.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,473.2 | 1,722.0 | 2.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 5,299.9 | 2.02× faster |
| Array method: copy | 1,024 elements | 344.7 | 170.7 | 2.02× faster |
| Output reuse: square | 8 × 3, float64 | 212.0 | 105.0 | 2.02× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,349.2 | 1,163.1 | 2.02× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 730.8 | 361.8 | 2.02× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,495.8 | 2,225.0 | 2.02× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,115.5 | 3,025.2 | 2.02× faster |
| amin | 1,024 elements | 1,006.8 | 498.0 | 2.02× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,495.8 | 2,220.8 | 2.02× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,547.5 | 6,692.0 | 2.02× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,349.9 | 6,100.2 | 2.02× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,815.5 | 2,378.5 | 2.02× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,391.7 | 1,675.0 | 2.02× faster |
| unravel index | 3 elements | 519.7 | 256.5 | 2.03× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,437.5 | 1,695.8 | 2.03× faster |
| full | 1,024 elements | 715.2 | 352.8 | 2.03× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,144.8 | 7,957.0 | 2.03× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 349.5 | 172.3 | 2.03× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,566.7 | 24,919.5 | 2.03× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,361.5 | 1,163.1 | 2.03× faster |
| arange: float stop | 576 elements | 528.5 | 260.2 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 289.5 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 254.5 | 125.3 | 2.03× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,429.2 | 1,687.5 | 2.03× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 976.0 | 479.7 | 2.03× faster |
| rint | 3 elements | 274.3 | 134.8 | 2.04× faster |
| amax | 1,024 elements | 1,019.1 | 500.3 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,316.8 | 1,137.1 | 2.04× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,391.7 | 1,662.5 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,190.9 | 6,954.5 | 2.04× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,400.0 | 2.04× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,395.0 | 14,384.5 | 2.04× faster |
| Array method: flatten | 1,024 elements | 354.7 | 173.6 | 2.04× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 252,100.0 | 123,260.0 | 2.05× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,245.5 | 6,963.6 | 2.05× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,466.7 | 2,183.3 | 2.05× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,929.8 | 1,431.6 | 2.05× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 434.0 | 212.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 928.1 | 453.1 | 2.05× faster |
| signbit | 3 elements | 275.5 | 134.5 | 2.05× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 348.0 | 169.8 | 2.05× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,463.5 | 2,176.5 | 2.05× faster |
| fabs | 3 elements | 280.5 | 136.7 | 2.05× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,495.8 | 2,191.7 | 2.05× faster |
| ndim | 1,024 elements | 159.0 | 77.5 | 2.05× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,441.5 | 14,332.0 | 2.05× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,133.7 | 11,748.1 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,007.0 | 976.6 | 2.06× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,590.4 | 1,746.5 | 2.06× faster |
| empty like | 3 elements | 226.2 | 110.0 | 2.06× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,545.8 | 2,208.3 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,336.7 | 1,134.4 | 2.06× faster |
| fmin | 3 elements | 313.2 | 152.0 | 2.06× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,478.0 | 1,686.8 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 285,773.7 | 138,447.0 | 2.06× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 490.2 | 237.5 | 2.06× faster |
| ndim | 3 elements | 160.0 | 77.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,499.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,499.9 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,277.7 | 1,101.6 | 2.07× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 426.0 | 206.0 | 2.07× faster |
| fmax | 3 elements | 313.0 | 151.2 | 2.07× faster |
| array | 3 elements | 235.2 | 113.5 | 2.07× faster |
| count nonzero | 1,024 elements | 582.3 | 280.8 | 2.07× faster |
| Arguments: sort axis | 8 × 3, float64 | 763.2 | 368.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.5 | 464.1 | 2.07× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 321.0 | 2.08× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,633.3 | 2,229.2 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 265.3 | 127.6 | 2.08× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,418.9 | 11,742.3 | 2.08× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 352.5 | 169.5 | 2.08× faster |
| Output reuse: trunc | 8 × 3, float64 | 212.8 | 102.2 | 2.08× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,790.0 | 860.0 | 2.08× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,633.5 | 24,804.7 | 2.08× faster |
| bitwise or | 1,024 elements | 481.2 | 231.1 | 2.08× faster |
| bitwise and | 1,024 elements | 482.0 | 231.4 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,587.5 | 2,200.0 | 2.09× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 222,299.5 | 106,531.7 | 2.09× faster |
| arange: integer step | 576 elements | 475.2 | 227.7 | 2.09× faster |
| hypot | 3 elements | 267.7 | 128.2 | 2.09× faster |
| bitwise xor | 1,024 elements | 483.7 | 231.5 | 2.09× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 157,754.0 | 75,474.0 | 2.09× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,592.0 | 177,718.0 | 2.09× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 211,860.0 | 101,292.0 | 2.09× faster |
| Array method: copy | 3 elements | 171.9 | 82.2 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 794.0 | 379.2 | 2.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 5,300.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 361.7 | 172.7 | 2.10× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,583.3 | 2,187.5 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,336.3 | 1,114.1 | 2.10× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,791.7 | 62,331.2 | 2.10× faster |
| Arguments: empty like shape | 512 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| Arguments: bincount weights | 8 elements | 366.0 | 174.3 | 2.10× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,785.0 | 1,800.0 | 2.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,676.2 | 2,223.8 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,318.7 | 1,102.3 | 2.10× faster |
| integer remainder | 3 elements, int64 | 267.7 | 127.1 | 2.11× faster |
| integer mod | 3 elements, int64 | 267.5 | 126.8 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 798.6 | 378.3 | 2.11× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,605.0 | 62,351.8 | 2.11× faster |
| count nonzero | 128 values, packed bool | 204.5 | 96.7 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 973.0 | 460.0 | 2.12× faster |
| Output reuse: concatenate | 8 × 3, float64 | 522.0 | 246.7 | 2.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,685.7 | 2,214.3 | 2.12× faster |
| isinf | 3 elements | 285.8 | 135.0 | 2.12× faster |
| integer subtract | 1,024 elements, int64 | 487.2 | 230.2 | 2.12× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,697.2 | 62,157.0 | 2.12× faster |
| trunc | 3 elements | 285.0 | 134.5 | 2.12× faster |
| subtract | 1,024 elements | 497.6 | 234.8 | 2.12× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,060.0 | 500.0 | 2.12× faster |
| add | 1,024 elements | 501.6 | 236.5 | 2.12× faster |
| arccos | 3 elements | 248.6 | 117.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,007.7 | 474.3 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,070.3 | 974.2 | 2.13× faster |
| degrees | 3 elements | 240.9 | 113.3 | 2.13× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,812.3 | 1,322.8 | 2.13× faster |
| radians | 3 elements | 241.0 | 113.3 | 2.13× faster |
| rad2deg | 3 elements | 240.8 | 113.2 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 594.9 | 279.7 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,072.7 | 974.2 | 2.13× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 366.0 | 172.0 | 2.13× faster |
| integer add | 1,024 elements, int64 | 490.4 | 230.5 | 2.13× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,805.3 | 1,317.5 | 2.13× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,760,660.0 | 826,840.0 | 2.13× faster |
| isnan | 3 elements | 285.5 | 134.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,499.9 | 2.13× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 247.5 | 116.0 | 2.13× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 5,200.0 | 2.13× faster |
| fromiter | 3 elements | 394.0 | 184.5 | 2.14× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,796.0 | 63,566.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 360.5 | 168.8 | 2.14× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 217,636.0 | 101,816.0 | 2.14× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 138,560.0 | 64,776.0 | 2.14× faster |
| deg2rad | 3 elements | 242.5 | 113.4 | 2.14× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 364.0 | 170.0 | 2.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,761.9 | 2,223.8 | 2.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,766.7 | 2,223.8 | 2.14× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,823.7 | 850.5 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,591.0 | 1,674.5 | 2.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 217,910.8 | 101,548.5 | 2.15× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 136,692.0 | 63,662.0 | 2.15× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,956.1 | 1,375.4 | 2.15× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,825.8 | 849.5 | 2.15× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,058.5 | 957.5 | 2.15× faster |
| multiply | 1,024 elements | 504.8 | 234.8 | 2.15× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,014,340.0 | 936,720.0 | 2.15× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,824.7 | 848.5 | 2.15× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,914.5 | 889.5 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.1 | 169.1 | 2.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,900.0 | 2,276.2 | 2.15× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,390.2 | 11,789.6 | 2.15× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,200.0 | 31,203.0 | 2.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,800.0 | 2,228.6 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,561.5 | 1,653.0 | 2.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,242.0 | 47,881.7 | 2.16× faster |
| arange: fractional step | 576 elements | 559.0 | 259.2 | 2.16× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,832.0 | 849.5 | 2.16× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 850.3 | 393.8 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,373.8 | 1,099.2 | 2.16× faster |
| logical or | 1,024 elements | 1,029.5 | 476.7 | 2.16× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,169.8 | 47,772.7 | 2.16× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,152.8 | 3,772.0 | 2.16× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,841.2 | 851.5 | 2.16× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 114,314.0 | 52,859.7 | 2.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,809.5 | 2,223.8 | 2.16× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,894.0 | 62,340.0 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.1 | 896.1 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,392.2 | 1,105.5 | 2.16× faster |
| Output reuse: left shift | 512 × 3, int64 | 655.0 | 302.5 | 2.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,909.5 | 2,266.7 | 2.17× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,470.6 | 11,749.4 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,805.5 | 4,523.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 699.6 | 322.7 | 2.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,941.8 | 894.9 | 2.17× faster |
| tan | 3 elements | 247.3 | 113.9 | 2.17× faster |
| logical and | 1,024 elements | 1,032.5 | 475.0 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,081,280.0 | 1,877,180.0 | 2.17× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,186.0 | 61,692.0 | 2.18× faster |
| fmin.different | 3 elements | 285.0 | 131.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 138,698.0 | 63,708.0 | 2.18× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,083.3 | 1,875.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,137.5 | 1,440.6 | 2.18× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,852.6 | 850.5 | 2.18× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,456.0 | 1,127.3 | 2.18× faster |
| Contour: readonly view | 36 × 2, float64 | 195.0 | 89.5 | 2.18× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 117,513.7 | 53,870.0 | 2.18× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,705.5 | 2,157.0 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 3,459.5 | 1,585.8 | 2.18× faster |
| mod | 3 elements | 286.9 | 131.5 | 2.18× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,783.3 | 2,191.7 | 2.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,894.7 | 1,326.3 | 2.18× faster |
| Contour: readonly view | 100 × 2, float64 | 195.5 | 89.5 | 2.18× faster |
| remainder | 3 elements | 286.8 | 131.2 | 2.19× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,149.5 | 2,354.5 | 2.19× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,812.5 | 2,200.0 | 2.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,828.0 | 3,120.0 | 2.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 91,333.3 | 41,733.3 | 2.19× faster |
| arange: descending float | 576 elements | 559.8 | 255.8 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.7 | 884.8 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,513.3 | 1,147.7 | 2.19× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 136,308.0 | 62,238.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.9 | 1,146.5 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 952.0 | 434.5 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,091.7 | 1,866.7 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,182.8 | 1,451.2 | 2.19× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,314.0 | 61,642.0 | 2.20× faster |
| Contour: readonly view | 12 × 2, float64 | 196.5 | 89.5 | 2.20× faster |
| Contour: readonly view | 1,000 × 2, float64 | 196.5 | 89.5 | 2.20× faster |
| floor divide | 3 elements | 285.7 | 130.1 | 2.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,452.2 | 1,116.5 | 2.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,901.8 | 1,321.1 | 2.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,129.2 | 1,879.2 | 2.20× faster |
| logical not | 1,024 elements | 681.9 | 310.1 | 2.20× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 500.1 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,299.9 | 1,500.1 | 2.20× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,818,160.0 | 826,500.0 | 2.20× faster |
| floor | 1,024 elements | 421.3 | 191.4 | 2.20× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 610.2 | 277.3 | 2.20× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,100.0 | 1,862.5 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.7 | 266.4 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,955.5 | 887.5 | 2.20× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,867.0 | 3,113.0 | 2.21× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,958.0 | 61,610.0 | 2.21× faster |
| ceil | 1,024 elements | 421.6 | 191.0 | 2.21× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,112.5 | 1,862.5 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 716.8 | 324.6 | 2.21× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 339,700.0 | 153,780.0 | 2.21× faster |
| sin | 3 elements | 249.5 | 112.9 | 2.21× faster |
| full like | 1,024 elements | 870.0 | 393.5 | 2.21× faster |
| cos | 3 elements | 244.4 | 110.4 | 2.21× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,036.8 | 1,371.9 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.1 | 1,400.0 | 2.21× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 235,178.5 | 106,173.5 | 2.22× faster |
| ones | 1,024 elements | 760.0 | 342.7 | 2.22× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 166,918.0 | 75,232.0 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 227.5 | 102.5 | 2.22× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,162.5 | 1,875.0 | 2.22× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 444.0 | 200.0 | 2.22× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 461.3 | 207.8 | 2.22× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,595.5 | 15,578.0 | 2.22× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,045.6 | 1,370.2 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,490.6 | 1,119.5 | 2.22× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,130,766.6 | 508,233.4 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 401.6 | 180.5 | 2.23× faster |
| Output reuse: radians | 8 × 3, float64 | 223.7 | 100.5 | 2.23× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,899.9 | 2,200.0 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 734.4 | 329.7 | 2.23× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 450.0 | 202.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 396.9 | 178.1 | 2.23× faster |
| isscalar | 3 elements | 482.5 | 216.5 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 520.0 | 2.23× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 290.0 | 130.0 | 2.23× faster |
| concatenate | 3 elements | 428.5 | 191.8 | 2.23× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,027.0 | 62,204.2 | 2.24× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,154.2 | 1,858.3 | 2.24× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 744.5 | 333.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,522.7 | 1,127.3 | 2.24× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.7 | 139.8 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.8 | 219.7 | 2.24× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,080,980.0 | 3,162,900.0 | 2.24× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 303,890.5 | 135,706.7 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.1 | 262.9 | 2.24× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| operator.xor | 1,024 elements | 493.3 | 219.9 | 2.24× faster |
| Output reuse: copysign | 512 × 3, float64 | 927.8 | 413.5 | 2.24× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,220.0 | 2,772.0 | 2.24× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 592,400.0 | 263,760.0 | 2.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,400.0 | 10,862.5 | 2.25× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 467.3 | 208.0 | 2.25× faster |
| shape | 1,024 elements | 173.0 | 77.0 | 2.25× faster |
| Output reuse: positive | 512 × 3, float64 | 747.0 | 332.2 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 1,124.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.1 | 1,400.0 | 2.25× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 900.1 | 400.0 | 2.25× faster |
| isscalar | 1,024 elements | 484.5 | 215.2 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 148,198.0 | 65,830.0 | 2.25× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 232,671.8 | 103,311.7 | 2.25× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 497.2 | 220.6 | 2.25× faster |
| shape | 3 elements | 173.0 | 76.7 | 2.25× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,096.5 | 7,139.5 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 497.0 | 220.3 | 2.26× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,451.8 | 62,223.7 | 2.26× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,101.0 | 7,132.0 | 2.26× faster |
| Output reuse: assign int to bool | 576 elements | 327.7 | 145.0 | 2.26× faster |
| absolute | 1,024 elements | 425.0 | 188.0 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 207.5 | 91.7 | 2.26× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 497.7 | 220.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 403.1 | 178.1 | 2.26× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,651.3 | 729.5 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 257.8 | 2.26× faster |
| result type | 3 elements | 148.2 | 65.4 | 2.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,063.6 | 5,763.6 | 2.27× faster |
| result type | 1,024 elements | 148.6 | 65.5 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 993.4 | 437.5 | 2.27× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,033.3 | 34,366.7 | 2.27× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 315,968.2 | 139,093.5 | 2.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,072.7 | 5,754.5 | 2.27× faster |
| divide | 3 elements | 259.2 | 114.1 | 2.27× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 1,650.0 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 715.6 | 314.8 | 2.27× faster |
| integer negative | 1,024 elements, int64 | 427.3 | 187.9 | 2.27× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,102.3 | 923.5 | 2.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,516.9 | 666.2 | 2.28× faster |
| Arguments: fromiter count | 8 Python integers | 496.2 | 217.8 | 2.28× faster |
| true divide | 3 elements | 260.0 | 114.1 | 2.28× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,080.5 | 3,106.0 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,337.5 | 10,675.0 | 2.28× faster |
| abs | 1,024 elements | 427.1 | 187.3 | 2.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,237.5 | 1,858.3 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 84,100.0 | 36,866.6 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 721.9 | 316.4 | 2.28× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 470.0 | 206.0 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 83,999.9 | 36,800.0 | 2.28× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,298.5 | 1,882.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,092.5 | 3,102.0 | 2.29× faster |
| negative | 1,024 elements | 428.2 | 187.2 | 2.29× faster |
| nonzero | 3 elements | 398.0 | 174.0 | 2.29× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,290.9 | 5,809.1 | 2.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,400.0 | 10,662.5 | 2.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,524.6 | 666.2 | 2.29× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,625.0 | 10,750.0 | 2.29× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,309.1 | 5,809.1 | 2.29× faster |
| invert | 1,024 elements | 428.5 | 187.0 | 2.29× faster |
| Output reuse: assign bool to bool | 576 elements | 329.5 | 143.8 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 709.8 | 309.4 | 2.29× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 83,900.0 | 36,566.7 | 2.29× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,496.5 | 1,087.7 | 2.30× faster |
| sqrt | 3 elements | 237.2 | 103.4 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 692.2 | 301.6 | 2.30× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,958.0 | 852.7 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,017.6 | 1,312.5 | 2.30× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 470.0 | 204.0 | 2.30× faster |
| bitwise invert | 1,024 elements | 431.2 | 187.1 | 2.30× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 450.2 | 195.3 | 2.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,465.2 | 102,103.5 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,969.2 | 853.7 | 2.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,572.5 | 1,115.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.1 | 1,313.3 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 766.4 | 332.0 | 2.31× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 186,426.0 | 80,764.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.8 | 1,310.2 | 2.31× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 234,272.3 | 101,324.2 | 2.31× faster |
| Array method: readonly_view | 3 elements | 194.3 | 84.0 | 2.31× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 820.0 | 354.5 | 2.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 271,280.0 | 117,220.0 | 2.31× faster |
| Arguments: transpose axes | 8 × 3, float64 | 349.5 | 151.0 | 2.31× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,328.0 | 1,869.5 | 2.32× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,885.3 | 1,678.3 | 2.32× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 815.0 | 352.0 | 2.32× faster |
| Output reuse: signbit | 8 × 3, float64 | 210.8 | 91.0 | 2.32× faster |
| reshape | 1,024 elements | 470.8 | 203.2 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 251.6 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,026.6 | 1,306.2 | 2.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 272,380.0 | 117,500.0 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 761.7 | 328.5 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 585.2 | 252.3 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,037.5 | 1,309.4 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.3 | 1,309.4 | 2.32× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 410,481.7 | 176,891.8 | 2.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,200.3 | 948.0 | 2.32× faster |
| Output reuse: assign float to bool | 576 elements | 334.2 | 144.0 | 2.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,428.5 | 2,337.0 | 2.32× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 474.0 | 204.0 | 2.32× faster |
| Output reuse: floor | 8 × 3, float64 | 211.5 | 91.0 | 2.32× faster |
| Contour: add row in-place | 48 × 2, float64 | 610.5 | 262.5 | 2.33× faster |
| multiply | 3 elements | 266.2 | 114.4 | 2.33× faster |
| subtract | 3 elements | 266.1 | 114.4 | 2.33× faster |
| add | 3 elements | 266.6 | 114.6 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 200.0 | 85.9 | 2.33× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,543.5 | 2,381.5 | 2.33× faster |
| Array method: readonly_view | 1,024 elements | 193.3 | 83.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 264.9 | 113.7 | 2.33× faster |
| integer maximum | 3 elements, int64 | 264.9 | 113.6 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 300.1 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 300.1 | 2.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 78,300.0 | 33,566.7 | 2.33× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.1 | 300.1 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 747.3 | 320.3 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 731.3 | 313.3 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 216.5 | 92.7 | 2.33× faster |
| Contour: add row in-place | 47 × 2, float64 | 615.5 | 263.5 | 2.34× faster |
| bitwise not | 1,024 elements | 437.7 | 187.2 | 2.34× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,000.0 | 10,266.7 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 527.8 | 225.8 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 701.6 | 300.0 | 2.34× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 272,774.0 | 116,642.0 | 2.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,500.0 | 33,133.4 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 757.0 | 323.4 | 2.34× faster |
| transpose | 1 × 3 | 290.2 | 124.0 | 2.34× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.5 | 404.7 | 2.34× faster |
| empty like | 1,024 elements | 250.5 | 107.0 | 2.34× faster |
| Output reuse: isinf | 8 × 3, float64 | 216.0 | 92.3 | 2.34× faster |
| Output reuse: positive | 8 × 3, float64 | 215.5 | 92.0 | 2.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 707.5 | 302.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,377.3 | 1,441.4 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 524.0 | 223.5 | 2.34× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 290.0 | 2.34× faster |
| Output reuse: isfinite | 8 × 3, float64 | 217.5 | 92.8 | 2.34× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,432.5 | 2,315.5 | 2.35× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,166.7 | 10,300.0 | 2.35× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 271,484.0 | 115,694.0 | 2.35× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 272,888.0 | 116,250.0 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,316.0 | 41,372.0 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 274,304.0 | 116,548.0 | 2.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 243,327.0 | 103,240.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,299.9 | 1,400.0 | 2.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,266.7 | 32,766.6 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 98,302.0 | 41,670.0 | 2.36× faster |
| Output reuse: ceil | 8 × 3, float64 | 211.7 | 89.8 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,427.3 | 1,452.3 | 2.36× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,811.0 | 1,614.5 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 585.2 | 247.7 | 2.36× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 476.7 | 201.8 | 2.36× faster |
| transpose | 16 × 64 | 289.5 | 122.5 | 2.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 792.0 | 335.0 | 2.36× faster |
| ceil | 3 elements | 243.4 | 102.9 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.9 | 307.4 | 2.37× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,377,550.0 | 11,967,483.3 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 220.0 | 92.7 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,825.8 | 1,612.5 | 2.37× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,829.5 | 1,614.0 | 2.37× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,433.3 | 32,633.4 | 2.37× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 788.0 | 332.0 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.5 | 244.5 | 2.37× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,267.7 | 5,582.5 | 2.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,516,420.0 | 3,160,720.0 | 2.38× faster |
| logical and | 3 elements | 270.6 | 113.8 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,828.1 | 1,608.6 | 2.38× faster |
| maximum | 3 elements | 270.2 | 113.5 | 2.38× faster |
| minimum | 3 elements | 270.3 | 113.5 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,419.1 | 1,435.5 | 2.38× faster |
| logical not | 3 elements | 245.1 | 102.9 | 2.38× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,265.2 | 5,567.0 | 2.38× faster |
| logical or | 3 elements | 271.9 | 114.1 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,299.9 | 2.38× faster |
| positive | 3 elements | 244.1 | 102.4 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 1,299.9 | 2.38× faster |
| operator.floordiv | 3 elements | 284.3 | 119.2 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,596.9 | 669.2 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,606.2 | 672.3 | 2.39× faster |
| floor | 3 elements | 245.6 | 102.7 | 2.39× faster |
| Arguments: full array fill | 8 × 3, float64 | 498.5 | 208.5 | 2.39× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,632.5 | 1,100.8 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,723.1 | 720.0 | 2.39× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,780.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,471.1 | 1,447.7 | 2.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 960.0 | 400.0 | 2.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 499.9 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 438.1 | 182.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 538.5 | 224.2 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,729.2 | 720.0 | 2.40× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,202.0 | 2,164.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.1 | 234.4 | 2.41× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,602.2 | 1,081.0 | 2.41× faster |
| sign | 3 elements | 246.2 | 102.2 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 726.2 | 301.6 | 2.41× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,814.7 | 136,106.3 | 2.41× faster |
| integer positive | 3 elements, int64 | 245.2 | 101.8 | 2.41× faster |
| positive | 1,024 elements | 650.6 | 269.9 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 742.2 | 307.8 | 2.41× faster |
| Arguments: eye dtype | 512 × 3, int64 | 965.0 | 400.0 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,893.3 | 1,613.2 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 241.4 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 223.0 | 92.2 | 2.42× faster |
| Array method: prod | 3 elements | 475.7 | 196.8 | 2.42× faster |
| Output reuse: minimum | 512 × 3, float64 | 868.0 | 358.8 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 282.7 | 116.8 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 766.0 | 316.4 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 235.2 | 2.42× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,550.0 | 3,530.0 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,626.2 | 670.8 | 2.42× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 288.5 | 119.0 | 2.42× faster |
| Contour: add row in-place | 40 × 2, float64 | 590.5 | 243.5 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.6 | 240.6 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,289.7 | 2,180.2 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,227.5 | 136,460.2 | 2.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 873.5 | 359.7 | 2.43× faster |
| integer subtract | 3 elements, int64 | 264.2 | 108.8 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,700.1 | 700.0 | 2.43× faster |
| in-place mod | 1,024 elements | 1,700.1 | 700.0 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,633.8 | 670.8 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 307.8 | 2.44× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,549.2 | 1,046.0 | 2.44× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,120.0 | 1,690.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 759.0 | 311.3 | 2.44× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.5 | 792.2 | 2.44× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,552.7 | 1,046.5 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.5 | 237.9 | 2.44× faster |
| Contour: add row in-place | 31 × 3, float64 | 578.5 | 237.0 | 2.44× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,220.0 | 2,548.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 540.7 | 221.5 | 2.44× faster |
| vecdot | 1,024 elements | 916.7 | 375.3 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 2,962.6 | 1,212.5 | 2.44× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,967.3 | 805.0 | 2.44× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,240.7 | 916.5 | 2.44× faster |
| bitwise xor | 3 elements | 264.8 | 108.3 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.0 | 232.0 | 2.45× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,124.5 | 42,099.7 | 2.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.6 | 235.2 | 2.45× faster |
| Contour: add row in-place | 36 × 2, float64 | 586.0 | 239.0 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.6 | 230.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,699.9 | 1,100.0 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.0 | 236.7 | 2.46× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 286,294.0 | 116,428.0 | 2.46× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,792.5 | 45,023.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 1,299.9 | 2.46× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 90,170.0 | 36,612.0 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.4 | 232.8 | 2.46× faster |
| Contour: add row in-place | 32 × 3, float64 | 581.5 | 236.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 733.6 | 297.7 | 2.46× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 285,912.0 | 115,936.0 | 2.47× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 90,184.0 | 36,532.0 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.0 | 232.0 | 2.47× faster |
| integer abs | 3 elements, int64 | 242.9 | 98.4 | 2.47× faster |
| Output reuse: negative | 8 × 3, float64 | 216.3 | 87.5 | 2.47× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,913.7 | 774.3 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,308.0 | 529.0 | 2.47× faster |
| right shift | 3 elements | 263.8 | 106.7 | 2.47× faster |
| bitwise or | 3 elements | 266.1 | 107.6 | 2.47× faster |
| left shift | 3 elements | 264.8 | 107.0 | 2.48× faster |
| concatenate | 1,024 elements | 950.5 | 383.7 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,637.5 | 14,387.5 | 2.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 232.0 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,418.0 | 975.5 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 232.8 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 742.2 | 299.2 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,711.0 | 9,155.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 728.9 | 293.7 | 2.48× faster |
| arange | 1,024 elements | 483.4 | 194.7 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 764.5 | 307.8 | 2.48× faster |
| integer absolute | 3 elements, int64 | 243.6 | 98.1 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 755.1 | 303.9 | 2.48× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 370.0 | 2.49× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 103,806.0 | 41,734.0 | 2.49× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,379.7 | 2,162.5 | 2.49× faster |
| Output reuse: invert | 8 × 3, int64 | 215.3 | 86.5 | 2.49× faster |
| bitwise invert | 3 elements | 244.1 | 98.1 | 2.49× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,728.0 | 1,899.0 | 2.49× faster |
| invert | 3 elements | 243.9 | 98.0 | 2.49× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 426,928.3 | 171,311.5 | 2.49× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 111,152.0 | 44,578.0 | 2.49× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 376.8 | 151.0 | 2.50× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,262.5 | 4,113.0 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 245.8 | 98.5 | 2.50× faster |
| bitwise not | 3 elements | 244.7 | 98.0 | 2.50× faster |
| Output reuse: abs | 8 × 3, float64 | 215.5 | 86.2 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 732.0 | 293.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 500.1 | 2.50× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 428,970.0 | 171,595.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,673.3 | 19,867.2 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 899.9 | 2.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| absolute | 3 elements | 247.1 | 98.7 | 2.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,886.0 | 14,336.5 | 2.50× faster |
| integer add | 3 elements, int64 | 269.6 | 107.7 | 2.50× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 695.7 | 277.8 | 2.50× faster |
| logical xor | 3 elements | 267.6 | 106.8 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,414.5 | 1,362.9 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,828.9 | 1,528.1 | 2.51× faster |
| abs | 3 elements | 247.7 | 98.8 | 2.51× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 180,514.0 | 71,992.0 | 2.51× faster |
| integer negative | 3 elements, int64 | 245.8 | 98.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.1 | 277.3 | 2.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 196.1 | 78.1 | 2.51× faster |
| bitwise and | 3 elements | 269.5 | 107.4 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 456.4 | 181.7 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 230.5 | 2.51× faster |
| integer multiply | 3 elements, int64 | 270.5 | 107.6 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 714.8 | 284.4 | 2.51× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 475.7 | 189.2 | 2.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 599.7 | 238.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 727.0 | 289.1 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.0 | 772.5 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 578.9 | 229.7 | 2.52× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 796.5 | 316.0 | 2.52× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,212.2 | 40,896.3 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 225.0 | 2.52× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 342,103.5 | 135,437.3 | 2.53× faster |
| negative | 3 elements | 248.9 | 98.5 | 2.53× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,763.0 | 1,884.0 | 2.53× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,035.5 | 805.0 | 2.53× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 516.0 | 204.0 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 563.3 | 222.7 | 2.53× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 93,740.0 | 37,044.0 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 247.3 | 97.7 | 2.53× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,772.7 | 5,045.4 | 2.53× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,462.2 | 40,851.2 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 347.0 | 137.0 | 2.53× faster |
| divmod | 3 elements | 610.1 | 240.7 | 2.53× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 95,220.0 | 37,560.0 | 2.54× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,742.0 | 44,795.7 | 2.54× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,943.3 | 765.2 | 2.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 424.8 | 167.2 | 2.54× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,657.2 | 40,783.3 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,403.9 | 1,339.1 | 2.54× faster |
| Output reuse: add | 512 × 3, float64 | 604.5 | 237.8 | 2.54× faster |
| frombuffer.offset | 3 elements | 349.3 | 137.3 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,635.0 | 33,250.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,418.2 | 4,872.7 | 2.55× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 195.3 | 76.6 | 2.55× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 801.5 | 314.0 | 2.55× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 182,288.0 | 71,374.0 | 2.55× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 581.6 | 227.7 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 738.3 | 289.1 | 2.55× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 345,493.3 | 135,261.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.1 | 900.1 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,299.9 | 899.9 | 2.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,654.5 | 647.0 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,660.0 | 1,040.0 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,590.0 | 2,576.0 | 2.56× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,516.2 | 142,459.0 | 2.56× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 200.0 | 78.1 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,966.7 | 768.2 | 2.56× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,455.0 | 2,130.0 | 2.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.5 | 235.3 | 2.56× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,797.3 | 107,269.0 | 2.56× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,655.0 | 645.5 | 2.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,360.0 | 920.0 | 2.57× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,915.8 | 68,107.0 | 2.57× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,415.8 | 551.2 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 569.9 | 221.9 | 2.57× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,590.9 | 4,900.0 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 196.9 | 76.6 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 773.4 | 300.8 | 2.57× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,600.0 | 4,900.0 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,995.7 | 1,163.8 | 2.57× faster |
| operator.divmod | 3 elements | 608.2 | 236.2 | 2.57× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,736.3 | 4,945.4 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 225.8 | 2.58× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,879.3 | 67,827.0 | 2.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.2 | 1,900.1 | 2.58× faster |
| Arguments: argsort axis | 8 × 3, float64 | 910.0 | 352.8 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 580.5 | 225.0 | 2.58× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,180.2 | 8,587.3 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 221.1 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 748.8 | 289.8 | 2.58× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,500.0 | 4,836.4 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,971.5 | 1,149.2 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.8 | 221.9 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 238.0 | 92.0 | 2.59× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,954.8 | 755.5 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.9 | 282.0 | 2.59× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,434.8 | 191,520.0 | 2.59× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,654.5 | 4,881.8 | 2.59× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,500.0 | 45,238.0 | 2.60× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,529.5 | 106,803.2 | 2.60× faster |
| integer greater | 3 elements, int64 | 265.8 | 102.2 | 2.60× faster |
| arange: float dtype | 576 elements | 497.5 | 191.3 | 2.60× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,961.0 | 753.8 | 2.60× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,738.6 | 1,052.6 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,602.5 | 2,537.0 | 2.60× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,429.2 | 549.0 | 2.60× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 444,474.2 | 170,665.7 | 2.60× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,900.5 | 42,570.0 | 2.61× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,152.0 | 1,593.0 | 2.61× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,599.0 | 2,531.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 760.9 | 291.8 | 2.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,460.0 | 1,710.0 | 2.61× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,228.5 | 2,387.5 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 754.3 | 289.1 | 2.61× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,356.2 | 519.0 | 2.61× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.0 | 746.7 | 2.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,291.5 | 2,020.2 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 573.0 | 218.7 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 759.4 | 289.8 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 204.7 | 78.1 | 2.62× faster |
| diagonal | 1 × 3 | 462.7 | 176.5 | 2.62× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,750.9 | 1,049.1 | 2.62× faster |
| integer less equal | 3 elements, int64 | 267.1 | 101.8 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,004.7 | 1,144.5 | 2.63× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,341.2 | 8,509.0 | 2.63× faster |
| bool | scalar 3 | 197.0 | 75.0 | 2.63× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,756.0 | 106,801.5 | 2.63× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,072.0 | 787.7 | 2.63× faster |
| around.decimals | 3 elements | 1,577.3 | 599.3 | 2.63× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,303.2 | 42,640.3 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 584.4 | 221.9 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 582.4 | 221.1 | 2.63× faster |
| array equal | 1,024 elements | 1,363.0 | 516.8 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.8 | 1,127.3 | 2.64× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,087.3 | 411.7 | 2.64× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,425.5 | 16,824.0 | 2.64× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,299.2 | 2,006.5 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,589.5 | 1,359.0 | 2.64× faster |
| fliplr | 1,024 elements | 276.7 | 104.7 | 2.64× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 164,438.5 | 62,192.8 | 2.64× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,845.5 | 5,236.4 | 2.64× faster |
| bool | scalar 1,024 | 197.0 | 74.5 | 2.64× faster |
| round.decimals | 3 elements | 1,566.7 | 592.3 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 766.8 | 289.8 | 2.65× faster |
| integer divmod | 3 elements, int64 | 599.4 | 226.4 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,977.7 | 1,124.2 | 2.65× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,872.7 | 5,236.4 | 2.65× faster |
| integer greater equal | 3 elements, int64 | 268.7 | 101.4 | 2.65× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 456.0 | 172.0 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 218.7 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.5 | 277.3 | 2.65× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 681.5 | 256.7 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 755.1 | 284.4 | 2.66× faster |
| integer not equal | 3 elements, int64 | 266.2 | 100.3 | 2.66× faster |
| integer less | 3 elements, int64 | 265.7 | 100.0 | 2.66× faster |
| less equal | 3 elements | 274.9 | 103.4 | 2.66× faster |
| atleast 1d | 1,024 elements | 234.5 | 88.2 | 2.66× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,084.0 | 783.8 | 2.66× faster |
| atleast 1d | 3 elements | 234.0 | 88.0 | 2.66× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,714.5 | 1,772.5 | 2.66× faster |
| not equal | 3 elements | 272.3 | 102.3 | 2.66× faster |
| greater | 3 elements | 273.4 | 102.7 | 2.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,998.5 | 7,132.0 | 2.66× faster |
| ones like | 1,024 elements | 1,002.5 | 376.3 | 2.66× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 600.3 | 225.2 | 2.66× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.1 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 299.9 | 2.67× faster |
| in-place add | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,677.5 | 1,752.8 | 2.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,677.0 | 628.2 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,080.0 | 7,146.0 | 2.67× faster |
| integer equal | 3 elements, int64 | 267.2 | 100.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 754.7 | 282.0 | 2.68× faster |
| less | 3 elements | 273.8 | 102.3 | 2.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 17,506.3 | 6,532.2 | 2.68× faster |
| Arguments: index memoryview | 8 × 3, float64 | 930.0 | 347.0 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 475.8 | 177.3 | 2.68× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 380.0 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 477.3 | 177.7 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 738.7 | 275.0 | 2.69× faster |
| diag | 32 elements | 990.3 | 368.5 | 2.69× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,728.0 | 1,758.0 | 2.69× faster |
| fliplr | 3 elements | 281.7 | 104.8 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,024.2 | 1,123.8 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 232.8 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.0 | 1,168.7 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 488.3 | 181.3 | 2.69× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 315,456.0 | 117,060.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,135.2 | 1,163.3 | 2.70× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,631.3 | 122,602.0 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 755.9 | 280.1 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.4 | 721.9 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,948.4 | 721.9 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,128.1 | 788.3 | 2.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 241,220.0 | 89,320.0 | 2.70× faster |
| 3D vector component-wise division | pre-existing rows | 278.2 | 103.0 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.9 | 254.7 | 2.70× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,856.0 | 2,538.0 | 2.70× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 315,424.0 | 116,744.0 | 2.70× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,005.5 | 1,852.0 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 753.9 | 278.9 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,960.9 | 725.0 | 2.70× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,724.8 | 122,563.8 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,947.7 | 719.5 | 2.71× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,534.0 | 10,171.0 | 2.71× faster |
| Contour: assign row | 40 × 2, float64 | 189.5 | 70.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,153.9 | 795.3 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.8 | 233.6 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,606.3 | 1,330.5 | 2.71× faster |
| greater equal | 3 elements | 273.5 | 100.8 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,955.9 | 720.7 | 2.71× faster |
| diagonal | 32 × 32 | 477.7 | 176.0 | 2.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,524.3 | 122,475.8 | 2.72× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,959.0 | 122,631.0 | 2.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,680.0 | 88,960.0 | 2.72× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,028.0 | 1,482.0 | 2.72× faster |
| 3D vector addition | pre-existing rows | 282.2 | 103.8 | 2.72× faster |
| equal | 3 elements | 274.7 | 101.1 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.1 | 234.4 | 2.72× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,033.0 | 1,483.5 | 2.72× faster |
| 2D vector component-wise division | pre-existing rows | 280.2 | 103.1 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.8 | 232.4 | 2.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.4 | 103.4 | 2.72× faster |
| arange | 3 elements | 296.6 | 108.7 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 210.2 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 210.2 | 2.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 241,720.0 | 88,560.0 | 2.73× faster |
| atleast 2d | 1,024 elements | 401.5 | 147.0 | 2.73× faster |
| 2D vector addition | pre-existing rows | 281.6 | 103.0 | 2.73× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,054.0 | 1,848.5 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 211.7 | 2.73× faster |
| squeeze | 1 × 3 | 267.5 | 97.7 | 2.74× faster |
| Array method: sum | 1,024 elements | 616.7 | 225.3 | 2.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.7 | 102.5 | 2.74× faster |
| atleast 2d | 3 elements | 401.5 | 146.5 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.7 | 210.5 | 2.74× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,227,080.0 | 447,060.0 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.2 | 211.7 | 2.75× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 544.0 | 198.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 210.2 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.6 | 209.4 | 2.75× faster |
| 3D vector subtraction | pre-existing rows | 284.8 | 103.4 | 2.75× faster |
| reshape | 3 elements | 500.0 | 181.5 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.4 | 232.8 | 2.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,571.9 | 932.8 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 209.8 | 2.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,712.3 | 982.5 | 2.76× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,700.0 | 977.2 | 2.76× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 96,540.0 | 34,940.0 | 2.76× faster |
| Arguments: interp boundaries | 8 elements | 1,049.5 | 379.7 | 2.76× faster |
| copy | 1,024 elements | 533.3 | 192.8 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.6 | 210.9 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.1 | 208.6 | 2.77× faster |
| 2D vector subtraction | pre-existing rows | 283.9 | 102.4 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.3 | 212.1 | 2.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 649.0 | 233.7 | 2.78× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 888.3 | 319.8 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.1 | 899.9 | 2.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,200.0 | 2,590.0 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,596.1 | 932.8 | 2.78× faster |
| trace | 1 × 3 | 744.0 | 267.2 | 2.78× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,230.2 | 17,313.7 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,008.2 | 720.3 | 2.79× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,092.8 | 750.3 | 2.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 458.9 | 164.5 | 2.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,391.2 | 1,574.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,135.2 | 765.2 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,140.6 | 767.2 | 2.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 659.0 | 236.0 | 2.79× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 214,040.0 | 76,640.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.8 | 209.4 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 258.8 | 92.6 | 2.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,857.0 | 4,600.5 | 2.79× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,245.5 | 4,736.4 | 2.80× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 847.5 | 303.0 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,281.8 | 4,727.3 | 2.81× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,309.1 | 4,736.4 | 2.81× faster |
| Array method: astype | 1,024 elements | 645.5 | 229.7 | 2.81× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 875.0 | 311.0 | 2.81× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 813.7 | 289.1 | 2.81× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,887.8 | 4,577.3 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 657.0 | 233.3 | 2.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 271,500.0 | 96,380.0 | 2.82× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 872.0 | 309.5 | 2.82× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,738.6 | 971.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,099.9 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 258.6 | 91.7 | 2.82× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 841.5 | 298.5 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,433.3 | 1,571.4 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,423.8 | 1,566.7 | 2.82× faster |
| Arguments: searchsorted right | 8 elements | 641.0 | 227.0 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,428.6 | 1,566.7 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 221.1 | 2.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 656.0 | 232.0 | 2.83× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 212,360.0 | 75,040.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 816.0 | 288.3 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 260.2 | 91.9 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 203.9 | 2.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,438.1 | 1,566.7 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 450.0 | 2.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,430.5 | 1,563.7 | 2.83× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,915.0 | 675.0 | 2.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,733.3 | 32,666.7 | 2.84× faster |
| random.rand | 3 elements | 411.0 | 144.8 | 2.84× faster |
| Arguments: diag offset | 512 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,343.3 | 472.8 | 2.84× faster |
| 3D vector negation | pre-existing rows | 262.0 | 92.2 | 2.84× faster |
| sign | 1,024 elements | 954.8 | 335.9 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 635.2 | 223.4 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 200.8 | 2.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 686.7 | 241.4 | 2.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 11,118.2 | 3,907.0 | 2.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 673.8 | 236.7 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 629.7 | 221.1 | 2.85× faster |
| 2D vector unary plus | pre-existing rows | 260.7 | 91.5 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 571.9 | 200.8 | 2.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.5 | 537.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 625.8 | 219.5 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 629.7 | 220.7 | 2.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 275,040.0 | 96,400.0 | 2.85× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 14,136.4 | 4,954.6 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 568.8 | 199.2 | 2.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 817.6 | 286.3 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.7 | 240.6 | 2.86× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,995.7 | 1,394.5 | 2.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,199,820.0 | 418,600.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 262.8 | 91.7 | 2.87× faster |
| 2D vector negation | pre-existing rows | 262.1 | 91.4 | 2.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 95,833.3 | 33,400.0 | 2.87× faster |
| Contour: column slice add | 40 × 2, float64 | 621.0 | 216.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.1 | 800.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 200.8 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 575.4 | 200.0 | 2.88× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,319.5 | 458.5 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 199.2 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 575.8 | 200.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,371.9 | 476.2 | 2.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.4 | 240.6 | 2.88× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,700.0 | 936.8 | 2.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 618.5 | 214.5 | 2.88× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,010.7 | 350.5 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 200.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,212.5 | 766.4 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 93,233.4 | 32,266.7 | 2.89× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,916.0 | 663.0 | 2.89× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,245.8 | 15,295.0 | 2.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,210,260.0 | 418,280.0 | 2.89× faster |
| Output reuse: argmin | 8 × 3, float64 | 618.5 | 213.8 | 2.89× faster |
| operator.left shift | 3 elements | 282.1 | 97.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,499.9 | 1,899.9 | 2.89× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,396,220.0 | 827,640.0 | 2.90× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,733.3 | 943.9 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 266.0 | 91.8 | 2.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 130,758.0 | 45,128.0 | 2.90× faster |
| integer operator.subtract | 3 elements, int64 | 283.5 | 97.8 | 2.90× faster |
| diag | 3 elements | 762.0 | 262.8 | 2.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,439.1 | 841.0 | 2.90× faster |
| trace | 32 × 32 | 779.0 | 268.5 | 2.90× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,102.7 | 1,412.7 | 2.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,736.8 | 942.1 | 2.91× faster |
| sort | 3 elements, non-monotonic | 602.0 | 207.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,467.6 | 848.4 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,099.9 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 666.4 | 228.9 | 2.91× faster |
| operator.right shift | 3 elements | 280.6 | 96.4 | 2.91× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,818.2 | 1,654.6 | 2.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,720.0 | 82,240.0 | 2.91× faster |
| flip | 1,024 elements | 348.7 | 119.5 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 966.0 | 330.9 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 586.3 | 200.8 | 2.92× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,773.5 | 607.3 | 2.92× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 287,440.0 | 98,400.0 | 2.92× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 600.0 | 205.3 | 2.92× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 783.5 | 268.0 | 2.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,795.0 | 1,640.0 | 2.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 815.6 | 278.9 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 578.1 | 197.7 | 2.92× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 122,737.7 | 41,947.7 | 2.93× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 814.1 | 278.1 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 272.3 | 93.0 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.4 | 236.7 | 2.93× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,165.8 | 42,023.8 | 2.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,576.2 | 878.9 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,061.7 | 703.1 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 579.7 | 197.7 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.3 | 96.2 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,578.5 | 878.9 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 283.8 | 96.7 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,765.6 | 601.6 | 2.94× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 814.5 | 277.3 | 2.94× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 420,460.0 | 143,000.0 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.1 | 233.6 | 2.94× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,016.3 | 1,705.2 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.5 | 234.4 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,231.6 | 758.6 | 2.94× faster |
| Arguments: eye dtype | 8 × 3, int64 | 785.7 | 267.0 | 2.94× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.5 | 232.8 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,239.8 | 760.5 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,244.1 | 761.7 | 2.95× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,915.0 | 650.0 | 2.95× faster |
| interp.unordered | 1,024 elements | 44,290.5 | 15,033.0 | 2.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,140.2 | 91,690.2 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,899.9 | 2.95× faster |
| logical and: int64 / float scalar first | 576 elements | 1,118.0 | 379.3 | 2.95× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,387.0 | 1,488.0 | 2.95× faster |
| Arguments: diag offset | 8 × 3, float64 | 690.3 | 234.0 | 2.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,360.0 | 91,233.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.4 | 759.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.4 | 759.0 | 2.95× faster |
| flip | 3 elements | 356.0 | 120.5 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 690.2 | 233.6 | 2.95× faster |
| array equiv | 1,024 elements | 1,536.0 | 519.3 | 2.96× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 707.4 | 239.1 | 2.96× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,585.0 | 1,549.2 | 2.96× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,771.8 | 598.0 | 2.96× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 158,100.5 | 53,332.3 | 2.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.3 | 96.2 | 2.96× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 632.2 | 213.2 | 2.96× faster |
| Arguments: repeat counts | 8 × 3, float64 | 591.5 | 199.5 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 693.0 | 233.6 | 2.97× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 862.0 | 290.5 | 2.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,594.5 | 874.2 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.2 | 233.2 | 2.97× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,729.5 | 582.3 | 2.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,047.8 | 352.5 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.5 | 758.6 | 2.97× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,915.0 | 644.0 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,588.7 | 870.3 | 2.97× faster |
| operator.xor | 3 elements | 286.0 | 96.1 | 2.97× faster |
| mod | 1,024 elements | 7,501.5 | 2,518.7 | 2.98× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,143.8 | 383.7 | 2.98× faster |
| remainder | 1,024 elements | 7,510.4 | 2,519.7 | 2.98× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,507.5 | 1,847.5 | 2.98× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,936.0 | 649.0 | 2.98× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,646.0 | 1,556.7 | 2.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,514.5 | 842.2 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,028.6 | 4,028.6 | 2.99× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,749.9 | 3,600.0 | 2.99× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,784.2 | 597.3 | 2.99× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,480.0 | 1,834.0 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 12,000.0 | 4,014.3 | 2.99× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 420,366.6 | 140,600.0 | 2.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 868.0 | 290.2 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,014.3 | 4,014.3 | 2.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,781.0 | 595.0 | 2.99× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 865.6 | 289.1 | 2.99× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 873.0 | 291.5 | 2.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 988.3 | 329.7 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.1 | 900.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place multiply | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,000.0 | 4,000.0 | 3.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,420.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 899.9 | 3.00× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,972.0 | 657.0 | 3.00× faster |
| unique: return counts | 512 elements | 7,370.0 | 2,455.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 715.6 | 238.3 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 289.2 | 96.2 | 3.00× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,939.0 | 645.0 | 3.01× faster |
| vecdot | 3 elements | 484.0 | 161.0 | 3.01× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 862.1 | 286.7 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.1 | 212.5 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,531.6 | 4,497.7 | 3.01× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,646.5 | 4,534.8 | 3.01× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,651.2 | 4,533.2 | 3.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,323.0 | 91,033.2 | 3.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 671.5 | 222.7 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.4 | 214.8 | 3.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,349.5 | 11,710.5 | 3.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,610.5 | 13,450.5 | 3.02× faster |
| floor divide | 1,024 elements | 7,497.8 | 2,480.8 | 3.02× faster |
| squared distance | 1,024 elements | 1,386.6 | 458.8 | 3.02× faster |
| eye | 32 × 32 | 1,067.0 | 352.8 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,184.5 | 1,713.5 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.6 | 211.7 | 3.03× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,977.0 | 653.0 | 3.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.1 | 3,500.1 | 3.03× faster |
| int64 | scalar 1,024 | 221.3 | 73.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.5 | 212.5 | 3.03× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,460.0 | 1,140.0 | 3.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,586.5 | 11,716.5 | 3.04× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 679.3 | 223.4 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.4 | 210.9 | 3.04× faster |
| dot | 1,024 elements | 835.1 | 274.4 | 3.04× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,050.0 | 1,002.0 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 221.9 | 3.04× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,020.0 | 13,459.5 | 3.05× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,650.0 | 8,087.5 | 3.05× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 688.3 | 225.8 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 712.1 | 233.6 | 3.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,100.0 | 10,200.0 | 3.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,100.0 | 10,200.0 | 3.05× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,520.3 | 4,761.0 | 3.05× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 41,675.0 | 13,662.5 | 3.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,015.6 | 332.8 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.1 | 211.7 | 3.05× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,046.0 | 998.0 | 3.05× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,732.5 | 2,533.5 | 3.05× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 760.0 | 249.0 | 3.05× faster |
| Output reuse: clip | 512 × 3, float64 | 2,239.5 | 733.3 | 3.05× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 437,833.3 | 143,333.3 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,925.0 | 630.0 | 3.06× faster |
| Arguments: take clip | 8 × 3, float64 | 712.2 | 233.0 | 3.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,799.9 | 10,400.0 | 3.06× faster |
| intp | scalar 1,024 | 224.8 | 73.5 | 3.06× faster |
| int64 | scalar 3 | 223.3 | 73.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,199.9 | 1,699.9 | 3.06× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,100.0 | 10,166.6 | 3.06× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,650.0 | 8,050.0 | 3.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 220.3 | 3.06× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,633.3 | 30,233.4 | 3.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,549.0 | 505.0 | 3.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,100.0 | 10,133.3 | 3.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,991.7 | 1,625.5 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,133.3 | 29,666.7 | 3.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,766.6 | 10,333.3 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 29,633.4 | 3.07× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,825.0 | 8,075.0 | 3.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,728.1 | 4,464.8 | 3.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,029.0 | 2,286.0 | 3.07× faster |
| intp | scalar 3 | 225.3 | 73.3 | 3.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,870.0 | 5,160.0 | 3.08× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 762.8 | 248.0 | 3.08× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,686.0 | 90,932.0 | 3.08× faster |
| repeat | 1,024 elements | 1,757.5 | 571.2 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,828.1 | 4,494.5 | 3.08× faster |
| eye | 2 × 2 | 760.8 | 247.2 | 3.08× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,100.0 | 1,007.0 | 3.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,666.7 | 29,766.6 | 3.08× faster |
| where | 3 elements | 537.5 | 174.6 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,834.0 | 4,490.6 | 3.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 707.8 | 229.7 | 3.08× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,046.5 | 339.5 | 3.08× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,900.1 | 27,200.0 | 3.08× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,912.5 | 8,075.0 | 3.09× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,614.3 | 4,085.7 | 3.09× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 796,920.0 | 257,840.0 | 3.09× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,042.0 | 984.0 | 3.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 864.1 | 279.3 | 3.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,466.6 | 10,166.7 | 3.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,366.7 | 18,533.3 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 684.4 | 221.1 | 3.10× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,428.6 | 4,014.3 | 3.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 92,200.0 | 29,766.6 | 3.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,909.5 | 2,552.4 | 3.10× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,060.0 | 342.0 | 3.10× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 92,500.0 | 29,833.4 | 3.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,250.0 | 725.0 | 3.10× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,093.0 | 996.5 | 3.10× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,571,400.0 | 506,099.9 | 3.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 866.0 | 278.9 | 3.11× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,970.0 | 634.0 | 3.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,500.0 | 10,133.3 | 3.11× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,044.5 | 336.0 | 3.11× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 640.0 | 3.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.5 | 131.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 900.1 | 3.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,135.5 | 1,649.5 | 3.11× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,031.0 | 331.0 | 3.11× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,246.5 | 9,709.0 | 3.12× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,127.5 | 361.7 | 3.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,533.3 | 10,100.0 | 3.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 861.7 | 275.8 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 800.0 | 3.12× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,975.0 | 632.0 | 3.12× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,063.7 | 18,258.7 | 3.13× faster |
| copy | 3 elements | 338.0 | 108.0 | 3.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 687.1 | 219.5 | 3.13× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,987.7 | 954.4 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 633.6 | 202.3 | 3.13× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,028.1 | 966.7 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,442.9 | 3,971.4 | 3.13× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,057.5 | 337.5 | 3.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,000.0 | 2,552.4 | 3.13× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,403.5 | 9,698.0 | 3.14× faster |
| integer operator.less | 3 elements, int64 | 285.7 | 91.1 | 3.14× faster |
| Contour: multiply row | 32 × 3, float64 | 641.5 | 204.5 | 3.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,919.1 | 2,523.8 | 3.14× faster |
| integer operator.equal | 3 elements, int64 | 282.9 | 90.2 | 3.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,970.0 | 627.5 | 3.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,514.3 | 3,985.7 | 3.14× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,970.2 | 945.6 | 3.14× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,979.0 | 630.0 | 3.14× faster |
| integer operator.not equal | 3 elements, int64 | 284.3 | 90.5 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.5 | 130.0 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 631.2 | 200.8 | 3.14× faster |
| Arguments: full like array fill | 8 × 3, float64 | 621.0 | 197.5 | 3.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,400.0 | 3,942.9 | 3.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,080.0 | 10,200.0 | 3.15× faster |
| integer operator.greater | 3 elements, int64 | 285.2 | 90.6 | 3.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,533.3 | 10,000.0 | 3.15× faster |
| logical and: int64 / float scalar | 576 elements | 1,124.2 | 356.5 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 704.7 | 223.4 | 3.15× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,869.5 | 909.7 | 3.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,171.4 | 2,590.5 | 3.15× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,031.5 | 327.0 | 3.15× faster |
| inner | 1,024 elements | 973.3 | 308.5 | 3.15× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,420.0 | 74,260.0 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,933.3 | 18,033.4 | 3.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,092.5 | 40,886.5 | 3.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,585.7 | 3,985.7 | 3.16× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,047.6 | 2,547.6 | 3.16× faster |
| integer operator.less equal | 3 elements, int64 | 285.3 | 90.2 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 635.2 | 200.8 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,800.1 | 18,266.7 | 3.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,004.8 | 2,528.6 | 3.17× faster |
| Contour: multiply row | 31 × 3, float64 | 646.0 | 204.0 | 3.17× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,800.0 | 17,933.3 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.3 | 199.2 | 3.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,457.1 | 3,928.6 | 3.17× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,001.0 | 631.0 | 3.17× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 290.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 637.1 | 200.8 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 637.5 | 200.8 | 3.18× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,733.3 | 17,866.6 | 3.18× faster |
| searchsorted | 3 elements | 623.2 | 196.3 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 704.7 | 221.9 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,344.5 | 4,516.4 | 3.18× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,182.3 | 1,631.0 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,345.3 | 4,514.5 | 3.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,171.4 | 2,571.4 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,007.7 | 946.2 | 3.18× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,012.3 | 947.4 | 3.18× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,210.8 | 101,961.0 | 3.18× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,190.8 | 1,003.1 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,600.0 | 9,933.3 | 3.18× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,047.4 | 957.9 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,113.8 | 978.5 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,001.5 | 943.1 | 3.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,785.7 | 4,014.3 | 3.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,989.2 | 938.5 | 3.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,500.0 | 29,033.4 | 3.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,995.4 | 940.0 | 3.19× faster |
| integer operator.greater equal | 3 elements, int64 | 288.3 | 90.4 | 3.19× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,047.6 | 2,523.8 | 3.19× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,573,233.4 | 493,266.7 | 3.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,265.5 | 2,277.0 | 3.19× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,136,780.0 | 355,900.0 | 3.19× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,403.3 | 1,690.3 | 3.20× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,035.1 | 949.1 | 3.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,219.5 | 4,444.9 | 3.20× faster |
| Contour: multiply row | 48 × 2, float64 | 679.0 | 212.0 | 3.20× faster |
| Contour: multiply row | 40 × 2, float64 | 655.0 | 204.5 | 3.20× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,587.5 | 6,112.5 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,683.6 | 836.7 | 3.21× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 112,266.7 | 35,000.0 | 3.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,687.5 | 6,137.5 | 3.21× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,627,233.3 | 507,100.0 | 3.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,235.2 | 1,631.2 | 3.21× faster |
| Arguments: reshape copy | 8 × 3, float64 | 701.5 | 218.5 | 3.21× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,503.8 | 778.3 | 3.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,787.5 | 6,150.0 | 3.22× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,636.5 | 1,440.0 | 3.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,175.4 | 986.2 | 3.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,850.0 | 6,162.5 | 3.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 95,166.7 | 29,533.3 | 3.22× faster |
| Contour: multiply row | 47 × 2, float64 | 683.5 | 212.0 | 3.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,789.0 | 2,102.5 | 3.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,275.5 | 395.0 | 3.23× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 16,827.3 | 5,209.1 | 3.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,336.8 | 1,341.3 | 3.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,307.0 | 404.0 | 3.24× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,575.0 | 6,050.0 | 3.24× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,650.0 | 1,436.5 | 3.24× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,252.0 | 5,947.0 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,193.8 | 986.2 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,426.0 | 748.8 | 3.24× faster |
| Contour: multiply row | 36 × 2, float64 | 653.0 | 201.5 | 3.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,192.3 | 983.1 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,650.0 | 6,050.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,064.6 | 943.1 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,066.2 | 943.1 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,081.5 | 947.7 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,076.9 | 946.2 | 3.25× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 334,995.2 | 102,998.0 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,850.0 | 6,100.0 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 734.2 | 225.5 | 3.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,532.3 | 102,429.3 | 3.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,341,260.0 | 1,025,560.0 | 3.26× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 93,900.0 | 28,820.0 | 3.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 95,033.3 | 29,166.7 | 3.26× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 18,818.2 | 5,772.7 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 738.7 | 226.6 | 3.26× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,442.0 | 5,957.5 | 3.26× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.6 | 214.8 | 3.27× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,229.8 | 682.7 | 3.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 58,700.0 | 17,966.7 | 3.27× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,995.0 | 610.0 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.7 | 212.1 | 3.27× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,833.3 | 17,366.7 | 3.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,800.0 | 6,050.0 | 3.27× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,005.0 | 612.0 | 3.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.2 | 311.0 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.8 | 210.2 | 3.28× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,800.0 | 17,300.0 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.1 | 211.3 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 700.1 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,090.8 | 940.0 | 3.29× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 340,917.0 | 103,573.5 | 3.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,933.3 | 9,700.0 | 3.29× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,363.0 | 4,666.0 | 3.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.8 | 209.4 | 3.29× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,390,520.0 | 1,028,220.0 | 3.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,115.4 | 944.6 | 3.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,110.8 | 943.1 | 3.30× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,319,460.0 | 1,005,620.0 | 3.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,441.0 | 1,344.8 | 3.30× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,377,380.0 | 1,022,080.0 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 748.8 | 226.6 | 3.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,315.0 | 700.0 | 3.31× faster |
| Output reuse: divide | 8 × 3, float64 | 355.7 | 107.5 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,328.1 | 1,608.6 | 3.31× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 337,600.7 | 101,884.5 | 3.31× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,172.0 | 6,690.5 | 3.31× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 728.0 | 219.5 | 3.32× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 339,115.5 | 102,216.5 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 697.3 | 210.2 | 3.32× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,536.5 | 463.0 | 3.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 409.2 | 123.2 | 3.32× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,122.0 | 639.0 | 3.32× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,690.0 | 1,110.0 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,914.2 | 575.8 | 3.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,243.0 | 6,689.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,350.4 | 1,608.6 | 3.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,236.4 | 3,972.7 | 3.33× faster |
| normalize | 1,024 elements | 1,947.7 | 584.3 | 3.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,871.9 | 861.4 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 700.8 | 210.2 | 3.33× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,725.0 | 1,116.7 | 3.34× faster |
| squared length | 1,024 elements | 873.6 | 261.9 | 3.34× faster |
| Output reuse: round | 8 × 3, float64 | 601.3 | 179.7 | 3.34× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,000.0 | 896.5 | 3.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.9 | 208.2 | 3.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 690.0 | 3.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,866.7 | 856.1 | 3.35× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,303.5 | 687.7 | 3.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 3,990.0 | 3.35× faster |
| matmul | 1,024 elements | 926.5 | 276.3 | 3.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 684.4 | 203.9 | 3.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,577.5 | 4,937.5 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,172.7 | 646.9 | 3.36× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,293.0 | 682.5 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,168.8 | 645.3 | 3.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,621.5 | 4,943.0 | 3.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 685.9 | 203.9 | 3.36× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,233.3 | 22,066.7 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 315.0 | 3.37× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,537.0 | 1,348.0 | 3.37× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,941.0 | 873.5 | 3.37× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,207.5 | 358.5 | 3.37× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,566.7 | 22,133.3 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,178.1 | 646.5 | 3.37× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,770.3 | 525.2 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,173.4 | 644.5 | 3.37× faster |
| logical and: int64 / int scalar first | 576 elements | 1,203.3 | 356.8 | 3.37× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,262.8 | 670.7 | 3.37× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,800.0 | 22,166.6 | 3.37× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,008.8 | 891.2 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,696.5 | 4,056.2 | 3.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 323,332.5 | 95,741.2 | 3.38× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,772.8 | 524.7 | 3.38× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,750.0 | 1,110.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 718.0 | 212.5 | 3.38× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,007.2 | 593.7 | 3.38× faster |
| logical and: int64 / int scalar | 576 elements | 1,207.7 | 357.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,635.9 | 4,030.5 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,643.0 | 4,032.0 | 3.38× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,700.0 | 22,066.6 | 3.39× faster |
| Array protocol: iter | 1,024 int64 elements | 18,276.0 | 5,398.1 | 3.39× faster |
| cumprod | 1,024 elements | 4,305.9 | 1,271.0 | 3.39× faster |
| column stack | 1,024 elements | 2,348.0 | 692.7 | 3.39× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,038.6 | 896.5 | 3.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,280.0 | 30,160.0 | 3.39× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,810.5 | 5,841.5 | 3.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 683.6 | 201.6 | 3.39× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,630.0 | 1,660.0 | 3.39× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,152.5 | 634.3 | 3.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 359.8 | 106.0 | 3.39× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,180.5 | 642.2 | 3.40× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,807.0 | 5,833.0 | 3.40× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,012.3 | 886.0 | 3.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 363.0 | 106.7 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 499.9 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,189.5 | 643.7 | 3.40× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,411.5 | 106,826.7 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 684.8 | 201.2 | 3.40× faster |
| clip | 1,024 elements | 1,989.4 | 584.2 | 3.41× faster |
| operator.matmul | 1,024 elements | 958.3 | 281.2 | 3.41× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,933.3 | 859.6 | 3.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 682.8 | 200.0 | 3.41× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.8 | 1,354.8 | 3.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,197.7 | 935.9 | 3.42× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,919.3 | 854.4 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 550.2 | 161.0 | 3.42× faster |
| 2D vector cross product | pre-existing rows | 328.3 | 96.0 | 3.42× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 552.2 | 161.5 | 3.42× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 470.3 | 137.5 | 3.42× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,739.0 | 5,478.4 | 3.42× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,231.0 | 359.5 | 3.42× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,354.8 | 1,271.7 | 3.42× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,055.5 | 96,356.8 | 3.43× faster |
| rollaxis | 1 × 3 | 518.5 | 151.3 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 553.8 | 161.4 | 3.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,702.3 | 3,991.8 | 3.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,410.0 | 95,963.7 | 3.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 467.2 | 135.9 | 3.44× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 467.2 | 135.9 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,857.1 | 2,285.7 | 3.44× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,529.0 | 1,608.0 | 3.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,406.3 | 1,280.8 | 3.44× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,476.8 | 3,625.0 | 3.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 468.0 | 135.9 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,457.0 | 1,003.7 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,925.2 | 60,327.3 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 562.1 | 163.1 | 3.45× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,787.5 | 6,900.0 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,847.6 | 2,276.2 | 3.45× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 23,962.5 | 6,950.0 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,837.2 | 1,112.5 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,508.0 | 1,017.0 | 3.45× faster |
| Output reuse: minimum | 8 × 3, float64 | 368.3 | 106.7 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 550.7 | 159.6 | 3.45× faster |
| Output reuse: multiply | 8 × 3, float64 | 367.7 | 106.5 | 3.45× faster |
| rollaxis | 16 × 64 | 522.5 | 151.2 | 3.45× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,384.3 | 95,848.3 | 3.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,011.0 | 95,715.3 | 3.46× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,596.0 | 1,328.7 | 3.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,401.8 | 1,272.5 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 551.4 | 159.3 | 3.46× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.1 | 198.4 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,081.0 | 2,333.3 | 3.46× faster |
| Output reuse: add | 8 × 3, float64 | 369.8 | 106.7 | 3.46× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,340.0 | 10,200.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 556.7 | 160.6 | 3.47× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 130,533.3 | 37,666.7 | 3.47× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,995.5 | 1,441.0 | 3.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,278.7 | 945.5 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,933.3 | 2,285.7 | 3.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 471.9 | 135.9 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,066.7 | 2,323.8 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,851.6 | 3,985.9 | 3.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,976.2 | 2,295.2 | 3.48× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,626.5 | 4,782.7 | 3.48× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,625.0 | 755.0 | 3.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,947.6 | 2,285.7 | 3.48× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,400.0 | 7,012.5 | 3.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,537.5 | 5,612.5 | 3.48× faster |
| Output reuse: fmin | 8 × 3, float64 | 370.8 | 106.5 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,465.7 | 1,282.5 | 3.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 473.4 | 135.9 | 3.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,765.0 | 8,256.0 | 3.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,484.3 | 3,582.0 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,957.1 | 2,281.0 | 3.49× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,725.0 | 6,800.0 | 3.49× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 131,600.0 | 37,700.0 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 577.1 | 165.2 | 3.49× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,612.5 | 5,612.5 | 3.49× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 344,040.0 | 98,440.0 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 575.3 | 164.6 | 3.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,082.2 | 96,124.0 | 3.50× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,915.7 | 95,172.5 | 3.50× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,307.0 | 60,398.7 | 3.50× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 700.1 | 3.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,775.0 | 5,650.0 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 555.8 | 158.6 | 3.50× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,466.2 | 703.5 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 556.4 | 158.6 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 568.8 | 162.2 | 3.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,600.0 | 5,587.5 | 3.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 333,522.5 | 95,077.8 | 3.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,650.0 | 5,600.0 | 3.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,612.5 | 5,587.5 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 578.3 | 164.7 | 3.51× faster |
| diff | 1,024 elements | 1,591.0 | 453.0 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 576.2 | 164.0 | 3.51× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 27,812.5 | 7,912.5 | 3.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,161.7 | 899.5 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,775.0 | 5,625.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,450.0 | 3.52× faster |
| interp | 3 elements | 650.8 | 185.0 | 3.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 580.5 | 165.0 | 3.52× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,972.5 | 844.7 | 3.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,317.5 | 2,079.0 | 3.52× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 24,862.5 | 7,062.5 | 3.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,675.0 | 5,587.5 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 57,466.6 | 16,300.0 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,927.7 | 3,949.2 | 3.53× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,920.5 | 1,111.3 | 3.53× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,136.4 | 3,436.4 | 3.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 370.0 | 104.8 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 574.2 | 162.4 | 3.54× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,075,360.0 | 586,980.0 | 3.54× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,305.0 | 1,500.0 | 3.54× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,884.3 | 1,098.2 | 3.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 369.7 | 104.5 | 3.54× faster |
| interp.unordered | 3 elements | 651.8 | 184.0 | 3.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,914.3 | 1,385.7 | 3.55× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,205.7 | 60,387.0 | 3.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,231.7 | 910.7 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 576.6 | 162.4 | 3.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,207.0 | 903.1 | 3.55× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,150.0 | 6,800.0 | 3.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,643.2 | 462.5 | 3.55× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,183.3 | 76,888.5 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,633.3 | 15,933.3 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,900.0 | 16,000.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 15,900.0 | 3.56× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,200.0 | 6,800.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,600.0 | 15,900.0 | 3.56× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,256.1 | 633.3 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,766.7 | 15,933.4 | 3.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,963.5 | 1,954.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,666.6 | 15,900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,248.4 | 630.9 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 15,933.3 | 3.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,790.5 | 1,342.9 | 3.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,344.2 | 937.3 | 3.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,322.3 | 4,012.9 | 3.57× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 699.9 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.1 | 699.9 | 3.57× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,918.2 | 3,336.4 | 3.57× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 11,990.9 | 3,354.5 | 3.57× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,680.9 | 1,309.5 | 3.57× faster |
| Output reuse: remainder | 8 × 3, float64 | 585.5 | 163.8 | 3.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,314.0 | 1,763.5 | 3.58× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 216,309.8 | 60,411.0 | 3.58× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,318.7 | 925.0 | 3.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,009.1 | 3,345.5 | 3.59× faster |
| ix | 1,024 elements | 1,494.0 | 416.1 | 3.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,914.3 | 1,366.7 | 3.60× faster |
| broadcast arrays | 3 elements | 857.7 | 238.2 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 249.9 | 3.60× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,943.0 | 1,094.2 | 3.60× faster |
| Array method: min | 3 elements | 406.5 | 112.7 | 3.61× faster |
| broadcast arrays | 1,024 elements | 855.8 | 236.8 | 3.61× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,374,100.0 | 932,280.0 | 3.62× faster |
| nanmin | 1,024 elements, finite/NaN | 1,888.0 | 521.2 | 3.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,795.2 | 1,323.8 | 3.62× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,709.5 | 1,300.0 | 3.62× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,282.5 | 629.8 | 3.62× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,744.5 | 31,338.8 | 3.63× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,355.5 | 1,750.0 | 3.63× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,331.8 | 917.3 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 638.7 | 175.8 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 300.0 | 3.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,135.2 | 4,989.8 | 3.63× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,437.0 | 670.5 | 3.63× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,299.0 | 76,721.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 634.4 | 174.2 | 3.64× faster |
| nanmax | 1,024 elements, finite/NaN | 1,907.8 | 523.8 | 3.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,343.4 | 3,935.9 | 3.64× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,592.0 | 1,258.5 | 3.65× faster |
| Array method: max | 3 elements | 410.7 | 112.6 | 3.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,593.3 | 1,257.0 | 3.65× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,857.1 | 1,328.6 | 3.66× faster |
| array equal | 3 elements | 969.3 | 265.0 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,964.3 | 2,722.3 | 3.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,828.6 | 1,319.0 | 3.66× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,929.8 | 2,709.5 | 3.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.2 | 1,500.1 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 693.7 | 189.1 | 3.67× faster |
| identity | 32 × 32 | 1,383.0 | 376.7 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 645.3 | 175.8 | 3.67× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,382.5 | 921.2 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,385.0 | 921.5 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,462.5 | 670.3 | 3.67× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,877.5 | 4,046.5 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 643.8 | 175.0 | 3.68× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,561.5 | 967.8 | 3.68× faster |
| ix | 3 elements | 1,469.5 | 399.3 | 3.68× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,341.5 | 907.0 | 3.68× faster |
| linalg.norm | 1,024 elements | 1,257.0 | 341.1 | 3.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,461.0 | 667.5 | 3.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,647.8 | 1,259.5 | 3.69× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,577.5 | 969.0 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,394.0 | 919.2 | 3.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 472.2 | 127.7 | 3.70× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 117,033.3 | 31,633.3 | 3.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,149.1 | 580.7 | 3.70× faster |
| Contour: bound column add | 40 × 2, float64 | 368.5 | 99.5 | 3.70× faster |
| Array method: sum | 3 elements | 408.2 | 110.2 | 3.70× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,490.0 | 4,990.0 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 1,699.9 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,415.5 | 921.3 | 3.71× faster |
| distance | 1,024 elements | 1,850.8 | 498.4 | 3.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,228.0 | 1,946.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,427.0 | 922.2 | 3.72× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 573.7 | 154.2 | 3.72× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,250.0 | 873.5 | 3.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,399.9 | 3,600.0 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,804.3 | 75,973.0 | 3.72× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,324,880.0 | 891,360.0 | 3.73× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,768.2 | 1,009.7 | 3.73× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,343.3 | 894.8 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 400.0 | 107.0 | 3.74× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,108.0 | 1,901.0 | 3.74× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,451.2 | 1,457.0 | 3.74× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 950.0 | 3.75× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,562.5 | 416.7 | 3.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,255.2 | 868.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,848.4 | 759.0 | 3.75× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,661.5 | 975.5 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,845.3 | 757.8 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,848.4 | 758.6 | 3.75× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,675.0 | 978.5 | 3.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,596.1 | 3,886.3 | 3.76× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,955.0 | 2,382.5 | 3.76× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 192,320.0 | 51,160.0 | 3.76× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 99,200.0 | 26,360.0 | 3.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 289,770.3 | 76,948.5 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 735.5 | 195.3 | 3.77× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,593.5 | 1,750.5 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,853.1 | 757.0 | 3.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,954.5 | 518.2 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,858.6 | 757.8 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 638.3 | 169.1 | 3.77× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,171.9 | 575.4 | 3.77× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,586.5 | 1,744.5 | 3.78× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 192,080.0 | 50,860.0 | 3.78× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,838.3 | 31,731.0 | 3.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.1 | 3,600.0 | 3.78× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,119.0 | 296.0 | 3.78× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,586.3 | 31,624.5 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,870.7 | 759.0 | 3.78× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,930.0 | 510.0 | 3.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,039.0 | 70,243.7 | 3.79× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,354,540.0 | 885,600.0 | 3.79× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,004,445.0 | 264,915.5 | 3.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,164.0 | 1,888.0 | 3.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,616.8 | 70,786.3 | 3.79× faster |
| isneginf | 1,024 elements | 1,320.2 | 347.5 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 638.3 | 168.0 | 3.80× faster |
| flatnonzero | 3 elements | 747.8 | 196.5 | 3.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,847.3 | 1,010.5 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,024.6 | 531.3 | 3.81× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 15,318.2 | 4,018.2 | 3.81× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,921.0 | 503.7 | 3.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,763.5 | 4,132.5 | 3.81× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,394.8 | 889.8 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 550.1 | 3.82× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,753.0 | 1,767.0 | 3.82× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,025.0 | 51,545.7 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,399.9 | 1,150.1 | 3.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,811.8 | 51,700.5 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 643.0 | 168.0 | 3.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,399.9 | 3,500.1 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,299.9 | 600.0 | 3.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 4,199.8 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 15,409.1 | 4,018.2 | 3.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,427.0 | 893.5 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 644.5 | 168.0 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 650.8 | 169.5 | 3.84× faster |
| argsort | 3 elements, non-monotonic | 795.2 | 207.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,269.8 | 70,339.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 272,212.3 | 70,787.5 | 3.85× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,182.0 | 51,510.0 | 3.85× faster |
| Output reuse: sum | 512 × 3, float64 | 4,157.7 | 1,080.5 | 3.85× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,660.0 | 49,800.0 | 3.85× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,240.0 | 2,660.0 | 3.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,011.0 | 522.2 | 3.85× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,868.5 | 70,328.2 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 752.7 | 195.3 | 3.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,250.0 | 843.0 | 3.86× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,776.5 | 979.5 | 3.86× faster |
| around | 3 elements | 670.2 | 173.5 | 3.86× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,042.0 | 528.3 | 3.87× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,290.0 | 2,660.0 | 3.87× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 230.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 800.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.1 | 800.0 | 3.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,300.7 | 851.7 | 3.88× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,610,300.0 | 415,240.0 | 3.88× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 15,563.6 | 4,009.1 | 3.88× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,789.0 | 975.5 | 3.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,197.2 | 822.2 | 3.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,999.9 | 3,600.0 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 702.3 | 180.5 | 3.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,603.5 | 925.0 | 3.90× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,893.0 | 51,540.5 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,939.1 | 1,523.4 | 3.90× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,992.7 | 511.0 | 3.90× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,805.0 | 975.5 | 3.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,799.0 | 973.5 | 3.90× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,125.8 | 544.5 | 3.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 644.1 | 164.8 | 3.91× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 190,860.0 | 48,840.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.1 | 1,099.9 | 3.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,650.0 | 1,699.9 | 3.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,049.6 | 523.4 | 3.92× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 31,337.5 | 8,000.0 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 707.0 | 180.5 | 3.92× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,318.3 | 30,701.8 | 3.92× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 172,790,050.0 | 44,088,266.7 | 3.92× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,196,860.0 | 815,460.0 | 3.92× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,637.7 | 30,752.5 | 3.92× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,250.5 | 826.8 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.7 | 507.8 | 3.93× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,314.2 | 842.3 | 3.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,653.0 | 30,396.8 | 3.94× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 862.2 | 219.0 | 3.94× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 586,180.0 | 148,760.0 | 3.94× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,147.7 | 291.2 | 3.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,179.8 | 806.8 | 3.94× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,938.0 | 491.0 | 3.95× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,941.0 | 491.0 | 3.95× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,942.0 | 491.0 | 3.96× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,817.2 | 30,543.0 | 3.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,750.0 | 441.7 | 3.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,129.7 | 536.7 | 3.97× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,754.2 | 441.7 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,290.0 | 828.2 | 3.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,197.0 | 52,355.0 | 3.98× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,096.0 | 778.3 | 3.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,207.5 | 806.0 | 3.98× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 98,600.0 | 24,766.7 | 3.98× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,103.5 | 528.3 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 590.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 600.0 | 3.98× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,485.2 | 52,312.0 | 3.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,215.7 | 806.8 | 3.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,068.0 | 518.8 | 3.99× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,240.0 | 30,408.2 | 3.99× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,954.0 | 490.0 | 3.99× faster |
| Output reuse: amax | 512 × 3, float64 | 9,323.0 | 2,336.5 | 3.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,326.0 | 833.5 | 3.99× faster |
| diff | 3 elements | 1,306.2 | 327.0 | 3.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,208.0 | 30,312.8 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.1 | 4.00× faster |
| identity | 2 × 2 | 1,083.8 | 271.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 464.2 | 116.0 | 4.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,131.5 | 52,487.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 481.0 | 120.1 | 4.00× faster |
| Output reuse: amin | 512 × 3, float64 | 9,318.0 | 2,326.5 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 467.3 | 116.5 | 4.01× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,765.0 | 439.8 | 4.01× faster |
| Array protocol: repr | 1,024 int64 elements | 15,765.0 | 3,926.6 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,249.8 | 808.5 | 4.02× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,475.0 | 5,837.5 | 4.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,606.2 | 896.5 | 4.02× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,005.0 | 995.0 | 4.03× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,645.6 | 408.8 | 4.03× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,999.2 | 992.5 | 4.03× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,946.7 | 2,468.2 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,093.8 | 519.5 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 486.1 | 120.6 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 467.7 | 115.9 | 4.04× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,121.0 | 525.5 | 4.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,749.9 | 3,900.0 | 4.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,117.2 | 524.2 | 4.04× faster |
| coplanar: integer points | 10,000 elements | 67,785.0 | 16,773.7 | 4.04× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,960.0 | 485.0 | 4.04× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 127,259.5 | 31,474.8 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,562.8 | 52,302.5 | 4.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,633.8 | 403.7 | 4.05× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,960.0 | 484.0 | 4.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,199.9 | 4,000.0 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 462.3 | 114.1 | 4.05× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,500.0 | 46,260.0 | 4.05× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,726.5 | 1,659.5 | 4.05× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,241.7 | 799.8 | 4.05× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 99,800.0 | 24,600.0 | 4.06× faster |
| unique: return index | 512 elements | 13,310.0 | 3,280.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 461.2 | 113.6 | 4.06× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,964.0 | 483.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 462.4 | 113.5 | 4.07× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,347.2 | 821.5 | 4.07× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 99,466.6 | 24,400.0 | 4.08× faster |
| array equiv | 3 elements | 1,129.3 | 276.8 | 4.08× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,959.0 | 480.0 | 4.08× faster |
| Array protocol: contains | 1,024 int64 elements | 1,226.6 | 300.3 | 4.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,131.5 | 277.0 | 4.08× faster |
| vstack | 1,024 elements | 1,972.5 | 482.7 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 488.2 | 119.5 | 4.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,762.8 | 431.3 | 4.09× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,820.0 | 45,940.0 | 4.09× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,301.5 | 562.7 | 4.09× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,045.0 | 500.0 | 4.09× faster |
| Arguments: interp period | 512 elements | 11,125.0 | 2,720.0 | 4.09× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,465,340.0 | 358,020.0 | 4.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,978.5 | 727.7 | 4.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,377.2 | 824.5 | 4.10× faster |
| nonzero | 1,024 elements | 2,958.5 | 722.2 | 4.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,987.7 | 729.2 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 489.6 | 119.5 | 4.10× faster |
| Array method: any | 3 elements | 775.3 | 189.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.7 | 113.4 | 4.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,981.5 | 724.6 | 4.11× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,981.5 | 724.6 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 483.0 | 117.3 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 714.5 | 173.4 | 4.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 100,100.0 | 24,266.7 | 4.12× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,358.5 | 812.0 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 484.2 | 117.0 | 4.14× faster |
| Output reuse: less equal | 8 × 3, float64 | 372.5 | 90.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 483.9 | 116.9 | 4.14× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,520.0 | 45,520.0 | 4.14× faster |
| Output reuse: greater | 8 × 3, float64 | 371.5 | 89.5 | 4.15× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,347.0 | 806.2 | 4.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,229.2 | 777.7 | 4.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,002.0 | 482.0 | 4.15× faster |
| repeat | 3 elements | 617.3 | 148.5 | 4.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,224.0 | 774.8 | 4.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 485.4 | 116.6 | 4.16× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,227.5 | 775.0 | 4.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,491,600.0 | 358,040.0 | 4.17× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,312.0 | 795.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,363.8 | 806.5 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,037.1 | 488.3 | 4.17× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 187,320.0 | 44,880.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 868.0 | 207.4 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 889.5 | 212.5 | 4.19× faster |
| Output reuse: less | 8 × 3, float64 | 374.8 | 89.5 | 4.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 900.0 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 860.9 | 205.5 | 4.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,575.0 | 1,330.0 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,099.2 | 500.8 | 4.19× faster |
| Output reuse: not equal | 8 × 3, float64 | 376.3 | 89.7 | 4.19× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 15,454.6 | 3,681.8 | 4.20× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,006.7 | 478.0 | 4.20× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 447.2 | 106.5 | 4.20× faster |
| Output reuse: equal | 8 × 3, float64 | 377.0 | 89.7 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 863.3 | 205.5 | 4.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,862.0 | 680.5 | 4.21× faster |
| Output reuse: greater equal | 8 × 3, float64 | 374.5 | 89.0 | 4.21× faster |
| Output reuse: mean | 512 × 3, float64 | 5,290.0 | 1,256.7 | 4.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,652.0 | 44,557.0 | 4.21× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,950.0 | 700.0 | 4.21× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,868.5 | 46,202.0 | 4.22× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 21,775.0 | 5,162.5 | 4.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,030.9 | 481.3 | 4.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,013.3 | 46,211.8 | 4.22× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,741.7 | 412.5 | 4.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.1 | 2,699.9 | 4.22× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,024,220.0 | 715,820.0 | 4.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.4 | 501.2 | 4.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,850.0 | 46,085.0 | 4.23× faster |
| inner | 3 elements | 537.0 | 127.0 | 4.23× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,541.0 | 837.0 | 4.23× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,511.5 | 357.0 | 4.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 849.9 | 4.24× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,997.7 | 471.5 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,635.0 | 44,512.8 | 4.24× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,509.5 | 591.7 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 888.7 | 209.4 | 4.24× faster |
| ptp | 3 elements | 1,512.3 | 356.3 | 4.24× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,366.5 | 792.5 | 4.25× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 849.9 | 200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,099.9 | 1,200.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: full dtype | 8 × 3, int64 | 672.0 | 158.0 | 4.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,446.5 | 45,919.3 | 4.26× faster |
| argmin | 3 elements | 696.5 | 163.5 | 4.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,456.5 | 810.8 | 4.26× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,894.0 | 4,194.0 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 893.4 | 209.4 | 4.27× faster |
| cumsum | 1,024 elements | 4,307.2 | 1,008.5 | 4.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.2 | 1,100.1 | 4.27× faster |
| argmax | 3 elements | 699.2 | 163.5 | 4.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 540.0 | 4.28× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,071,720.0 | 717,500.0 | 4.28× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,500.0 | 44,720.0 | 4.28× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,704.5 | 44,289.2 | 4.28× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,979.0 | 462.0 | 4.28× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,986.0 | 463.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,302.7 | 769.9 | 4.29× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,593,680.0 | 836,800.0 | 4.29× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.8 | 104.0 | 4.30× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.5 | 102.5 | 4.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.2 | 197.8 | 4.30× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,150.5 | 500.0 | 4.30× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,346.8 | 777.5 | 4.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,087.0 | 949.2 | 4.31× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,798.0 | 44,293.5 | 4.31× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,741.7 | 404.2 | 4.31× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,996.0 | 463.0 | 4.31× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,617,960.0 | 838,260.0 | 4.32× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 191,660.0 | 44,360.0 | 4.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,950.0 | 450.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.1 | 299.9 | 4.34× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,846.0 | 886.8 | 4.34× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,001.0 | 460.0 | 4.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,749.9 | 2,700.0 | 4.35× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,677.0 | 1,764.0 | 4.35× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,860.0 | 886.3 | 4.36× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,067.0 | 474.5 | 4.36× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,000.0 | 459.0 | 4.36× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,009.0 | 461.0 | 4.36× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,935.5 | 444.0 | 4.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,286.8 | 524.3 | 4.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,304.0 | 25,509.8 | 4.36× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,019.5 | 25,662.5 | 4.37× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,013.0 | 461.0 | 4.37× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,018.0 | 462.0 | 4.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 441.5 | 101.0 | 4.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,371.5 | 313.8 | 4.37× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,161.5 | 4,383.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.1 | 800.0 | 4.38× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,988.0 | 453.0 | 4.39× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,310.0 | 526.2 | 4.39× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,985.0 | 452.0 | 4.39× faster |
| Array method: all | 1,024 elements | 1,182.9 | 269.0 | 4.40× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,992.0 | 453.0 | 4.40× faster |
| hstack | 1,024 elements | 1,536.4 | 349.4 | 4.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 250.0 | 4.40× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 589,800.0 | 133,960.0 | 4.40× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,950,880.0 | 896,620.0 | 4.41× faster |
| full like | 3 elements | 695.2 | 157.7 | 4.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,803.0 | 861.7 | 4.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.3 | 102.0 | 4.41× faster |
| Arguments: full like dtype | 8 × 3, int64 | 832.7 | 188.5 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| take | 3 elements | 639.0 | 144.5 | 4.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.1 | 2,600.0 | 4.42× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,726.8 | 46,275.7 | 4.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,837.5 | 866.5 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 699.9 | 4.43× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,008.0 | 5,871.5 | 4.43× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,178.4 | 266.0 | 4.43× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,158.6 | 486.3 | 4.44× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,930.5 | 41,655.3 | 4.44× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,008.0 | 452.0 | 4.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,246.5 | 280.3 | 4.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 2,650.0 | 4.45× faster |
| column stack | 3 elements | 1,289.2 | 289.5 | 4.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,625.3 | 41,638.8 | 4.46× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,026.5 | 454.2 | 4.46× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,026.0 | 454.0 | 4.46× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 16,681.8 | 3,736.4 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 1,500.0 | 4.47× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,028.0 | 454.0 | 4.47× faster |
| flatnonzero | 1,024 elements | 3,341.5 | 748.0 | 4.47× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,089.0 | 5,840.0 | 4.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 660.0 | 4.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,250.0 | 5,645.0 | 4.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,630.0 | 4.48× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,671.5 | 41,437.5 | 4.48× faster |
| meshgrid | two 32-element vectors | 7,291.2 | 1,626.8 | 4.48× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,251.2 | 46,016.0 | 4.48× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 23,312.5 | 5,200.0 | 4.48× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 383,280.0 | 85,460.0 | 4.48× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,287.5 | 509.8 | 4.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,018.0 | 449.0 | 4.49× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 220.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 540.0 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,699.0 | 377.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 299.9 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 299.9 | 4.50× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,103,480.0 | 689,320.0 | 4.50× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,023.0 | 449.0 | 4.51× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,160,660.0 | 257,380.0 | 4.51× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,199.5 | 41,933.0 | 4.51× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,929.7 | 426.5 | 4.52× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 170.0 | 4.53× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,684.2 | 1,033.3 | 4.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,919.8 | 864.0 | 4.54× faster |
| Output reuse: std | 512 × 3, float64 | 14,069.0 | 3,101.0 | 4.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 866.0 | 190.7 | 4.54× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,926.5 | 424.3 | 4.54× faster |
| Output reuse: var | 512 × 3, float64 | 13,333.5 | 2,927.2 | 4.55× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,012,180.0 | 661,060.0 | 4.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.1 | 4.57× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,996.2 | 873.7 | 4.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,815.0 | 5,640.0 | 4.58× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,462.5 | 5,125.0 | 4.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,375.0 | 45,046.5 | 4.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.0 | 190.5 | 4.58× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,512.5 | 5,125.0 | 4.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,885.0 | 5,640.0 | 4.59× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,537.5 | 5,125.0 | 4.59× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,944.8 | 45,271.7 | 4.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,781.5 | 40,972.0 | 4.61× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,970.0 | 3,030.0 | 4.61× faster |
| Arguments: std correction | 512 × 3, float64 | 14,020.0 | 3,040.0 | 4.61× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,700.0 | 5,137.5 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,986.3 | 646.1 | 4.62× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,991.0 | 430.3 | 4.63× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,640.4 | 354.4 | 4.63× faster |
| full | 3 elements | 545.2 | 117.8 | 4.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,944.5 | 851.8 | 4.63× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,134.0 | 23,963.0 | 4.64× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,002.5 | 431.7 | 4.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 230.0 | 4.65× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,338.0 | 932.0 | 4.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,267.0 | 272.0 | 4.66× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,550.0 | 2,905.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,450.5 | 23,891.2 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,285.0 | 3,060.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 13,465.0 | 2,880.0 | 4.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,180.0 | 680.0 | 4.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,296.3 | 23,791.2 | 4.68× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,390.0 | 2,860.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 290.0 | 4.69× faster |
| Arguments: ones dtype | 8 × 3, int64 | 666.0 | 142.0 | 4.69× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,485.8 | 529.2 | 4.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 470.0 | 4.70× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,372.0 | 927.5 | 4.71× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,508.0 | 532.0 | 4.71× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,472.7 | 23,638.2 | 4.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,984.0 | 844.7 | 4.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,181.5 | 673.8 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,327.8 | 704.5 | 4.72× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,003.7 | 847.5 | 4.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,600.0 | 5,630.0 | 4.72× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,168.4 | 1,093.0 | 4.73× faster |
| moveaxis | 1 × 3 | 1,709.2 | 361.2 | 4.73× faster |
| moveaxis | 16 × 64 | 1,720.0 | 363.5 | 4.73× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,273.5 | 23,727.5 | 4.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 592.8 | 125.3 | 4.73× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,671.9 | 986.0 | 4.74× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,743.0 | 23,558.5 | 4.74× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,834.2 | 23,771.8 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,094.0 | 40,670.0 | 4.75× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,682.5 | 986.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,899.9 | 400.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 400.0 | 4.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,815.0 | 5,640.0 | 4.75× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,142.7 | 871.2 | 4.75× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,150.9 | 1,080.7 | 4.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,995.4 | 627.7 | 4.77× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 712,700.0 | 149,240.0 | 4.78× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 463.2 | 97.0 | 4.78× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 462.5 | 96.7 | 4.78× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,598,860.0 | 752,620.0 | 4.78× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 598,860.0 | 125,220.0 | 4.78× faster |
| round | 3 elements | 648.5 | 135.4 | 4.79× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 985,584.5 | 205,696.8 | 4.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,727,720.0 | 569,160.0 | 4.79× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,403.0 | 2,170.5 | 4.79× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 3,565.0 | 4.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.0 | 5,630.0 | 4.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,072.3 | 640.0 | 4.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,545.5 | 40,733.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 499.9 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 499.9 | 4.80× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,160.7 | 657.5 | 4.81× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,673.7 | 971.9 | 4.81× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,453.5 | 925.5 | 4.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,063.7 | 843.0 | 4.82× faster |
| integer operator.matmul | 3 elements, int64 | 495.0 | 102.5 | 4.83× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,956.1 | 1,026.3 | 4.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,098.5 | 641.5 | 4.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 470.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.1 | 4.83× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,070.8 | 635.4 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,087.7 | 638.5 | 4.84× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,989.5 | 43,834.3 | 4.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,973.7 | 1,028.1 | 4.84× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,705.3 | 971.9 | 4.84× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,486.5 | 926.5 | 4.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,275.0 | 5,630.0 | 4.84× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,833.3 | 996.5 | 4.85× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,971.9 | 1,024.6 | 4.85× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,966.7 | 1,022.8 | 4.86× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,984.2 | 1,026.3 | 4.86× faster |
| isposinf | 1,024 elements | 1,689.5 | 347.8 | 4.86× faster |
| mean: empty rows | 576 elements | 4,218.8 | 868.2 | 4.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,503.5 | 926.5 | 4.86× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,156.0 | 42,588.3 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,995.0 | 410.0 | 4.87× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,727.5 | 355.0 | 4.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,293.0 | 470.0 | 4.88× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,966.7 | 1,015.8 | 4.89× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,856.1 | 993.0 | 4.89× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,659.2 | 42,237.8 | 4.89× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,769.5 | 21,187.5 | 4.90× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,098.5 | 632.3 | 4.90× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,852.6 | 989.5 | 4.90× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,840.4 | 986.0 | 4.91× faster |
| integer divide | 3 elements, int64 | 560.2 | 114.0 | 4.92× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,699.5 | 2,174.0 | 4.92× faster |
| vstack | 3 elements | 1,347.5 | 273.5 | 4.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,390,080.0 | 890,060.0 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,425.0 | 42,251.0 | 4.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,030.7 | 39,119.3 | 4.93× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 216,543.5 | 43,879.0 | 4.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,677.2 | 947.4 | 4.94× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,517.0 | 42,230.7 | 4.94× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,684.2 | 947.4 | 4.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,661.0 | 42,095.8 | 4.96× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,868.4 | 980.7 | 4.96× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 16,751.5 | 3,374.2 | 4.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,861.4 | 978.9 | 4.97× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,189.2 | 39,285.5 | 4.97× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,295.0 | 260.0 | 4.98× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,613.5 | 925.0 | 4.99× faster |
| indices | 32 × 32 | 2,432.7 | 487.7 | 4.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,965.5 | 42,480.3 | 4.99× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,109.0 | 39,084.7 | 4.99× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,137.0 | 39,062.7 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 212,232.0 | 42,448.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 400.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 400.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 4,466.0 | 891.8 | 5.01× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 287,866.7 | 57,466.6 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,442.3 | 38,959.3 | 5.02× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 212,709.8 | 42,205.0 | 5.04× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,693.7 | 39,600.2 | 5.04× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,146.5 | 39,086.5 | 5.04× faster |
| integer true divide | 3 elements, int64 | 575.6 | 113.9 | 5.05× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 314,374.8 | 62,090.2 | 5.06× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,138.5 | 36,953.7 | 5.06× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 201,099.2 | 39,671.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 1,643.0 | 324.0 | 5.07× faster |
| Arguments: fromiter count | 512 Python integers | 7,380.0 | 1,450.0 | 5.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 310.0 | 5.10× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,057.2 | 36,693.3 | 5.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,600.0 | 1,490.5 | 5.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,604.8 | 1,490.5 | 5.10× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 270,391.8 | 52,943.5 | 5.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,595.2 | 1,485.7 | 5.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,734.0 | 534.4 | 5.12× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 160.0 | 5.12× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,809.0 | 36,631.7 | 5.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,756.2 | 534.4 | 5.16× faster |
| array | 1,024 elements | 21,057.5 | 4,079.6 | 5.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 915.0 | 5.17× faster |
| stack | 1,024 elements | 1,935.6 | 374.3 | 5.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,751.0 | 38,421.7 | 5.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,769.9 | 535.2 | 5.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,666.7 | 1,481.0 | 5.18× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,307,800.0 | 638,300.0 | 5.18× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,469.7 | 38,293.2 | 5.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 370.0 | 5.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 370.0 | 5.19× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,909.5 | 2,096.7 | 5.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,643.9 | 315.8 | 5.21× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,820.0 | 1,310.0 | 5.21× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,123.5 | 791.5 | 5.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.0 | 525.8 | 5.23× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,584.5 | 36,653.5 | 5.23× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,049.9 | 200.0 | 5.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,700.0 | 10,800.0 | 5.25× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,940.2 | 35,347.0 | 5.26× faster |
| sum | 1,024 elements | 1,133.9 | 215.4 | 5.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,258.2 | 239.0 | 5.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,181.8 | 35,363.3 | 5.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.5 | 520.3 | 5.27× faster |
| operator.matmul | 3 elements | 518.0 | 98.2 | 5.27× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,700.0 | 322.0 | 5.28× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,550.0 | 293.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,526.0 | 35,214.5 | 5.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.5 | 294.0 | 5.31× faster |
| zeros like | 1,024 elements | 876.3 | 165.0 | 5.31× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,862.5 | 3,737.5 | 5.31× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,541.5 | 2,735.0 | 5.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 310.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.8 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,788.5 | 35,206.0 | 5.33× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,547.0 | 290.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,599.9 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,599.9 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,525.0 | 3,650.0 | 5.35× faster |
| matmul | 3 elements | 501.6 | 93.7 | 5.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,604.2 | 860.2 | 5.35× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,653.5 | 1,241.5 | 5.36× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,683.0 | 314.0 | 5.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,210.0 | 35,241.0 | 5.37× faster |
| fromiter | 1,024 elements | 14,199.5 | 2,640.3 | 5.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,712.5 | 3,662.5 | 5.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,800.0 | 3,675.0 | 5.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,687.5 | 3,650.0 | 5.39× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,348.5 | 805.5 | 5.40× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,591,400.0 | 294,760.0 | 5.40× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,791,960.0 | 887,520.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 499.9 | 5.40× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,651.2 | 6,784.0 | 5.40× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 406,820.0 | 75,220.0 | 5.41× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,346.5 | 803.5 | 5.41× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,310.0 | 2,460.0 | 5.41× faster |
| clip | 3 elements | 1,250.5 | 230.9 | 5.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,662.8 | 860.8 | 5.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.6 | 503.1 | 5.42× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,497,980.0 | 829,780.0 | 5.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,783.5 | 35,192.5 | 5.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,723.0 | 501.2 | 5.43× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,420,480.0 | 445,480.0 | 5.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,250.0 | 230.0 | 5.43× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,718.0 | 316.0 | 5.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,566.5 | 655.3 | 5.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,675.0 | 3,612.5 | 5.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 2,400.0 | 5.46× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,307.8 | 35,027.2 | 5.46× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,610,000.0 | 294,440.0 | 5.47× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,600.3 | 657.8 | 5.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,512.5 | 3,550.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.9 | 1,000.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 299.9 | 5.50× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,433.2 | 804.0 | 5.51× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,350.9 | 970.2 | 5.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,631.5 | 658.3 | 5.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.6 | 10,266.7 | 5.52× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,717.0 | 311.0 | 5.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,662.5 | 3,550.0 | 5.54× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,250.0 | 5,100.0 | 5.54× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 417,100.0 | 75,160.0 | 5.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,350.0 | 2,400.0 | 5.56× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 270,852.5 | 48,624.2 | 5.57× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,992.0 | 357.0 | 5.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 57,000.0 | 10,200.0 | 5.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,499.8 | 267.2 | 5.61× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 29,956.3 | 5,321.3 | 5.63× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,645.0 | 2,600.0 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,953.0 | 701.5 | 5.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,933.3 | 10,100.0 | 5.64× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,877.2 | 864.9 | 5.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,600.0 | 10,033.3 | 5.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,549.9 | 2,400.0 | 5.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,873.7 | 863.2 | 5.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,066.7 | 1,428.6 | 5.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,999.9 | 2,300.1 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.1 | 300.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 300.1 | 5.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,099.9 | 899.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,366.7 | 945.6 | 5.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,061.9 | 1,419.0 | 5.68× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,710.0 | 2,060.0 | 5.68× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,907.0 | 861.4 | 5.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,510.8 | 264.5 | 5.71× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,572.0 | 275.0 | 5.72× faster |
| broadcast shapes | 1,024 elements | 846.5 | 148.0 | 5.72× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,785.0 | 2,060.0 | 5.72× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| integer operator.true divide | 3 elements, int64 | 588.9 | 102.9 | 5.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 8,047.6 | 1,404.8 | 5.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,894.7 | 854.4 | 5.73× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,919.0 | 1,381.0 | 5.73× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,705.0 | 297.0 | 5.74× faster |
| broadcast shapes | 3 elements | 853.8 | 148.2 | 5.76× faster |
| unique: return index | 8 elements | 2,880.0 | 500.0 | 5.76× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,795,080.0 | 657,080.0 | 5.78× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 9,833.3 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 899.9 | 5.78× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,566.0 | 271.0 | 5.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.6 | 9,800.0 | 5.78× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,131.5 | 28,528.5 | 5.79× faster |
| Arguments: unique options | 512 elements | 20,725.0 | 3,580.0 | 5.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,733.4 | 9,800.0 | 5.79× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 434,640.0 | 75,000.0 | 5.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,976.2 | 1,376.2 | 5.80× faster |
| argwhere | 1,024 elements | 4,000.9 | 690.2 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 249.9 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,271.1 | 218.7 | 5.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,914.3 | 1,361.9 | 5.81× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 306.3 | 5.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,709.0 | 294.0 | 5.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.1 | 5.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,904.8 | 1,357.1 | 5.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,499.9 | 600.0 | 5.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 1,800.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,289.8 | 221.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.1 | 299.9 | 5.84× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.2 | 631.0 | 5.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,981.0 | 1,366.7 | 5.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,275.0 | 3,300.0 | 5.84× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 31,402.5 | 5,375.7 | 5.84× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,764.8 | 301.5 | 5.85× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.0 | 310.0 | 5.86× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,000.0 | 2,220.0 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,325.0 | 3,300.0 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,325.0 | 3,300.0 | 5.86× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,010.0 | 2,220.0 | 5.86× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,713.0 | 292.0 | 5.87× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 310.0 | 5.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,325.0 | 3,287.5 | 5.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,663.7 | 622.8 | 5.88× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,954.6 | 3,390.9 | 5.88× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,550.0 | 3,660.0 | 5.89× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,726.0 | 293.0 | 5.89× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 907.8 | 154.0 | 5.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,894.3 | 660.5 | 5.90× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 293,014.0 | 49,688.3 | 5.90× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,724.0 | 629.3 | 5.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,924.5 | 663.0 | 5.92× faster |
| zeros like: dtype=int | 8 elements | 770.0 | 130.0 | 5.92× faster |
| ones like | 3 elements | 822.0 | 138.5 | 5.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,705.9 | 286.7 | 5.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,962.3 | 664.7 | 5.96× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,146,760.0 | 192,160.0 | 5.97× faster |
| rad2deg | 1,024 elements | 1,212.7 | 203.2 | 5.97× faster |
| radians | 1,024 elements | 1,212.7 | 202.9 | 5.98× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,152,220.0 | 192,580.0 | 5.98× faster |
| deg2rad | 1,024 elements | 1,215.1 | 203.0 | 5.98× faster |
| in-place subtract | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place left shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place right shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| degrees | 1,024 elements | 1,215.9 | 202.8 | 5.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.1 | 6.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 310.0 | 6.00× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 130.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 899.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 249.9 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 249.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,721.1 | 286.7 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,719.9 | 285.9 | 6.02× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,670.0 | 12,062.5 | 6.02× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,633.3 | 22,666.7 | 6.03× faster |
| outer | 3 elements | 1,206.0 | 199.7 | 6.04× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,375,360.0 | 888,760.0 | 6.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,286.7 | 212.5 | 6.06× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,817.0 | 6,235.5 | 6.06× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 30,900.0 | 5,087.5 | 6.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,983.1 | 490.8 | 6.08× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,984.0 | 26,631.2 | 6.08× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 822.0 | 135.0 | 6.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,500.0 | 9,266.7 | 6.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,757.5 | 288.0 | 6.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,499.9 | 900.1 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.2 | 900.1 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,499.9 | 900.0 | 6.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,266.6 | 9,200.0 | 6.12× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,156.2 | 1,002.8 | 6.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 1,600.0 | 6.16× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 521,706.0 | 84,636.0 | 6.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 1,700.1 | 6.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 890.0 | 6.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,219,100.0 | 358,820.0 | 6.18× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 132,167.8 | 21,369.0 | 6.19× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,054.8 | 493.3 | 6.19× faster |
| Arguments: flip axis | 8 × 3, float64 | 997.5 | 161.0 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 500.1 | 6.20× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,920.7 | 632.5 | 6.20× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 137,233.3 | 22,133.3 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,549.8 | 249.9 | 6.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 249.9 | 6.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.1 | 249.9 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.1 | 499.9 | 6.20× faster |
| hstack | 3 elements | 981.7 | 158.3 | 6.20× faster |
| Array method: all | 3 elements | 667.1 | 107.4 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,301.2 | 209.4 | 6.21× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 444,442.0 | 71,412.0 | 6.22× faster |
| expand dims | 1,024 elements | 1,068.0 | 171.5 | 6.23× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,430.0 | 870.0 | 6.24× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 322,866.6 | 51,700.0 | 6.25× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,463.6 | 3,436.3 | 6.25× faster |
| all | 1,024 elements | 1,615.0 | 258.5 | 6.25× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 10,800.0 | 1,727.3 | 6.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,150.2 | 2,099.9 | 6.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 350.1 | 6.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,283.2 | 203.9 | 6.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,963.3 | 629.2 | 6.30× faster |
| broadcast to | 1,024 elements | 1,532.3 | 243.2 | 6.30× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,820,340.0 | 447,020.0 | 6.31× faster |
| broadcast to | 3 elements | 1,525.0 | 241.5 | 6.31× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,254.3 | 6,374.5 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,981.5 | 470.8 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.1 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,899.9 | 299.9 | 6.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| ones | 3 elements | 595.0 | 93.8 | 6.35× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,979.0 | 625.2 | 6.36× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 305,060.0 | 47,694.3 | 6.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,599.9 | 249.9 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 499.9 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 249.9 | 6.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 249.9 | 6.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,120.0 | 4,860.0 | 6.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 1,699.9 | 6.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.2 | 1,699.9 | 6.41× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,875.2 | 16,030.0 | 6.42× faster |
| integer true divide | 1,024 elements, int64 | 1,721.1 | 267.9 | 6.42× faster |
| integer divide | 1,024 elements, int64 | 1,723.8 | 267.8 | 6.44× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,101.2 | 16,013.5 | 6.44× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,595.0 | 4,900.0 | 6.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,017.5 | 12,094.5 | 6.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,404.5 | 6,255.0 | 6.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,294.1 | 200.0 | 6.47× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,334.2 | 205.8 | 6.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,953.0 | 762.5 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.1 | 300.1 | 6.50× faster |
| cumsum | 3 elements | 876.2 | 134.5 | 6.51× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,335,300.0 | 511,760.0 | 6.52× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,961.5 | 759.5 | 6.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.1 | 1,500.0 | 6.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,389.1 | 365.6 | 6.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 2,000.0 | 6.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,317.2 | 656.8 | 6.57× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 809,951.2 | 122,993.0 | 6.59× faster |
| Output reuse: stack | 8 × 3, float64 | 1,581.0 | 240.0 | 6.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,178.5 | 330.5 | 6.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,355.2 | 660.5 | 6.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,299.9 | 500.1 | 6.60× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 809,138.8 | 122,586.5 | 6.60× faster |
| isneginf | 3 elements | 924.5 | 139.8 | 6.62× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,164.5 | 15,558.5 | 6.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,414.8 | 213.3 | 6.63× faster |
| meshgrid | two 3-element vectors | 6,725.5 | 1,012.2 | 6.64× faster |
| diagflat | 32 elements | 2,795.0 | 420.5 | 6.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,389.8 | 209.0 | 6.65× faster |
| Arguments: split axis | 512 × 3, float64 | 3,865.0 | 580.0 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 299.9 | 6.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,920.0 | 4,180.0 | 6.68× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,153.0 | 15,441.7 | 6.68× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,815.2 | 2,658.8 | 6.70× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,858.3 | 15,346.0 | 6.70× faster |
| linspace: dtype=int64 | 512 samples | 4,290.0 | 640.0 | 6.70× faster |
| Array method: any | 1,024 elements | 1,268.0 | 188.3 | 6.74× faster |
| cross | 1,024 × 3 | 17,005.5 | 2,521.7 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 2,000.0 | 6.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 2,000.0 | 6.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,354.7 | 15,310.8 | 6.75× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,123.3 | 15,275.5 | 6.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,736.1 | 257.0 | 6.75× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 330,033.3 | 48,800.1 | 6.76× faster |
| linspace: dtype=bool | 512 samples | 3,935.0 | 580.0 | 6.78× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,428.6 | 652.4 | 6.79× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,428.6 | 652.4 | 6.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,416.4 | 208.6 | 6.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.1 | 1,499.9 | 6.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,699.9 | 249.9 | 6.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 249.9 | 6.80× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 338,166.6 | 49,700.0 | 6.80× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 818,560.0 | 119,940.0 | 6.82× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,330,160.0 | 487,380.0 | 6.83× faster |
| expand dims | 3 elements | 1,059.0 | 154.7 | 6.84× faster |
| 2D vector dot product | pre-existing rows | 405.9 | 59.3 | 6.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.3 | 163.0 | 6.85× faster |
| random.uniform | 3 elements | 1,238.3 | 180.7 | 6.85× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,612.8 | 381.0 | 6.86× faster |
| dot | 3 elements | 407.8 | 59.4 | 6.86× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 356,600.0 | 51,966.7 | 6.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 1,499.9 | 6.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,527.0 | 658.5 | 6.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 445,902.0 | 64,760.0 | 6.89× faster |
| 3D vector dot product | pre-existing rows | 410.3 | 59.4 | 6.91× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,409.3 | 638.2 | 6.91× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,422.0 | 639.5 | 6.91× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 447,605.5 | 64,710.0 | 6.92× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,050.0 | 730.0 | 6.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 430.0 | 6.93× faster |
| fabs | 1,024 elements | 1,560.5 | 225.0 | 6.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,612.5 | 232.0 | 6.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,135.2 | 163.0 | 6.96× faster |
| determinant | 3 × 3 | 1,437.1 | 206.2 | 6.97× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,138,620.0 | 163,200.0 | 6.98× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 333,663.7 | 47,816.0 | 6.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.1 | 300.1 | 7.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.1 | 500.1 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,318.4 | 331.2 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 300.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.1 | 299.9 | 7.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.8 | 230.3 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,334.4 | 332.0 | 7.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 2,200.0 | 7.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 2,200.0 | 7.05× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,675.5 | 6,193.0 | 7.05× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,217,120.0 | 314,160.0 | 7.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 240.0 | 7.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,259.8 | 2,154.2 | 7.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 220.0 | 7.09× faster |
| prod | 3 elements | 938.3 | 132.3 | 7.09× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 292,866.6 | 41,233.3 | 7.10× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,600.0 | 32,880.0 | 7.10× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,280.0 | 32,800.0 | 7.11× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 275,733.3 | 38,733.3 | 7.12× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 232,780.0 | 32,660.0 | 7.13× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,612.0 | 647.0 | 7.13× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,618.8 | 227.0 | 7.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 2,200.0 | 7.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,392.3 | 2,156.5 | 7.14× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,729.5 | 241.7 | 7.15× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,333.3 | 882.3 | 7.18× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,020.0 | 560.0 | 7.18× faster |
| linalg.det | 3 × 3 | 1,480.8 | 206.2 | 7.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.1 | 2,200.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 500.1 | 7.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 249.9 | 7.20× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 4,005,080.0 | 555,320.0 | 7.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,161,340.0 | 714,280.0 | 7.23× faster |
| split | 1,024 elements | 4,399.5 | 607.3 | 7.24× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 105,964.0 | 14,624.2 | 7.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,949.9 | 2,200.0 | 7.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,381.3 | 878.2 | 7.27× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,122,960.0 | 154,080.0 | 7.29× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,955.3 | 268.0 | 7.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,947.0 | 403.2 | 7.31× faster |
| Array method: mean | 3 elements | 1,410.0 | 192.7 | 7.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 2,200.0 | 7.32× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 331,033.3 | 45,166.7 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 300.1 | 7.33× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,131.2 | 154.3 | 7.33× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 305,366.7 | 41,633.3 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 299.9 | 7.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 299.9 | 7.34× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,293.2 | 855.7 | 7.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,521.0 | 64,442.7 | 7.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,285.0 | 310.0 | 7.37× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,355.5 | 862.2 | 7.37× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,295,700.0 | 715,840.0 | 7.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 523,483.8 | 70,709.8 | 7.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,715.0 | 7.42× faster |
| Arguments: split axis | 8 × 3, float64 | 3,818.7 | 514.8 | 7.42× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,991,900.0 | 537,920.0 | 7.42× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,985.5 | 267.5 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 699.9 | 7.43× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 293,766.7 | 39,466.7 | 7.44× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,518.5 | 204.0 | 7.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,500.0 | 470.0 | 7.45× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 293,433.4 | 39,366.6 | 7.45× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 260.0 | 7.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 330.0 | 7.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 2,100.1 | 7.48× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 260,240.0 | 34,740.0 | 7.49× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 31,185.0 | 4,160.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 313,966.7 | 41,800.0 | 7.51× faster |
| array split | 1,024 elements | 3,994.2 | 530.8 | 7.53× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 534,012.5 | 70,914.2 | 7.53× faster |
| isclose | 1,024 elements | 11,033.0 | 1,465.0 | 7.53× faster |
| 3D vector squared length | pre-existing rows | 442.4 | 58.7 | 7.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,360.0 | 445.0 | 7.55× faster |
| Output reuse: amin | 8 × 3, float64 | 1,302.8 | 172.5 | 7.55× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,127,100.0 | 148,960.0 | 7.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,415.0 | 1,640.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,299.9 | 699.9 | 7.57× faster |
| indices | 2 × 2 | 1,621.5 | 214.0 | 7.58× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,640.0 | 7.59× faster |
| squared length | 3 elements | 444.8 | 58.6 | 7.59× faster |
| 2D vector squared length | pre-existing rows | 440.7 | 58.0 | 7.59× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,578.3 | 207.0 | 7.62× faster |
| mean | 1,024 elements | 1,886.0 | 247.0 | 7.64× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 69,450.0 | 9,076.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,299.9 | 300.1 | 7.66× faster |
| Output reuse: any | 8 × 3, float64 | 1,182.5 | 154.2 | 7.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 2,100.1 | 7.67× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,520,960.0 | 589,320.0 | 7.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,182.5 | 154.0 | 7.68× faster |
| linspace: dtype=int64 | 8 samples | 3,460.0 | 450.0 | 7.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,779.7 | 880.5 | 7.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,181.7 | 153.0 | 7.72× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 782,227.2 | 101,215.0 | 7.73× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 336,800.0 | 43,566.7 | 7.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 2,000.0 | 7.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 2,000.0 | 7.75× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,830.0 | 880.0 | 7.76× faster |
| allclose | 1,024 elements | 12,303.5 | 1,585.0 | 7.76× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 40,850.0 | 5,212.5 | 7.84× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,119,680.0 | 142,840.0 | 7.84× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 793,725.0 | 101,240.2 | 7.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 210.0 | 7.86× faster |
| diagflat | 3 elements | 2,486.5 | 316.0 | 7.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,707.0 | 216.3 | 7.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,770.0 | 3,390.0 | 7.90× faster |
| Output reuse: amax | 8 × 3, float64 | 1,301.5 | 164.7 | 7.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 2,000.0 | 7.90× faster |
| zeros like | 3 elements | 709.6 | 89.6 | 7.92× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 806,876.5 | 101,779.7 | 7.93× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,970.0 | 500.0 | 7.94× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 821,444.0 | 103,420.0 | 7.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 2,000.0 | 7.95× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 540,340.0 | 67,964.0 | 7.95× faster |
| split | 3 elements | 3,830.8 | 480.5 | 7.97× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,666.7 | 42,148.7 | 7.99× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,896.0 | 862.7 | 7.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,745.0 | 3,345.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,599.9 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,599.9 | 200.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,931.7 | 240.5 | 8.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,285.0 | 3,390.0 | 8.05× faster |
| isposinf | 3 elements | 1,143.5 | 141.5 | 8.08× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,106,980.0 | 136,820.0 | 8.09× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 330,834.2 | 40,811.2 | 8.11× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,784,500.0 | 587,740.0 | 8.14× faster |
| stack | 3 elements | 1,397.2 | 171.6 | 8.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,210.0 | 3,340.0 | 8.15× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 344,333.4 | 42,233.4 | 8.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 325.0 | 8.15× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 622,628.0 | 76,256.0 | 8.16× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 60,850.0 | 7,450.0 | 8.17× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,163,140.0 | 142,200.0 | 8.18× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 287,060.0 | 35,060.0 | 8.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 200.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 262,700.0 | 31,766.7 | 8.27× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,128.2 | 257.0 | 8.28× faster |
| cumprod | 3 elements | 853.7 | 102.5 | 8.33× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 60,912.5 | 7,312.5 | 8.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.1 | 1,199.9 | 8.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 917.3 | 110.0 | 8.34× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 59,637.5 | 7,150.0 | 8.34× faster |
| roll | 1,024 elements | 4,026.0 | 480.7 | 8.37× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,190.3 | 261.5 | 8.38× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,562.3 | 663.3 | 8.39× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,306.5 | 155.8 | 8.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,163.0 | 25,292.0 | 8.39× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,724.5 | 205.0 | 8.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,728.0 | 24,791.7 | 8.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,563.0 | 659.5 | 8.44× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,526.7 | 24,815.0 | 8.44× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 130,607.8 | 15,440.3 | 8.46× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 60,775.0 | 7,175.0 | 8.47× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,303,520.0 | 153,720.0 | 8.48× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 67,187.5 | 7,912.5 | 8.49× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 61,250.0 | 7,212.5 | 8.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,203.0 | 24,863.3 | 8.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 200.0 | 8.50× faster |
| array split | 3 elements | 3,421.0 | 401.8 | 8.52× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,859.3 | 217.3 | 8.56× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 67,912.5 | 7,925.0 | 8.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 80,000.0 | 9,333.3 | 8.57× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,299.5 | 151.5 | 8.58× faster |
| linspace: dtype=bool | 8 samples | 3,180.0 | 370.0 | 8.59× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 80,000.0 | 9,300.0 | 8.60× faster |
| amin | 3 elements | 882.9 | 102.4 | 8.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,283.2 | 264.0 | 8.65× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 348,566.7 | 40,233.4 | 8.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,095.0 | 2,890.0 | 8.68× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,569.7 | 641.0 | 8.69× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 535,120.0 | 61,560.0 | 8.69× faster |
| amax | 3 elements | 891.9 | 102.4 | 8.71× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 68,862.5 | 7,900.0 | 8.72× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,575.0 | 639.3 | 8.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 905.7 | 103.7 | 8.73× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,935.0 | 2,855.0 | 8.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.1 | 200.0 | 8.75× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,368.7 | 1,637.0 | 8.78× faster |
| Arguments: interp period | 8 elements | 5,995.5 | 682.5 | 8.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,820.0 | 320.0 | 8.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 299.9 | 8.84× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 260.0 | 8.85× faster |
| Output reuse: isneginf | 8 × 3, float64 | 845.3 | 95.5 | 8.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,745.0 | 3,360.0 | 8.85× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 45,800.0 | 5,162.5 | 8.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,850.0 | 2,900.0 | 8.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,699.9 | 300.1 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 300.1 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,650.0 | 2,845.0 | 9.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,478.0 | 384.0 | 9.06× faster |
| nanmax | 3 elements, finite/NaN | 1,737.8 | 191.8 | 9.06× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 347,133.3 | 38,300.0 | 9.06× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 330.0 | 9.09× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,303,420.0 | 143,020.0 | 9.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,004.8 | 658.5 | 9.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 349.9 | 9.14× faster |
| sum | 3 elements | 918.1 | 100.3 | 9.15× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,334,900.0 | 364,040.0 | 9.16× faster |
| nanmin | 3 elements, finite/NaN | 1,754.5 | 191.5 | 9.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,932.0 | 24,834.8 | 9.18× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 7,363.6 | 800.0 | 9.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,097.7 | 119.3 | 9.21× faster |
| linspace | 1,024 elements | 3,353.1 | 364.1 | 9.21× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 260,266.7 | 28,200.1 | 9.23× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,347.5 | 24,686.0 | 9.25× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 350.0 | 9.26× faster |
| interp.periodic | 3 elements | 6,015.0 | 648.7 | 9.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 1,099.9 | 9.27× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,539.7 | 35,255.7 | 9.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,220.0 | 24,667.0 | 9.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,594.5 | 24,797.0 | 9.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,111.7 | 119.5 | 9.30× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,017.5 | 646.5 | 9.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 600.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,067.5 | 221.3 | 9.34× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,671.0 | 24,670.2 | 9.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,608.0 | 24,722.5 | 9.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.1 | 400.0 | 9.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 499.9 | 9.40× faster |
| tile | 3 elements | 1,749.0 | 185.5 | 9.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 1,271.4 | 9.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.1 | 1,100.1 | 9.45× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 12,028.6 | 1,271.4 | 9.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,350.0 | 1,400.0 | 9.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 1,099.9 | 9.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 913.5 | 95.5 | 9.57× faster |
| any | 3 elements | 1,231.0 | 128.0 | 9.62× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,295.3 | 3,148.8 | 9.62× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,182,600.0 | 122,840.0 | 9.63× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 30,026.3 | 3,111.5 | 9.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.1 | 300.0 | 9.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.1 | 300.0 | 9.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,899.9 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,899.9 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,899.9 | 299.9 | 9.67× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 32,395.0 | 3,350.0 | 9.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.1 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.1 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.1 | 299.9 | 9.67× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,969.5 | 203.5 | 9.68× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,036,720.0 | 725,960.0 | 9.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 350.1 | 9.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,850.0 | 600.0 | 9.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,755.7 | 24,685.3 | 9.75× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,715.5 | 24,665.3 | 9.76× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,840.5 | 24,757.0 | 9.77× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,837.0 | 24,673.5 | 9.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,650.0 | 270.0 | 9.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.1 | 299.9 | 9.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.1 | 299.9 | 9.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,399.9 | 649.9 | 9.85× faster |
| argwhere | 3 elements | 1,400.8 | 142.1 | 9.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.1 | 1,400.0 | 9.86× faster |
| 3D vector squared distance | pre-existing rows | 711.1 | 72.1 | 9.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,248.7 | 126.2 | 9.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,315.0 | 3,360.0 | 9.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.1 | 1,350.0 | 9.93× faster |
| squared distance | 3 elements | 716.3 | 72.1 | 9.93× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 327,380.0 | 32,940.0 | 9.94× faster |
| distance | 3 elements | 1,129.9 | 113.6 | 9.95× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,764.5 | 176.8 | 9.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.1 | 10.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,999.9 | 300.0 | 10.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 649.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 299.9 | 10.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 51,550.0 | 5,150.0 | 10.01× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 402,606.5 | 39,960.5 | 10.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,765.0 | 3,350.0 | 10.08× faster |
| 3D vector distance | pre-existing rows | 1,127.1 | 111.6 | 10.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 230.0 | 10.13× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,490.0 | 639.0 | 10.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,543.0 | 640.0 | 10.22× faster |
| 2D vector distance | pre-existing rows | 1,132.0 | 110.7 | 10.23× faster |
| nansum | 1,024 elements, finite/NaN | 4,575.3 | 445.5 | 10.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 350.1 | 10.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 350.1 | 10.28× faster |
| sum | 16,384 values, packed bool | 5,916.8 | 575.2 | 10.29× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 51,349.7 | 4,971.2 | 10.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 250.0 | 10.36× faster |
| 2D vector squared distance | pre-existing rows | 712.4 | 68.8 | 10.36× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,604.8 | 733.3 | 10.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,614.3 | 733.3 | 10.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 258,423.0 | 24,723.7 | 10.45× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 330.0 | 10.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,510.0 | 1,285.0 | 10.51× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,037.8 | 478.5 | 10.53× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,160.7 | 5,238.2 | 10.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 260,996.0 | 24,723.0 | 10.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,749.9 | 1,300.1 | 10.58× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,712.0 | 632.5 | 10.61× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,345.3 | 220.5 | 10.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,199.8 | 300.1 | 10.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 299.9 | 10.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,769.0 | 633.5 | 10.69× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,877.0 | 268.8 | 10.71× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 260.0 | 10.77× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 525,200.0 | 48,620.0 | 10.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,799.8 | 350.1 | 10.85× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,818,120.0 | 719,160.0 | 10.87× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 771,801.2 | 70,656.8 | 10.92× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 438,458.0 | 40,025.3 | 10.95× faster |
| var | 1,024 elements | 5,831.7 | 532.0 | 10.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,299.9 | 300.1 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.1 | 300.1 | 11.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,299.9 | 300.0 | 11.00× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,939.7 | 448.2 | 11.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,170.0 | 740.0 | 11.04× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 36,466.7 | 3,300.0 | 11.05× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,074.0 | 97.0 | 11.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,066.6 | 2,799.9 | 11.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,020.0 | 270.0 | 11.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,100.0 | 2,766.7 | 11.24× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 80,637.5 | 7,137.5 | 11.30× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 56,250.0 | 4,975.0 | 11.31× faster |
| Arguments: unique equal nan | 8 elements | 4,798.0 | 421.8 | 11.38× faster |
| all | 3 elements | 1,105.3 | 96.6 | 11.44× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,566.6 | 8,000.1 | 11.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,599.9 | 400.0 | 11.50× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 83,875.0 | 7,262.5 | 11.55× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,835.5 | 245.5 | 11.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 499.9 | 11.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.1 | 249.9 | 11.60× faster |
| std | 1,024 elements | 6,214.0 | 533.5 | 11.65× faster |
| random.randint | 3 elements | 2,483.5 | 213.0 | 11.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,499.9 | 300.1 | 11.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,685.0 | 230.0 | 11.67× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,305.8 | 8,550.0 | 11.73× faster |
| 3D vector length (norm) | pre-existing rows | 823.5 | 70.2 | 11.73× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 11,000.0 | 937.5 | 11.73× faster |
| linalg.norm | 3 elements | 824.8 | 70.2 | 11.75× faster |
| Arguments: size axis | 512 × 3, float64 | 1,410.0 | 120.0 | 11.75× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,073.0 | 2,044.0 | 11.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.2 | 499.9 | 11.80× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,287.0 | 193.3 | 11.83× faster |
| 2D vector length (norm) | pre-existing rows | 817.8 | 68.8 | 11.89× faster |
| roll | 3 elements | 3,732.7 | 313.0 | 11.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,912.7 | 326.7 | 11.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.1 | 12.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,033.4 | 7,500.0 | 12.14× faster |
| linspace: dtype=float64 | 8 samples | 3,005.0 | 245.0 | 12.27× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 88,387.5 | 7,200.0 | 12.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,615.0 | 700.0 | 12.31× faster |
| mean | 3 elements | 1,658.0 | 134.0 | 12.37× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,935.7 | 234.7 | 12.51× faster |
| sum | 128 values, packed bool | 1,308.2 | 104.5 | 12.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.2 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.2 | 499.9 | 12.60× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,415.0 | 112.2 | 12.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 265.0 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 499.9 | 12.80× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 52,233.3 | 4,066.7 | 12.84× faster |
| Arguments: size axis | 8 × 3, float64 | 1,411.2 | 109.5 | 12.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,220.0 | 19,540.0 | 12.96× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 63,825.0 | 4,912.5 | 12.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,499.9 | 499.9 | 13.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 254,180.0 | 19,520.0 | 13.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 253,840.0 | 19,360.0 | 13.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,000.0 | 19,320.0 | 13.15× faster |
| unique: return counts | 8 elements | 5,010.0 | 380.0 | 13.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 326,751.3 | 24,748.3 | 13.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 200.0 | 13.25× faster |
| any | 1,024 elements | 1,688.0 | 127.3 | 13.27× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 329,038.2 | 24,696.0 | 13.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,699.9 | 499.9 | 13.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.2 | 499.9 | 13.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 499.9 | 13.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 335,061.7 | 24,686.0 | 13.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,799.8 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 499.9 | 13.60× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,028.5 | 24,760.0 | 13.61× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 29,738.0 | 2,181.8 | 13.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.1 | 300.1 | 13.66× faster |
| Output reuse: var | 8 × 3, float64 | 5,446.0 | 398.5 | 13.67× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,420.0 | 250.0 | 13.68× faster |
| linspace | 3 elements | 2,661.1 | 192.9 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 500.1 | 13.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 300.0 | 14.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,237.7 | 158.2 | 14.14× faster |
| Arguments: unique options | 8 elements | 8,271.0 | 577.3 | 14.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 500.0 | 14.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 499.9 | 14.40× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,921.2 | 201.5 | 14.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 582,823.7 | 40,193.3 | 14.50× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 11,437.5 | 787.5 | 14.52× faster |
| normalize | 3 elements | 1,274.3 | 87.5 | 14.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,595.0 | 12,940.0 | 14.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,579.0 | 379.5 | 14.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,899.9 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,899.9 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,899.9 | 400.0 | 14.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,407.5 | 24,891.8 | 14.84× faster |
| 3D vector normalization | pre-existing rows | 1,299.9 | 87.6 | 14.85× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 8,536.4 | 572.7 | 14.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,287.8 | 24,737.5 | 14.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,999.9 | 400.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 200.0 | 15.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,774.8 | 384.5 | 15.02× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,749,220.0 | 248,760.0 | 15.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,300.0 | 1,275.0 | 15.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,300.0 | 1,275.0 | 15.14× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 106,745.2 | 7,029.7 | 15.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.2 | 400.0 | 15.25× faster |
| 2D vector normalization | pre-existing rows | 1,305.7 | 85.2 | 15.33× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,377.7 | 1,781.5 | 15.37× faster |
| 2D tile | 48 × 64, reps (2, 3) | 46,956.0 | 3,045.3 | 15.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,534.2 | 352.3 | 15.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.2 | 400.0 | 15.75× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,074.0 | 1,701.2 | 15.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 449.9 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,499.9 | 400.0 | 16.25× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,466.5 | 335.5 | 16.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,907.5 | 360.3 | 16.40× faster |
| unique: axis=0, return counts | 512 × 2 | 136,395.0 | 8,190.0 | 16.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 400.0 | 16.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.1 | 400.0 | 16.75× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,360.0 | 200.0 | 16.80× faster |
| Array protocol: contains | 3 int64 elements | 976.0 | 58.0 | 16.82× faster |
| Arguments: std correction | 8 × 3, float64 | 5,859.3 | 348.0 | 16.84× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 27,259.8 | 1,617.7 | 16.85× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,742.3 | 161.5 | 16.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,799.9 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,799.9 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,799.9 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 400.0 | 17.25× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,386.0 | 660.0 | 17.25× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,439.8 | 721.0 | 17.25× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,815.5 | 334.5 | 17.39× faster |
| nansum | 3 elements, finite/NaN | 2,409.5 | 138.0 | 17.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,266.6 | 3,200.0 | 17.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 350.1 | 17.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.2 | 400.0 | 17.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 400.0 | 17.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,030.0 | 8,480.0 | 17.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.2 | 350.1 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,199.9 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 400.0 | 18.00× faster |
| unique: axis=0, return index | 512 × 2 | 144,170.0 | 8,000.0 | 18.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 400.0 | 18.12× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 15,837.0 | 869.3 | 18.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,060.0 | 660.0 | 18.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,200.0 | 3,066.7 | 18.33× faster |
| coplanar: integer points | 576 elements | 18,870.2 | 1,026.2 | 18.39× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,328.5 | 614.5 | 18.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,585.0 | 400.0 | 18.96× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,551.3 | 2,022.0 | 20.06× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,968.5 | 197.8 | 20.07× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,688.0 | 2,039.0 | 20.45× faster |
| random.seed | seed value | 1,483.7 | 70.7 | 20.97× faster |
| tile | 1,024 elements | 8,630.0 | 368.5 | 23.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,502.0 | 103.7 | 24.12× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,152.8 | 1,635.3 | 24.55× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,773.2 | 1,640.0 | 24.86× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,134.0 | 1,610.2 | 24.92× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,760.2 | 1,700.0 | 25.15× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,140.0 | 1,260.0 | 25.51× faster |
| var | 3 elements | 4,977.8 | 188.7 | 26.37× faster |
| outer | 1,024 elements | 36,213.2 | 1,365.0 | 26.53× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,435.5 | 383.7 | 27.19× faster |
| allclose | 3 elements | 9,523.8 | 349.0 | 27.29× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 37,229.5 | 1,358.3 | 27.41× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 35,896.3 | 1,288.3 | 27.86× faster |
| std | 3 elements | 5,305.3 | 188.2 | 28.18× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,449.0 | 332.0 | 28.46× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,451.0 | 330.5 | 28.60× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,540.0 | 1,240.0 | 28.66× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,740.0 | 3,360.0 | 30.58× faster |
| unique: axis=0, return index | 8 × 2 | 14,325.0 | 460.0 | 31.14× faster |
| unique: axis=0, return counts | 8 × 2 | 16,315.0 | 510.0 | 31.99× faster |
| unique | 3 elements | 5,099.9 | 158.4 | 32.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,498.7 | 543.2 | 32.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,095.0 | 600.0 | 33.49× faster |
| isclose | 3 elements | 8,374.3 | 245.5 | 34.11× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,316.3 | 270.0 | 34.50× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,336.8 | 217.5 | 38.33× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,314.0 | 215.0 | 38.67× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 66,565.7 | 1,399.2 | 47.57× faster |
| cross | 3 elements | 10,010.0 | 90.4 | 110.68× faster |
| 3D vector cross product | pre-existing rows | 10,058.5 | 90.4 | 111.23× faster |
| Array protocol: repr | 3 int64 elements | 11,178.0 | 89.0 | 125.55× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,147.2 | 175.7 | 131.71× faster |
| coplanar | 4 points | 12,912.7 | 85.8 | 150.59× faster |
| coplanar | 1,024 points | 794,812.7 | 1,184.5 | 671.01× faster |
| get vector math | Python setting | — | 52.0 | — |
| set vector math | Python setting | — | 46.3 | — |
| vector math | Python setting | — | 798.2 | — |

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

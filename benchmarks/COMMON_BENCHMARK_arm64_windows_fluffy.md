# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-30 18:07 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4488/4936**
Output reuse at or above 2.0× NumPy: **752/1372**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **3.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 397.0 | 2,111.0 | 5.32× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,160.0 | 42,300.0 | 3.48× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,240.0 | 42,520.0 | 3.47× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,120.0 | 50,140.0 | 3.32× slower |
| rint **NumPy wins** | 1,024 elements | 446.0 | 1,477.0 | 3.31× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,160.0 | 45,580.0 | 3.22× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,140.0 | 45,480.0 | 3.22× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 47,320.0 | 3.21× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 47,720.0 | 3.16× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,700.0 | 45,340.0 | 3.08× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,640.0 | 37,700.0 | 2.76× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,900.0 | 37,980.0 | 2.73× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,056.8 | 35,232.3 | 2.70× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,212.5 | 3,246.8 | 2.68× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 39,500.0 | 2.67× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,166.5 | 3,096.0 | 2.65× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,820.0 | 39,280.0 | 2.65× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,181.2 | 3,103.5 | 2.63× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,191.3 | 3,105.0 | 2.61× slower |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 822.8 | 2,142.2 | 2.60× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,640.0 | 35,500.0 | 2.60× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,100.0 | 39,280.0 | 2.60× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,190.5 | 3,091.7 | 2.60× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,197.5 | 3,102.0 | 2.59× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 32,780.0 | 2.55× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,940.0 | 32,720.0 | 2.53× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,920.0 | 35,040.0 | 2.52× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,100.0 | 32,880.0 | 2.51× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,360.0 | 41,020.0 | 2.51× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,125.9 | 12,826.7 | 2.50× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,137.9 | 12,800.6 | 2.49× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,160.0 | 32,760.0 | 2.49× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 36,800.0 | 2.49× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,820.0 | 36,660.0 | 2.47× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 400.0 | 987.5 | 2.47× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 34,860.0 | 2.45× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,140.0 | 36,760.0 | 2.43× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,220.0 | 34,200.0 | 2.41× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 25,574.8 | 61,094.5 | 2.39× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,340.0 | 38,420.0 | 2.35× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,700.0 | 34,360.0 | 2.34× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,860.0 | 34,520.0 | 2.32× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,115.8 | 11,808.7 | 2.31× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,960.0 | 34,360.0 | 2.30× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,180.0 | 34,520.0 | 2.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,780.0 | 31,020.0 | 2.25× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,040.0 | 29,300.0 | 2.25× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 36,300.0 | 2.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 36,120.0 | 2.23× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 15,952.7 | 35,156.8 | 2.20× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,960.0 | 32,640.0 | 2.18× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,260.0 | 32,640.0 | 2.14× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,540.0 | 30,880.0 | 2.12× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 26,000.0 | 53,860.0 | 2.07× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 26,740.0 | 2.06× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,300.0 | 33,340.0 | 2.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,620.0 | 33,940.0 | 2.04× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 26,180.0 | 2.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,020.0 | 26,300.0 | 2.02× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,160.0 | 28,460.0 | 2.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 16,960.0 | 34,040.0 | 2.01× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,000.0 | 30,040.0 | 2.00× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,240.0 | 30,040.0 | 1.97× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,420.0 | 26,440.0 | 1.97× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,540.0 | 28,620.0 | 1.97× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 30,900.0 | 1.96× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,124.7 | 9,961.9 | 1.94× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 17,240.0 | 33,220.0 | 1.93× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 53,180.0 | 102,180.0 | 1.92× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,220.0 | 36,860.0 | 1.92× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,380.0 | 35,200.0 | 1.92× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,160.0 | 48,000.0 | 1.91× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,520.0 | 37,080.0 | 1.90× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,540.0 | 31,280.0 | 1.89× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,800.0 | 48,740.0 | 1.89× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,671.2 | 29,595.7 | 1.89× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,320.0 | 32,700.0 | 1.89× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,667.5 | 29,480.0 | 1.88× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,653.0 | 29,451.7 | 1.88× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 46,260.0 | 87,040.0 | 1.88× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 24,180.0 | 1.87× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,772.7 | 29,543.5 | 1.87× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,904.0 | 9,152.5 | 1.87× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 23,920.0 | 1.87× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,560.0 | 30,820.0 | 1.86× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 16,960.0 | 31,380.0 | 1.85× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,680.0 | 30,680.0 | 1.84× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,340.0 | 28,140.0 | 1.83× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,580.0 | 45,000.0 | 1.83× slower |
| interp **NumPy wins** | 1,024 elements | 4,801.5 | 8,771.5 | 1.83× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,500.0 | 28,120.0 | 1.81× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,940.0 | 43,260.0 | 1.81× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 24,500.0 | 44,240.0 | 1.81× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 28,480.0 | 1.80× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,520.0 | 27,960.0 | 1.80× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 48,600.0 | 86,920.0 | 1.79× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,140.0 | 34,220.0 | 1.79× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 25,620.0 | 45,660.0 | 1.78× slower |
| round **NumPy wins** | 1,024 elements | 817.4 | 1,455.3 | 1.78× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,680.0 | 32,860.0 | 1.76× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,620.0 | 34,480.0 | 1.76× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 25,760.0 | 1.75× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 25,680.0 | 1.75× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,840.0 | 41,700.0 | 1.75× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,500.0 | 28,820.0 | 1.75× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,720.0 | 39,500.0 | 1.74× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,020.0 | 39,760.0 | 1.73× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,300.0 | 29,880.0 | 1.73× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,000.0 | 29,200.0 | 1.72× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 17,020.0 | 29,200.0 | 1.72× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,940.0 | 89,040.0 | 1.71× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,423.5 | 2,436.0 | 1.71× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 17,160.0 | 29,360.0 | 1.71× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,780.0 | 42,280.0 | 1.71× slower |
| around **NumPy wins** | 1,024 elements | 874.5 | 1,489.0 | 1.70× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 27,380.0 | 46,580.0 | 1.70× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 16,940.0 | 28,620.0 | 1.69× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,660.0 | 43,340.0 | 1.69× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,480.0 | 31,120.0 | 1.68× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,400.0 | 29,280.0 | 1.68× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,080.0 | 40,380.0 | 1.68× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,210.2 | 20,298.5 | 1.66× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 55,780.0 | 92,720.0 | 1.66× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,880.0 | 26,360.0 | 1.66× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 27,040.0 | 44,880.0 | 1.66× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,240.5 | 20,315.7 | 1.66× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 405.5 | 673.0 | 1.66× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,520.0 | 37,280.0 | 1.66× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,720.0 | 25,940.0 | 1.65× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,440.0 | 43,620.0 | 1.65× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,840.0 | 32,720.0 | 1.65× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.5 | 671.0 | 1.65× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,196.8 | 8,553.5 | 1.65× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,060.0 | 33,000.0 | 1.65× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 408.0 | 670.5 | 1.64× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 19,880.0 | 32,580.0 | 1.64× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 413.5 | 676.5 | 1.64× slower |
| trunc **NumPy wins** | 1,024 elements | 448.8 | 728.5 | 1.62× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,000.0 | 30,840.0 | 1.62× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 18,920.0 | 30,640.0 | 1.62× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 22,960.0 | 37,120.0 | 1.62× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,180.0 | 84,280.0 | 1.62× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 297.2 | 476.7 | 1.60× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 20,100.0 | 32,220.0 | 1.60× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,955.3 | 7,930.5 | 1.60× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,280.0 | 22,800.0 | 1.60× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,969.0 | 7,929.5 | 1.60× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,600.0 | 28,020.0 | 1.59× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,540.0 | 27,920.0 | 1.59× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 48,740.0 | 77,560.0 | 1.59× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 42,400.0 | 67,000.0 | 1.58× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,160.0 | 28,660.0 | 1.58× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,994.7 | 7,864.7 | 1.57× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 44,960.0 | 70,780.0 | 1.57× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,140.0 | 37,880.0 | 1.57× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,460.0 | 41,360.0 | 1.56× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,066.3 | 7,897.5 | 1.56× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 406.5 | 633.5 | 1.56× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 406.5 | 633.0 | 1.56× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,600.0 | 39,860.0 | 1.56× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 637.5 | 1.56× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 48,080.0 | 74,640.0 | 1.55× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,800.0 | 35,280.0 | 1.55× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,720.0 | 22,720.0 | 1.54× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 635.0 | 1.54× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,760.0 | 36,640.0 | 1.54× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,740.0 | 24,200.0 | 1.54× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,240.0 | 35,640.0 | 1.53× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 320.0 | 490.0 | 1.53× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 23,720.0 | 36,240.0 | 1.53× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 23,160.0 | 35,280.0 | 1.52× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,220.0 | 35,320.0 | 1.52× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,300.0 | 39,800.0 | 1.51× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,120.0 | 59,100.0 | 1.51× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 23,220.0 | 34,980.0 | 1.51× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,304.1 | 1,960.5 | 1.50× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,200.0 | 39,380.0 | 1.50× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,305.1 | 1,958.7 | 1.50× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,400.0 | 39,560.0 | 1.50× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,220.0 | 39,280.0 | 1.50× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 44,740.0 | 67,000.0 | 1.50× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,200.0 | 24,200.0 | 1.49× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,317.6 | 1,953.0 | 1.48× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 2,925.0 | 4,325.0 | 1.48× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 442.5 | 652.0 | 1.47× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 460.5 | 656.5 | 1.43× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,280.0 | 20,320.0 | 1.42× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 42,840.0 | 60,340.0 | 1.41× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 44,080.0 | 62,060.0 | 1.41× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 439.5 | 618.5 | 1.41× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 28,575.5 | 39,708.5 | 1.39× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,720.0 | 21,680.0 | 1.38× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 1,980.0 | 2,730.0 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.0 | 607.0 | 1.38× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 33,433.3 | 45,966.7 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 407.0 | 559.5 | 1.37× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 42,880.0 | 58,680.0 | 1.37× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,720.0 | 20,140.0 | 1.37× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.0 | 603.0 | 1.37× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 444.5 | 607.5 | 1.37× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 439.5 | 599.0 | 1.36× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.5 | 601.0 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 404.5 | 550.0 | 1.36× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 439.5 | 597.5 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 406.0 | 551.5 | 1.36× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 442.0 | 600.0 | 1.36× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.0 | 600.0 | 1.35× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 442.5 | 598.0 | 1.35× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,060.0 | 21,600.0 | 1.34× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 411.0 | 552.0 | 1.34× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,233.3 | 22,933.4 | 1.33× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 33,700.0 | 44,833.4 | 1.33× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 6,599.8 | 1.32× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 17,133.3 | 22,566.7 | 1.32× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,210.0 | 2,910.0 | 1.32× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,418.4 | 3,164.1 | 1.31× slower |
| Arguments: round negative decimals **NumPy wins** | 512 × 3, float64 | 2,220.0 | 2,900.0 | 1.31× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,150.1 | 1,499.9 | 1.30× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,323.3 | 10,830.6 | 1.30× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,266.5 | 10,745.2 | 1.30× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,318.0 | 10,810.0 | 1.30× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,318.7 | 10,809.9 | 1.30× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,320.8 | 10,808.4 | 1.30× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,332.7 | 10,794.6 | 1.30× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,270.3 | 10,713.5 | 1.30× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,293.3 | 10,741.4 | 1.30× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,283.0 | 10,721.8 | 1.29× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,289.2 | 10,728.2 | 1.29× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,289.2 | 10,727.0 | 1.29× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,016.7 | 11,666.7 | 1.29× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,351.8 | 10,806.1 | 1.29× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 404.5 | 521.5 | 1.29× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 404.5 | 521.5 | 1.29× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 18,520.0 | 1.29× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,340.0 | 18,400.0 | 1.28× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 59,100.0 | 75,740.0 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 409.0 | 523.5 | 1.28× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.5 | 515.5 | 1.27× slower |
| left shift **NumPy wins** | 1,024 elements | 499.1 | 635.3 | 1.27× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,535.5 | 7,045.5 | 1.27× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,860.0 | 20,120.0 | 1.27× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 406.0 | 514.5 | 1.27× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,780.0 | 19,980.0 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 413.0 | 522.5 | 1.27× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 9,016.7 | 11,400.0 | 1.26× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 409.0 | 516.0 | 1.26× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,640.0 | 18,460.0 | 1.26× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,109.1 | 6,436.4 | 1.26× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.0 | 510.5 | 1.25× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 514.5 | 1.25× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,500.1 | 1.25× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,529.3 | 6,906.2 | 1.25× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,166.7 | 25,133.3 | 1.25× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.0 | 507.0 | 1.25× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 408.5 | 508.5 | 1.24× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,800.0 | 18,420.0 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 507.0 | 1.24× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,231.3 | 4,004.3 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 410.0 | 508.0 | 1.24× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,340.0 | 20,000.0 | 1.22× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 514.2 | 626.1 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 3,400.0 | 1.21× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 474.0 | 575.0 | 1.21× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,566.7 | 70,966.6 | 1.21× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,660.0 | 20,180.0 | 1.21× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 24,300.0 | 1.21× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,009.5 | 3,623.8 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,566.7 | 70,433.4 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 474.0 | 570.0 | 1.20× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 5,050.0 | 1.20× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,331.6 | 4,000.8 | 1.20× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 5,118.2 | 6,145.5 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 473.5 | 568.5 | 1.20× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 474.0 | 568.0 | 1.20× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,407.0 | 1,681.3 | 1.19× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 487.5 | 1.19× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,050.0 | 8,412.5 | 1.19× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,050.0 | 8,412.5 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 3,400.0 | 1.19× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 406.0 | 484.0 | 1.19× slower |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 368.8 | 439.3 | 1.19× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,840.7 | 4,550.3 | 1.18× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 446.5 | 528.5 | 1.18× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,903.1 | 2,251.3 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 408.0 | 482.0 | 1.18× slower |
| right shift **NumPy wins** | 1,024 elements | 519.4 | 613.2 | 1.18× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 430.0 | 507.5 | 1.18× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 445.5 | 525.5 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 404.5 | 477.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 3,300.0 | 1.18× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,741.7 | 3,229.2 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.0 | 478.5 | 1.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 404.5 | 470.5 | 1.16× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,426.6 | 1,659.1 | 1.16× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 782.7 | 910.3 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 405.5 | 471.0 | 1.16× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 405.5 | 470.5 | 1.16× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,233.4 | 23,466.7 | 1.16× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 440.0 | 509.5 | 1.16× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,266.7 | 23,433.4 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.5 | 470.0 | 1.15× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,819.0 | 3,239.2 | 1.15× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 444.0 | 509.5 | 1.15× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 50.7 | 58.1 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 51.0 | 58.3 | 1.14× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,923.0 | 11,338.7 | 1.14× slower |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 384.3 | 438.8 | 1.14× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 3,300.1 | 1.14× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 446.0 | 507.5 | 1.14× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 11,975.0 | 13,625.0 | 1.14× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 475.5 | 540.0 | 1.14× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 421.0 | 478.0 | 1.14× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,012.5 | 13,612.5 | 1.13× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,260.0 | 30,860.0 | 1.13× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,950.1 | 5,600.0 | 1.13× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 496.0 | 1.13× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,025.0 | 13,562.5 | 1.13× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 442.0 | 498.5 | 1.13× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 535.6 | 604.0 | 1.13× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 11,975.0 | 13,462.5 | 1.12× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 818.0 | 919.0 | 1.12× slower |
| tan **NumPy wins** | 1,024 elements | 3,729.2 | 4,185.3 | 1.12× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 447.0 | 501.5 | 1.12× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,112.5 | 13,587.5 | 1.12× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 447.5 | 501.5 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 2,800.0 | 1.12× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,025.0 | 13,437.5 | 1.12× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,062.5 | 13,462.5 | 1.12× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 450.5 | 501.5 | 1.11× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 455.0 | 506.5 | 1.11× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 439.5 | 485.5 | 1.10× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 440.0 | 486.0 | 1.10× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 440.5 | 486.0 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 2,750.1 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 456.5 | 501.5 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 2,800.0 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,156.2 | 13,336.9 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 9,042.8 | 1.10× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 441.5 | 483.5 | 1.10× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,733.3 | 2,987.5 | 1.09× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 451.0 | 492.0 | 1.09× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,800.0 | 17,233.3 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 9,000.0 | 1.09× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 64,138.0 | 69,894.0 | 1.09× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,660.0 | 30,140.0 | 1.09× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,883.3 | 17,283.3 | 1.09× slower |
| Contour: isfinite all **NumPy wins** | 4,096 elements | 1,120.8 | 1,218.7 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 442.0 | 479.0 | 1.08× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 480.0 | 1.08× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,404.0 | 1,518.0 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 479.5 | 1.08× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 16,066.7 | 17,333.3 | 1.08× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,983.3 | 17,216.7 | 1.08× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 2,800.0 | 1.08× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 4,200.0 | 1.08× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,850.0 | 17,066.6 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,591.0 | 2,789.8 | 1.08× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 66,256.0 | 71,230.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.3 | 83.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.3 | 83.0 | 1.07× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,933.3 | 17,100.0 | 1.07× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,123.8 | 3,338.1 | 1.07× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 3,023.8 | 3,228.6 | 1.07× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 16,016.7 | 17,066.7 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.1 | 9,800.1 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,138.1 | 3,338.1 | 1.06× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 66,840.0 | 70,926.0 | 1.06× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 153,900.0 | 163,300.0 | 1.06× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 473.0 | 501.5 | 1.06× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,450.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 85,412.0 | 90,262.0 | 1.06× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 16,150.0 | 17,066.7 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 446.0 | 470.5 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.1 | 4,100.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 441.0 | 463.5 | 1.05× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,368.0 | 1,436.0 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,532.0 | 4,756.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 452.0 | 473.5 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 450.5 | 470.5 | 1.04× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,374.0 | 1,434.0 | 1.04× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,378.0 | 1,438.0 | 1.04× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,100.0 | 91,900.0 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 445.0 | 464.0 | 1.04× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,980.3 | 2,064.2 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 9,900.0 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 487.0 | 507.0 | 1.04× slower |
| Array method: max **NumPy wins** | 1,024 elements | 491.9 | 511.1 | 1.04× slower |
| Array method: min **NumPy wins** | 1,024 elements | 491.8 | 511.0 | 1.04× slower |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 380.2 | 394.5 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,950.0 | 20,600.2 | 1.03× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,402.2 | 1,446.1 | 1.03× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,128.2 | 7,346.7 | 1.03× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 451.0 | 464.5 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,900.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 440.5 | 453.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 9 | 3,123.8 | 3,209.5 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 457.0 | 469.5 | 1.03× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,964.0 | 61,558.0 | 1.03× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,402.6 | 1,439.7 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 441.0 | 452.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.2 | 20,699.9 | 1.02× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 437.5 | 448.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 439.0 | 449.5 | 1.02× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 207,550.7 | 212,208.0 | 1.02× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,790.0 | 6,939.2 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,219.4 | 8,393.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 441.5 | 450.5 | 1.02× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 83,392.0 | 85,090.0 | 1.02× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 88,818.0 | 90,528.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 438.0 | 446.0 | 1.02× slower |
| integer positive **NumPy wins** | 1,024 elements, int64 | 408.9 | 415.7 | 1.02× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 439.0 | 446.0 | 1.02× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 62,164.0 | 63,134.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 456.5 | 463.5 | 1.02× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 85,028.0 | 86,270.0 | 1.01× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 76,882.0 | 77,982.0 | 1.01× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,778.5 | 9,905.5 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 516.0 | 522.0 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 440.5 | 445.5 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 440.5 | 445.5 | 1.01× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.0 | 446.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 441.5 | 446.0 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.5 | 446.0 | 1.01× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 59,742.0 | 60,284.0 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 442.0 | 446.0 | 1.01× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,419.0 | 1,431.5 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.0 | 444.5 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 441.5 | 445.0 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,702.5 | 4,737.3 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,799.9 | 13,900.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 62,748.0 | 63,196.0 | 1.01× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 42,366.6 | 42,633.4 | 1.01× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 270,666.7 | 272,233.3 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,821.4 | 6,855.1 | 1.00× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 439.5 | 441.5 | 1.00× slower |
| power **NumPy wins** | 1,024 elements | 6,819.7 | 6,850.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.1 | 50.3 | 1.00× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 62,284.0 | 62,488.0 | 1.00× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 9 | 3,123.8 | 3,133.3 | 1.00× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 33,433.4 | 33,533.4 | 1.00× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 271,600.1 | 272,400.1 | 1.00× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 439.5 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 439.5 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 60,210.0 | 60,256.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.1 | 50.1 | 1.00× slower |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,400.0 | 33,400.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.1 | 499.9 | 1.00× faster |
| arcsinh | 1,024 elements | 6,701.5 | 6,697.5 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 442.5 | 442.0 | 1.00× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,249.0 | 26,209.5 | 1.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 89,720.0 | 89,500.0 | 1.00× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 405.5 | 404.5 | 1.00× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 76,764.0 | 76,538.0 | 1.00× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 87,320.0 | 87,036.0 | 1.00× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 129,440.0 | 128,960.0 | 1.00× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 17,099.9 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 449.0 | 446.5 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,088.5 | 10,020.3 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.1 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 469.5 | 465.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,200.1 | 11,100.0 | 1.01× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,177.7 | 8,103.1 | 1.01× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 81,694.0 | 80,908.0 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 83,984.0 | 83,170.0 | 1.01× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,322.3 | 3,289.5 | 1.01× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,401.5 | 8,317.6 | 1.01× faster |
| integer absolute | 1,024 elements, int64 | 412.3 | 407.9 | 1.01× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,381.3 | 8,291.0 | 1.01× faster |
| Contour: minimum identical | 16,384 elements | 3,800.0 | 3,758.3 | 1.01× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,520.0 | 30,180.0 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,512.5 | 26,203.5 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,188.8 | 8,093.2 | 1.01× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,360.7 | 8,261.7 | 1.01× faster |
| integer abs | 1,024 elements, int64 | 413.5 | 408.3 | 1.01× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,865.5 | 6,776.0 | 1.01× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,364.7 | 8,253.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,799.9 | 14,600.1 | 1.01× faster |
| random.uniform | 1,024 elements | 4,654.5 | 4,591.3 | 1.01× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 476.0 | 469.5 | 1.01× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,219.6 | 8,106.9 | 1.01× faster |
| arctan2 | 1,024 elements | 8,651.3 | 8,514.4 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,872.1 | 16,604.3 | 1.02× faster |
| around.decimals | 1,024 elements | 2,194.0 | 2,158.2 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,120.2 | 7,001.0 | 1.02× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,933.3 | 42,200.0 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,241.8 | 8,096.1 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,249.4 | 8,094.8 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,266.0 | 9,092.0 | 1.02× faster |
| round.decimals | 1,024 elements | 2,205.0 | 2,163.3 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 494.5 | 485.0 | 1.02× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,257.7 | 8,098.4 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,596.8 | 10,391.2 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,548.6 | 5,438.7 | 1.02× faster |
| minimum | 35,937 × 1, float64 | 9,315.2 | 9,128.7 | 1.02× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,696.0 | 76,126.0 | 1.02× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,833.3 | 134,999.9 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,598.6 | 10,358.8 | 1.02× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,533.6 | 5,408.3 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.0 | 397.5 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,250.9 | 8,054.2 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,099.9 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,214.5 | 3,136.7 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 13,700.0 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,554.6 | 5,413.7 | 1.03× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,890.9 | 8,654.5 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,999.9 | 14,599.9 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,149.9 | 10,850.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,331.0 | 7,132.5 | 1.03× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,351.8 | 8,124.5 | 1.03× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 77,764.0 | 75,646.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,029.7 | 6,836.5 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,242.0 | 8,984.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,320.8 | 11,001.5 | 1.03× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,890.9 | 8,636.4 | 1.03× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,872.7 | 8,618.2 | 1.03× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,546.9 | 5,387.2 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,127.0 | 5,948.2 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,994.0 | 7,758.0 | 1.03× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,845.5 | 8,581.5 | 1.03× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,608.9 | 5,438.4 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,300.0 | 9,016.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,379.4 | 8,123.1 | 1.03× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 396,880.0 | 384,560.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 6,200.0 | 1.03× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 69,112.0 | 66,908.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,451.3 | 5,276.5 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,290.0 | 8,988.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,380.8 | 8,106.1 | 1.03× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,633.3 | 133,100.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,350.0 | 9,040.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,149.2 | 4,977.7 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.1 | 1.03× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,538.3 | 5,351.7 | 1.03× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,806.0 | 7,542.0 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,850.0 | 7,584.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.1 | 11,000.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,199.9 | 13,700.0 | 1.04× faster |
| sinh | 1,024 elements | 4,907.5 | 4,733.5 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,133.5 | 3,985.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,858.0 | 7,572.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.1 | 7,899.9 | 1.04× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,066.6 | 36,666.6 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,436.7 | 4,272.8 | 1.04× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 69,700.0 | 67,066.7 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,431.5 | 8,106.5 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,854.0 | 7,550.0 | 1.04× faster |
| isfinite | 1,024 elements | 423.0 | 406.5 | 1.04× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 332.5 | 319.5 | 1.04× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,433.0 | 8,102.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 8,500.1 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,576.9 | 5,355.8 | 1.04× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,475.8 | 4,294.7 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 35,133.3 | 1.04× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,400.0 | 65,566.7 | 1.04× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,554.0 | 9,158.0 | 1.04× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 19,033.3 | 1.04× faster |
| Contour: read-only buffer | 100 × 2, float64 | 332.5 | 318.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 197.2 | 188.8 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,496.0 | 4,302.8 | 1.04× faster |
| sin | 1,024 elements | 4,102.4 | 3,925.8 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,834.0 | 7,494.0 | 1.05× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,712.5 | 1,637.5 | 1.05× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 475.0 | 454.0 | 1.05× faster |
| log1p | 1,024 elements | 4,838.7 | 4,622.7 | 1.05× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,333.7 | 11,778.8 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 488.5 | 466.5 | 1.05× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,882.0 | 7,524.0 | 1.05× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,344.8 | 4,145.5 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,848.0 | 7,488.0 | 1.05× faster |
| ravel multi index | 3 elements | 628.0 | 599.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,432.0 | 8,996.0 | 1.05× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,281.2 | 3,129.3 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,852.0 | 7,488.0 | 1.05× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 71,532.0 | 68,148.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,999.9 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 8,900.0 | 1.05× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,828.0 | 7,450.0 | 1.05× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 79,630.0 | 75,732.0 | 1.05× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 68,566.0 | 65,202.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,950.0 | 7,556.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,216.8 | 4,006.2 | 1.05× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,924.0 | 7,528.0 | 1.05× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,840.0 | 7,448.0 | 1.05× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,632.2 | 5,347.7 | 1.05× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 34,766.7 | 1.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,854.0 | 7,452.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 498.0 | 472.0 | 1.06× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,446.0 | 8,950.0 | 1.06× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,154.6 | 8,672.7 | 1.06× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,544.0 | 9,040.0 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,185.8 | 3,010.2 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,934.0 | 7,496.0 | 1.06× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.4 | 8,533.4 | 1.06× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,906.0 | 7,468.0 | 1.06× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,490.0 | 8,960.0 | 1.06× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,760.0 | 9,204.0 | 1.06× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 39,066.7 | 36,800.0 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,962.0 | 7,498.0 | 1.06× faster |
| integer equal | 1,024 elements, int64 | 426.8 | 401.7 | 1.06× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.4 | 18,666.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,950.0 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.4 | 3,105.1 | 1.06× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,629.2 | 4,354.2 | 1.06× faster |
| arctan | 1,024 elements | 3,588.5 | 3,375.3 | 1.06× faster |
| arccos | 1,024 elements | 4,343.2 | 4,084.9 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,560.0 | 8,990.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 8,600.1 | 1.06× faster |
| integer less | 1,024 elements, int64 | 428.1 | 402.1 | 1.06× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,758.0 | 9,164.0 | 1.06× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,574.0 | 8,988.0 | 1.07× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,926.0 | 9,314.0 | 1.07× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,149.0 | 8,584.5 | 1.07× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,800.0 | 16,700.0 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,760.0 | 9,154.0 | 1.07× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,128.6 | 4,809.5 | 1.07× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 560.0 | 525.0 | 1.07× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,433.3 | 36,933.4 | 1.07× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,654.2 | 4,358.3 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,090.5 | 5,700.0 | 1.07× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,082.0 | 7,562.0 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,590.0 | 8,968.0 | 1.07× faster |
| integer greater | 1,024 elements, int64 | 430.9 | 402.7 | 1.07× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,233.3 | 127,266.7 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,730.0 | 2,550.0 | 1.07× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 16,033.3 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,870.0 | 9,216.0 | 1.07× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 548.0 | 511.0 | 1.07× faster |
| log2 | 1,024 elements | 3,121.8 | 2,910.0 | 1.07× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,832.0 | 9,160.0 | 1.07× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,655.5 | 2,473.0 | 1.07× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,600.0 | 1,490.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 52,500.0 | 48,866.7 | 1.07× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,683.3 | 18,316.7 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,843.0 | 8,226.6 | 1.07× faster |
| log | 1,024 elements | 3,144.5 | 2,922.2 | 1.08× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,152.4 | 4,785.7 | 1.08× faster |
| cos | 1,024 elements | 2,830.1 | 2,627.2 | 1.08× faster |
| integer less equal | 1,024 elements, int64 | 433.6 | 402.3 | 1.08× faster |
| Contour: read-only buffer | 12 × 2, float64 | 339.0 | 314.5 | 1.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 473.0 | 438.5 | 1.08× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,740.0 | 9,022.0 | 1.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 474.0 | 439.0 | 1.08× faster |
| expm1 | 1,024 elements | 2,960.5 | 2,741.3 | 1.08× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,748.0 | 9,024.0 | 1.08× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,674.0 | 7,103.5 | 1.08× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,650.0 | 4,304.2 | 1.08× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 564.0 | 522.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,699.9 | 6,200.0 | 1.08× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 474.5 | 439.0 | 1.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,600.1 | 1.08× faster |
| Array method: tobytes | 3 elements | 78.4 | 72.5 | 1.08× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,816.7 | 18,300.0 | 1.08× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,733.3 | 37,566.7 | 1.08× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,872.7 | 8,181.8 | 1.08× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,760.0 | 8,992.0 | 1.09× faster |
| Contour: read-only buffer | 36 × 2, float64 | 336.5 | 310.0 | 1.09× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,475.0 | 2,280.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 474.5 | 437.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 474.0 | 436.5 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,029.7 | 8,311.7 | 1.09× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,909.1 | 8,200.0 | 1.09× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,900.0 | 8,181.8 | 1.09× faster |
| squared length | 16,384 values, stepped bool | 5,077.0 | 4,666.5 | 1.09× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,788.0 | 8,988.0 | 1.09× faster |
| fmin | 1,024 elements | 532.0 | 488.5 | 1.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 476.5 | 437.5 | 1.09× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,219.0 | 4,790.5 | 1.09× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,699.9 | 63,033.4 | 1.09× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 472.5 | 433.5 | 1.09× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.6 | 16,300.0 | 1.09× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,223.8 | 4,790.5 | 1.09× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,152.5 | 6,558.5 | 1.09× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 479.0 | 439.0 | 1.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 477.0 | 437.0 | 1.09× faster |
| fmin.different | 1,024 elements | 505.0 | 462.5 | 1.09× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,600.0 | 125,900.0 | 1.09× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,770.0 | 8,938.0 | 1.09× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 480.5 | 439.5 | 1.09× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 571.0 | 522.0 | 1.09× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 101,300.0 | 92,604.0 | 1.09× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,658.3 | 4,258.3 | 1.09× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,661.0 | 2,432.5 | 1.09× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,816.0 | 8,972.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 480.5 | 439.0 | 1.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,366.7 | 85,233.4 | 1.10× faster |
| integer greater equal | 1,024 elements, int64 | 437.7 | 399.4 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,466.7 | 87,100.0 | 1.10× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,933.3 | 247,133.3 | 1.10× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 46,200.0 | 42,133.3 | 1.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 480.5 | 438.0 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,191.5 | 6,555.0 | 1.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 480.0 | 437.5 | 1.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 477.0 | 434.5 | 1.10× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,933.4 | 246,766.6 | 1.10× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 945.5 | 861.0 | 1.10× faster |
| Array method: tolist | 3 elements | 91.6 | 83.3 | 1.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,945.3 | 1,768.8 | 1.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 482.0 | 438.0 | 1.10× faster |
| Array method: transpose | 3 elements | 164.0 | 149.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 92.0 | 83.5 | 1.10× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,972.0 | 9,028.0 | 1.10× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,200.0 | 31,866.7 | 1.10× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,328.6 | 4,819.1 | 1.11× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 528.0 | 477.5 | 1.11× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,446.2 | 1,307.7 | 1.11× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,466.7 | 84,500.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 93.5 | 84.5 | 1.11× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,166.7 | 31,766.6 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,133.4 | 31,733.3 | 1.11× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,300.0 | 61,633.4 | 1.11× faster |
| exp | 1,024 elements | 2,299.0 | 2,074.5 | 1.11× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,016.7 | 8,133.4 | 1.11× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,118.2 | 8,218.2 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 480.5 | 432.5 | 1.11× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,316.6 | 8,383.3 | 1.11× faster |
| Contour: bound column add | 1,000 × 2, float64 | 527.5 | 474.5 | 1.11× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,600.0 | 32,900.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 405.0 | 364.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 9,643.7 | 8,667.2 | 1.11× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,154.6 | 8,227.3 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 40,733.3 | 36,600.0 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,466.6 | 31,866.7 | 1.11× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 371.8 | 334.0 | 1.11× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,323.8 | 4,776.2 | 1.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 7,480.0 | 1.11× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 489.5 | 439.0 | 1.12× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,100.0 | 31,466.7 | 1.12× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 26,266.7 | 23,533.4 | 1.12× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,133.3 | 31,466.7 | 1.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,400.0 | 83,633.4 | 1.12× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 10,192.0 | 9,124.0 | 1.12× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,366.7 | 8,383.3 | 1.12× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,166.7 | 31,466.7 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 364.8 | 326.3 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 372.5 | 333.0 | 1.12× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 362.0 | 323.5 | 1.12× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,866.6 | 32,933.4 | 1.12× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 491.5 | 439.0 | 1.12× faster |
| integer operator.positive | 1,024 elements, int64 | 451.2 | 403.0 | 1.12× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,373.5 | 13,715.2 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,378.0 | 5,690.0 | 1.12× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,366.7 | 31,500.0 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,960.5 | 1,744.5 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.5 | 359.0 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,699.9 | 2,400.0 | 1.12× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,745.0 | 2,440.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,200.0 | 6,400.0 | 1.13× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 8,962.5 | 7,962.5 | 1.13× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,192.5 | 26,817.2 | 1.13× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,800.0 | 68,200.0 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,366.7 | 35,833.3 | 1.13× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,600.0 | 17,383.3 | 1.13× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 30,940.0 | 27,440.0 | 1.13× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,766.6 | 35,266.6 | 1.13× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 364.5 | 323.3 | 1.13× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,366.7 | 43,733.4 | 1.13× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,212.5 | 6,387.5 | 1.13× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,133.3 | 25,800.0 | 1.13× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,566.7 | 41,200.0 | 1.13× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.2 | 403.6 | 1.13× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 27,333.3 | 24,166.7 | 1.13× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 440.0 | 389.0 | 1.13× faster |
| integer not equal | 1,024 elements, int64 | 455.4 | 402.5 | 1.13× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 521.0 | 460.5 | 1.13× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,666.7 | 67,699.9 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,133.3 | 26,600.0 | 1.13× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,000.0 | 4,408.3 | 1.13× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 493.5 | 435.0 | 1.13× faster |
| integer operator.less | 1,024 elements, int64 | 446.2 | 393.1 | 1.14× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 17,500.0 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,185.7 | 4,566.7 | 1.14× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,180.9 | 4,561.9 | 1.14× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,366.6 | 35,533.4 | 1.14× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 15,633.3 | 1.14× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 17,500.0 | 1.14× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,171.4 | 4,547.6 | 1.14× faster |
| integer operator.equal | 1,024 elements, int64 | 446.6 | 392.6 | 1.14× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,087.5 | 7,987.5 | 1.14× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,816.7 | 17,416.7 | 1.14× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 371.5 | 326.5 | 1.14× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,433.4 | 35,533.4 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,851.2 | 2,505.5 | 1.14× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,400.0 | 35,500.0 | 1.14× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.6 | 15,600.0 | 1.14× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,185.7 | 4,552.4 | 1.14× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,427.4 | 11,781.0 | 1.14× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,695.8 | 4,116.7 | 1.14× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,466.7 | 35,466.7 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 99,766.7 | 87,333.3 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.1 | 1.14× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,500.0 | 35,400.0 | 1.14× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,704.2 | 4,108.3 | 1.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,566.7 | 86,066.7 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,882.4 | 2,515.6 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 201.6 | 175.9 | 1.15× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,700.0 | 4,100.0 | 1.15× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,704.2 | 4,100.0 | 1.15× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,366.6 | 35,133.3 | 1.15× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 446.5 | 388.5 | 1.15× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,702.2 | 4,957.7 | 1.15× faster |
| Contour: minimum identical | 4,096 elements | 1,031.3 | 895.8 | 1.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.2 | 392.6 | 1.15× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,400.0 | 35,066.7 | 1.15× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,400.0 | 35,066.7 | 1.15× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,400.0 | 35,033.3 | 1.15× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 296,740.0 | 257,260.0 | 1.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.2 | 390.1 | 1.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,466.7 | 47,166.7 | 1.15× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,016.7 | 4,341.7 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,533.2 | 8,247.3 | 1.16× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 28,100.0 | 24,300.0 | 1.16× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 79,066.6 | 68,233.3 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,806.0 | 2,421.0 | 1.16× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 41,033.3 | 35,400.0 | 1.16× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,309.5 | 4,576.2 | 1.16× faster |
| integer operator.greater | 1,024 elements, int64 | 452.0 | 389.5 | 1.16× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 48,432.5 | 41,713.5 | 1.16× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,366.7 | 34,733.3 | 1.16× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,814.6 | 2,418.8 | 1.16× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,314.3 | 4,566.7 | 1.16× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,812.5 | 2,416.7 | 1.16× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 103,318.0 | 88,690.0 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,510.5 | 8,157.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,145.5 | 4,409.1 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,528.0 | 8,163.5 | 1.17× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,136.4 | 4,400.0 | 1.17× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 525.5 | 450.0 | 1.17× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,237.5 | 7,900.0 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,464.6 | 1,252.3 | 1.17× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,296.9 | 1,960.0 | 1.17× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 164,300.0 | 140,166.7 | 1.17× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 340.0 | 290.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 135.9 | 115.8 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,699.9 | 2,300.1 | 1.17× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 7,950.0 | 1.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 579.5 | 493.5 | 1.17× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,574.8 | 171,653.8 | 1.17× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,868.0 | 1,590.0 | 1.17× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,281.5 | 1,940.0 | 1.18× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 7,933.4 | 1.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,472.3 | 1,247.7 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,079.7 | 7,688.7 | 1.18× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 47,674.8 | 40,319.2 | 1.18× faster |
| integer maximum | 1,024 elements, int64 | 507.3 | 427.5 | 1.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,112.5 | 7,675.0 | 1.19× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 323.8 | 272.5 | 1.19× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,021.9 | 7,587.9 | 1.19× faster |
| Array method: transpose | 1,024 elements | 172.7 | 145.0 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,825.0 | 2,368.8 | 1.19× faster |
| searchsorted | 1,024 elements | 9,510.5 | 7,969.7 | 1.19× faster |
| Contour: minimum identical | 10,000 elements | 2,520.0 | 2,110.0 | 1.19× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 82,666.7 | 69,133.4 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,763.6 | 5,654.5 | 1.20× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,350.0 | 7,812.5 | 1.20× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 6,025.0 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,446.3 | 3,714.0 | 1.20× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 73,300.0 | 61,200.0 | 1.20× faster |
| integer minimum | 1,024 elements, int64 | 512.9 | 428.0 | 1.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,994.9 | 1,663.7 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,950.5 | 2,459.0 | 1.20× faster |
| hypot | 1,024 elements | 3,024.9 | 2,520.8 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 43,805.0 | 36,478.5 | 1.20× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,820.8 | 2,347.9 | 1.20× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 43,805.0 | 36,456.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,212.5 | 6,000.0 | 1.20× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 250,873.8 | 208,485.8 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,303.1 | 1,913.8 | 1.20× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,204.1 | 999.0 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,307.7 | 1,913.8 | 1.21× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 383.0 | 317.5 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,966.7 | 4,116.7 | 1.21× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,266.7 | 15,133.3 | 1.21× faster |
| where | 1,024 elements | 1,099.3 | 910.0 | 1.21× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,400.0 | 7,775.0 | 1.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.8 | 392.1 | 1.21× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 40,033.4 | 33,000.0 | 1.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 7,775.0 | 1.21× faster |
| isinf | 1,024 elements | 441.3 | 363.3 | 1.21× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,797.9 | 2,297.9 | 1.22× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,808.3 | 2,304.2 | 1.22× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,702.1 | 1,395.8 | 1.22× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,100.0 | 32,866.7 | 1.22× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,466.7 | 15,133.3 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,000.0 | 5,736.4 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,662.9 | 3,001.6 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,002.3 | 1,639.8 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: ravel multi index modes | 512 elements | 2,250.0 | 1,840.0 | 1.22× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 994.5 | 813.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,670.7 | 2,999.2 | 1.22× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 169,800.0 | 138,300.0 | 1.23× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,820.8 | 2,295.8 | 1.23× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,816.7 | 2,291.7 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,334.0 | 7,584.0 | 1.23× faster |
| squared length | 16,384 values, packed bool | 773.7 | 628.0 | 1.23× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 4,058.3 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,028.0 | 1,641.5 | 1.24× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,995.2 | 2,423.8 | 1.24× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,006.0 | 813.0 | 1.24× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,283.1 | 1,844.6 | 1.24× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,016.7 | 4,050.0 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,703.9 | 7,832.0 | 1.24× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,833.3 | 3,900.0 | 1.24× faster |
| determinant | 32 × 32 | 6,339.2 | 5,112.0 | 1.24× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 628,466.6 | 506,666.6 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 257,331.7 | 207,385.5 | 1.24× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,296.9 | 1,849.2 | 1.24× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,300.0 | 1,850.8 | 1.24× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,912.5 | 7,975.0 | 1.24× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 442.0 | 355.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,693.8 | 1,362.0 | 1.24× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,028.6 | 2,433.3 | 1.24× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,316.0 | 7,480.0 | 1.25× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,700.0 | 7,787.5 | 1.25× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,766.6 | 64,833.3 | 1.25× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,066.0 | 1,658.0 | 1.25× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,487.5 | 7,612.5 | 1.25× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,406.0 | 1,128.0 | 1.25× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,400.0 | 1,122.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 66,766.7 | 53,500.1 | 1.25× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,966.7 | 61,666.7 | 1.25× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,633.3 | 64,566.7 | 1.25× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,358.0 | 7,492.0 | 1.25× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,370.0 | 7,498.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 499.9 | 400.0 | 1.25× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,300.0 | 1,840.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,079.3 | 1,662.9 | 1.25× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,415.6 | 2,731.2 | 1.25× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 47,633.3 | 38,066.6 | 1.25× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 175,799.9 | 140,466.6 | 1.25× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,372.0 | 7,482.0 | 1.25× faster |
| linalg.det | 32 × 32 | 6,363.9 | 5,075.8 | 1.25× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,384.0 | 7,484.0 | 1.25× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,666.0 | 7,698.0 | 1.26× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,062.0 | 1,642.0 | 1.26× faster |
| Arguments: argsort axis | 512 × 3, float64 | 19,985.0 | 15,910.0 | 1.26× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,450.0 | 7,520.0 | 1.26× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,966.7 | 23,833.3 | 1.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,562.5 | 7,600.0 | 1.26× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,002.0 | 796.0 | 1.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 6,490.0 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 6,981.8 | 5,545.5 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 261,423.3 | 207,442.0 | 1.26× faster |
| Arguments: identity dtype | 512 × 512, int64 | 23,340.0 | 18,520.0 | 1.26× faster |
| Array method: tolist.rows | 3 × 3 float64 | 134.3 | 106.5 | 1.26× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,229.0 | 8,112.5 | 1.26× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,737.5 | 2,170.8 | 1.26× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,231.0 | 8,109.5 | 1.26× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,836.4 | 5,418.2 | 1.26× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 80,733.4 | 63,866.7 | 1.26× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 437.5 | 346.0 | 1.26× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 579.5 | 458.0 | 1.27× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,741.7 | 2,166.7 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,354.5 | 5,809.1 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 2,050.0 | 1.27× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,636.0 | 7,594.0 | 1.27× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,433.3 | 14,516.7 | 1.27× faster |
| Arguments: interp boundaries | 512 elements | 1,905.0 | 1,500.0 | 1.27× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 78,633.4 | 61,900.0 | 1.27× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 282,243.0 | 222,162.7 | 1.27× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 78,433.3 | 61,733.3 | 1.27× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,300.0 | 14,400.0 | 1.27× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,237.5 | 10,412.5 | 1.27× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,233.3 | 35,566.7 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 101.7 | 80.0 | 1.27× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 86,700.0 | 68,133.3 | 1.27× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,366.7 | 18,333.3 | 1.27× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,950.0 | 3,883.3 | 1.27× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,666.6 | 34,966.7 | 1.28× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,366.7 | 35,466.6 | 1.28× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 176,233.3 | 137,666.6 | 1.28× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,300.0 | 10,375.0 | 1.28× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,145.5 | 5,572.7 | 1.28× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,090.9 | 5,527.3 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,245.5 | 5,645.4 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 289.1 | 225.0 | 1.28× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 83,100.1 | 64,666.7 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 59,633.3 | 46,400.0 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 284,855.2 | 221,518.2 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,106.2 | 1,637.5 | 1.29× faster |
| Array method: reshape | 3 elements | 135.5 | 105.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 59,900.0 | 46,566.6 | 1.29× faster |
| fmax | 1,024 elements | 531.5 | 413.0 | 1.29× faster |
| Arguments: tobytes order | 8 × 3, float64 | 251.0 | 195.0 | 1.29× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,700.0 | 64,233.3 | 1.29× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 82,333.3 | 63,933.4 | 1.29× faster |
| Array method: ravel | 1,024 elements | 94.8 | 73.5 | 1.29× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,005.5 | 779.0 | 1.29× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,266.6 | 35,066.6 | 1.29× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,567.8 | 1,214.3 | 1.29× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,300.0 | 35,066.7 | 1.29× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,506.0 | 5,035.8 | 1.29× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 186.7 | 144.5 | 1.29× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,887.5 | 7,650.0 | 1.29× faster |
| isnan | 1,024 elements | 431.5 | 333.8 | 1.29× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 49,966.6 | 38,633.3 | 1.29× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,245.4 | 5,600.0 | 1.29× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,857.0 | 2,981.0 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 637,500.0 | 492,366.7 | 1.29× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,477.0 | 2,683.2 | 1.30× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 83,900.1 | 64,733.4 | 1.30× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 452.0 | 348.5 | 1.30× faster |
| Contour: isfinite all | 2,048 elements | 921.6 | 710.3 | 1.30× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,040.0 | 1,572.0 | 1.30× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 339,766.7 | 261,633.3 | 1.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 441,498.2 | 339,409.0 | 1.30× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,624.5 | 11,229.5 | 1.30× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 83,133.3 | 63,833.4 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 295.3 | 226.6 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 295.3 | 226.6 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,633.3 | 45,733.4 | 1.30× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 287,859.0 | 220,399.7 | 1.31× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 644,833.3 | 493,700.0 | 1.31× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,453.8 | 1,112.3 | 1.31× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,300.8 | 2,524.6 | 1.31× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,054.0 | 1,570.0 | 1.31× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,225.0 | 2,464.0 | 1.31× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 350,833.3 | 267,866.6 | 1.31× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,966.7 | 34,300.1 | 1.31× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 433,947.0 | 330,140.3 | 1.31× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 438.5 | 333.0 | 1.32× faster |
| Array method: ravel | 3 elements | 96.8 | 73.5 | 1.32× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,533.0 | 10,268.5 | 1.32× faster |
| float64 | scalar 3 | 102.5 | 77.7 | 1.32× faster |
| float64 | scalar 1,024 | 102.5 | 77.7 | 1.32× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 353,300.0 | 267,733.4 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 435,238.5 | 329,697.0 | 1.32× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,613.0 | 4,998.8 | 1.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 289,423.2 | 218,615.0 | 1.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,433.4 | 15,433.3 | 1.32× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 439.0 | 331.5 | 1.32× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,650.0 | 8,037.5 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 72,833.3 | 54,933.3 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 726.8 | 548.0 | 1.33× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,646.7 | 7,273.0 | 1.33× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,687.5 | 8,050.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,391.1 | 1,047.7 | 1.33× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 81,966.6 | 61,733.3 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 504,039.8 | 379,542.0 | 1.33× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 47,300.0 | 35,600.0 | 1.33× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,285.5 | 3,222.0 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 59,433.4 | 44,633.3 | 1.33× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 44,733.4 | 33,566.7 | 1.33× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 750.1 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,381.8 | 5,536.4 | 1.33× faster |
| Contour: column slice add | 1,000 × 2, float64 | 759.5 | 569.5 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,495.7 | 3,368.8 | 1.33× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,630.0 | 1,970.0 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,875.0 | 8,137.5 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 113.0 | 84.5 | 1.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 48,066.7 | 35,933.4 | 1.34× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 675,966.7 | 505,266.7 | 1.34× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,333.4 | 142,200.0 | 1.34× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,383.3 | 17,466.6 | 1.34× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 48,499.9 | 36,200.0 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,659.8 | 1,238.3 | 1.34× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 49,766.7 | 37,100.0 | 1.34× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,900.0 | 8,125.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,503.5 | 3,356.7 | 1.34× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,120.0 | 2,325.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 489,723.3 | 364,648.2 | 1.34× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,686.5 | 10,187.5 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,572.7 | 5,636.4 | 1.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,300.0 | 4,687.5 | 1.34× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 439.5 | 327.0 | 1.34× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 47,400.0 | 35,266.6 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 486,489.2 | 361,833.0 | 1.34× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,366.7 | 44,133.4 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,275.0 | 9,862.5 | 1.35× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,135,340.0 | 1,586,120.0 | 1.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,466.7 | 15,166.7 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.1 | 2,000.0 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,300.0 | 9,850.0 | 1.35× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,213.0 | 1,638.0 | 1.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,150.0 | 4,550.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,178.5 | 1,611.7 | 1.35× faster |
| Arguments: sort axis | 512 × 3, float64 | 16,860.0 | 12,445.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,702.3 | 1,256.2 | 1.36× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,333.4 | 32,700.0 | 1.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 20,533.3 | 15,133.4 | 1.36× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 47,900.0 | 35,300.0 | 1.36× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 191,066.7 | 140,766.7 | 1.36× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,616.7 | 6,341.7 | 1.36× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 340.0 | 250.0 | 1.36× faster |
| count nonzero | 16,384 values, packed bool | 775.3 | 570.0 | 1.36× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,033.3 | 139,566.7 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,700.0 | 15,200.0 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,587.0 | 3,365.3 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,800.0 | 32,833.4 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,333.3 | 43,300.0 | 1.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 515,662.8 | 376,216.8 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,176.6 | 1,587.1 | 1.37× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 49,466.7 | 36,066.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,233.3 | 43,166.6 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,600.0 | 43,400.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.1 | 400.0 | 1.38× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,204.1 | 875.3 | 1.38× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,477.0 | 6,161.5 | 1.38× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,019.5 | 741.0 | 1.38× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,133.3 | 34,233.4 | 1.38× faster |
| ptp | 1,024 elements | 1,594.5 | 1,157.8 | 1.38× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,608.3 | 6,250.0 | 1.38× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 56,333.4 | 40,900.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 89,366.7 | 64,866.7 | 1.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,465.5 | 6,137.0 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 471,942.0 | 341,769.7 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,772.7 | 5,627.3 | 1.38× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,801.5 | 4,196.8 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,818.3 | 4,207.3 | 1.38× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 86,133.3 | 62,266.7 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.1 | 649.9 | 1.38× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 49,530.0 | 35,717.8 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 90,933.3 | 65,566.7 | 1.39× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,487.5 | 4,675.0 | 1.39× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 26,360.0 | 18,995.0 | 1.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,632.5 | 51,603.5 | 1.39× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,437.5 | 4,637.5 | 1.39× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 3,970.8 | 2,858.3 | 1.39× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,022.5 | 735.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,100.0 | 5,818.2 | 1.39× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 498,780.0 | 358,240.0 | 1.39× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,562.5 | 4,712.5 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,399.5 | 5,311.5 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,366.7 | 980.5 | 1.39× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,400.0 | 4,587.5 | 1.40× faster |
| Arguments: empty dtype | 8 × 3, int64 | 171.0 | 122.5 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 56,700.0 | 40,600.0 | 1.40× faster |
| Array method: totuples | 1,024 × 3 float64 | 57,010.0 | 40,817.0 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,190.9 | 5,854.5 | 1.40× faster |
| where(condition): 2d | 8 × 2 | 420.0 | 300.0 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 56,633.3 | 40,400.0 | 1.40× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,572.0 | 11,807.2 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,566.7 | 14,633.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,600.0 | 14,633.3 | 1.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,333.4 | 33,566.7 | 1.41× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 839.2 | 594.8 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,700.0 | 14,666.6 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 849.9 | 1.41× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,004.2 | 2,833.3 | 1.41× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,363.6 | 5,909.1 | 1.42× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 176.2 | 124.5 | 1.42× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 74,933.3 | 52,799.9 | 1.42× faster |
| iterable | 1,024 elements | 105.5 | 74.3 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,272.7 | 5,818.2 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.3 | 14,633.3 | 1.42× faster |
| iterable | 3 elements | 105.7 | 74.2 | 1.42× faster |
| argmax | 1,024 elements | 1,187.5 | 832.5 | 1.43× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 201,500.0 | 141,133.4 | 1.43× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,870.8 | 2,010.4 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 350.1 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,566.6 | 14,400.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,533.3 | 14,366.7 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 237,880.0 | 166,273.5 | 1.43× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,400.8 | 2,376.2 | 1.43× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,818.5 | 11,749.0 | 1.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,700.0 | 6,775.0 | 1.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,083.0 | 25,897.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,633.3 | 14,400.0 | 1.43× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,233.5 | 5,041.5 | 1.43× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,706.3 | 1,187.5 | 1.44× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,083.3 | 5,625.0 | 1.44× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,193.7 | 7,093.2 | 1.44× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,378.9 | 2,350.0 | 1.44× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,318.5 | 1,612.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,733.3 | 14,400.0 | 1.44× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,250.5 | 5,033.5 | 1.44× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,708.3 | 1,185.4 | 1.44× faster |
| zeros | 1,024 elements | 229.5 | 159.2 | 1.44× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 48,466.7 | 33,600.0 | 1.44× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 377,466.7 | 261,666.7 | 1.44× faster |
| signbit | 1,024 elements | 409.0 | 283.0 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,193.5 | 4,976.8 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,613.0 | 5,957.5 | 1.45× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 400.2 | 276.5 | 1.45× faster |
| Arguments: ravel multi index modes | 8 elements | 637.5 | 439.8 | 1.45× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,000.0 | 2,758.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 46,066.7 | 31,766.6 | 1.45× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 350.5 | 241.5 | 1.45× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,633.3 | 5,941.7 | 1.45× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,016.7 | 2,762.5 | 1.45× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,582.8 | 4,525.3 | 1.45× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 522.3 | 358.7 | 1.46× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,406.0 | 20,190.0 | 1.46× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,618.0 | 4,537.0 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,766.7 | 34,800.0 | 1.46× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,616.7 | 5,900.0 | 1.46× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,314,560.0 | 1,584,700.0 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,605.3 | 4,519.5 | 1.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,112.5 | 6,912.5 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,573.5 | 4,491.5 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,133.3 | 34,900.0 | 1.47× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 11,916.0 | 8,133.0 | 1.47× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 390,633.3 | 266,500.0 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,530.7 | 3,089.8 | 1.47× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,199.9 | 1,499.9 | 1.47× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.4 | 34,633.3 | 1.47× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 426,660.0 | 290,200.0 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 96,300.0 | 65,500.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,900.1 | 1.47× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,836.4 | 3,281.8 | 1.47× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,166.7 | 34,666.6 | 1.48× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,315.8 | 4,956.2 | 1.48× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,638.0 | 4,495.3 | 1.48× faster |
| Array method: astype | 3 elements | 200.5 | 135.8 | 1.48× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,075.0 | 5,466.7 | 1.48× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,198.1 | 6,890.9 | 1.48× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,058.3 | 5,441.7 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,427.3 | 963.8 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,366.7 | 13,733.4 | 1.48× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,112.5 | 6,812.5 | 1.48× faster |
| unravel index | 1,024 elements | 1,948.7 | 1,311.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,466.7 | 13,766.7 | 1.49× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,398.3 | 4,973.0 | 1.49× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 731.3 | 491.5 | 1.49× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 475.5 | 319.5 | 1.49× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 46,300.0 | 31,100.0 | 1.49× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 475.0 | 319.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,466.7 | 13,733.4 | 1.49× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,137.5 | 30,958.7 | 1.49× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 476.5 | 319.5 | 1.49× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,312.5 | 6,912.5 | 1.49× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,146.0 | 6,130.5 | 1.49× faster |
| Arguments: bincount minlength | 512 elements | 970.0 | 650.0 | 1.49× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,136.4 | 6,790.9 | 1.49× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,918.2 | 3,290.9 | 1.49× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,054.5 | 6,727.3 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,633.3 | 13,800.0 | 1.50× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,977.0 | 1,322.2 | 1.50× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,187.0 | 6,136.5 | 1.50× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 96,333.4 | 64,300.0 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 210.0 | 140.0 | 1.50× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,609.1 | 3,072.7 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,432.2 | 954.7 | 1.50× faster |
| in-place power | 3 elements | 300.1 | 200.0 | 1.50× faster |
| nvarray | 1,024 elements | 228.9 | 152.5 | 1.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,825.3 | 2,544.0 | 1.50× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,083.3 | 5,375.0 | 1.50× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 286,340.0 | 190,300.0 | 1.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,490.0 | 51,497.0 | 1.50× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,603.1 | 1,065.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,363.6 | 4,890.9 | 1.51× faster |
| bincount | 1,024 elements | 1,558.0 | 1,034.8 | 1.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,372.7 | 4,890.9 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 97,733.3 | 64,800.0 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,445.5 | 4,936.4 | 1.51× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 711.3 | 471.5 | 1.51× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 199,880.0 | 132,340.0 | 1.51× faster |
| isfinite | 3 elements | 261.7 | 173.2 | 1.51× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,633.3 | 3,066.7 | 1.51× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,551.1 | 9,627.5 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,366.7 | 63,033.3 | 1.51× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,715.0 | 3,116.0 | 1.51× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,627.3 | 3,054.5 | 1.51× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 476.0 | 314.0 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,236.4 | 6,745.5 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 705.0 | 1.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 259,000.0 | 170,520.0 | 1.52× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,022.8 | 2,647.7 | 1.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 259,720.0 | 170,840.0 | 1.52× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,245.5 | 6,736.4 | 1.52× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 215,275.0 | 141,531.7 | 1.52× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,509.1 | 4,936.3 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,720.0 | 170,680.0 | 1.52× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,350.0 | 6,800.0 | 1.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 260,060.0 | 170,780.0 | 1.52× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,801.0 | 1,182.5 | 1.52× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,655.7 | 4,369.0 | 1.52× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 56,000.0 | 36,733.3 | 1.52× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,804.1 | 1,182.5 | 1.53× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,233.4 | 60,366.7 | 1.53× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,687.5 | 6,987.5 | 1.53× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,900.0 | 3,200.0 | 1.53× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,722.5 | 13,526.5 | 1.53× faster |
| sqrt | 1,024 elements | 609.8 | 397.6 | 1.53× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,872.7 | 5,118.2 | 1.54× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 649.9 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,227.3 | 9,236.4 | 1.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,612.5 | 6,887.5 | 1.54× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,934.5 | 9,691.2 | 1.54× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 703.1 | 456.2 | 1.54× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,737.5 | 6,962.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,236.4 | 9,227.3 | 1.54× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.1 | 235.9 | 1.54× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,787.5 | 6,987.5 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,190.9 | 9,190.9 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,058.3 | 5,216.7 | 1.54× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,854.6 | 3,136.4 | 1.55× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,455.4 | 940.0 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,818.2 | 3,109.1 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,218.2 | 9,163.6 | 1.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,357.0 | 25,975.0 | 1.55× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,467.4 | 16,376.4 | 1.56× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,460.0 | 938.5 | 1.56× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,116.7 | 5,216.7 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,628.6 | 5,542.9 | 1.56× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 305.0 | 195.8 | 1.56× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,963.6 | 5,109.1 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,387.5 | 2,812.5 | 1.56× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,972.7 | 5,109.1 | 1.56× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,291.7 | 2,750.0 | 1.56× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,530.0 | 980.0 | 1.56× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,066.7 | 5,158.3 | 1.56× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,255.0 | 5,918.0 | 1.56× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 67,733.3 | 43,266.7 | 1.57× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,083.3 | 5,158.3 | 1.57× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,312.5 | 2,750.0 | 1.57× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,712.5 | 6,825.0 | 1.57× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,800.0 | 6,875.0 | 1.57× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,362.5 | 2,775.0 | 1.57× faster |
| minimum | 1,024 elements | 489.2 | 311.1 | 1.57× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 258.7 | 164.5 | 1.57× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 308.7 | 196.3 | 1.57× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,837.5 | 6,887.5 | 1.57× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,789.7 | 1,136.1 | 1.58× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,340.0 | 850.0 | 1.58× faster |
| Output reuse: prod **Below 2.0×** | 512 × 3, float64 | 3,814.5 | 2,419.0 | 1.58× faster |
| maximum | 1,024 elements | 491.7 | 311.8 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,614.3 | 5,457.2 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,728.6 | 5,528.6 | 1.58× faster |
| empty | 3 elements | 118.5 | 74.9 | 1.58× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,227.3 | 5,200.0 | 1.58× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,399.6 | 1,516.4 | 1.58× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,326.0 | 2,101.0 | 1.58× faster |
| divmod | 1,024 elements | 7,909.4 | 4,994.0 | 1.58× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,935.0 | 5,010.0 | 1.58× faster |
| Contour: minimum identical | 2,048 elements | 790.7 | 499.0 | 1.58× faster |
| take | 1,024 elements | 2,466.2 | 1,556.3 | 1.58× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,800.0 | 4,918.2 | 1.59× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,600.5 | 1,639.5 | 1.59× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 310.3 | 195.5 | 1.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,763.6 | 4,890.9 | 1.59× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,400.0 | 2,770.8 | 1.59× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,200.0 | 5,163.6 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,300.0 | 5,854.5 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,828.6 | 5,557.1 | 1.59× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,322.5 | 2,091.0 | 1.59× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,945.5 | 5,000.0 | 1.59× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 196,700.0 | 123,760.0 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.8 | 187.8 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,107.8 | 1,952.7 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,685.7 | 5,457.2 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,309.1 | 5,845.5 | 1.59× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,781.8 | 4,881.8 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 98,766.7 | 61,933.3 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,728.6 | 5,471.4 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 96,366.7 | 60,400.0 | 1.60× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,181.8 | 5,127.3 | 1.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 223,993.8 | 140,171.0 | 1.60× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,165.5 | 729.2 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,928.6 | 5,585.7 | 1.60× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 804.0 | 502.8 | 1.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 500.1 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| in-place true divide | 1,024 elements | 800.0 | 499.9 | 1.60× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,586.5 | 1,614.5 | 1.60× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,466.7 | 2,787.5 | 1.60× faster |
| nvarray | 3 elements | 118.9 | 74.2 | 1.60× faster |
| zeros | 3 elements | 120.4 | 75.0 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,490.9 | 5,909.1 | 1.61× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,508.3 | 2,804.2 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 681.2 | 423.4 | 1.61× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,479.2 | 2,783.3 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,116.4 | 1,934.0 | 1.61× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 211.3 | 131.0 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,871.4 | 5,500.0 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,518.2 | 5,900.0 | 1.61× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,945.5 | 4,918.2 | 1.62× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,100.0 | 24,133.4 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,933.4 | 57,833.3 | 1.62× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,108.4 | 11,757.3 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,437.5 | 4,575.0 | 1.63× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 291.5 | 179.0 | 1.63× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,103.5 | 675.8 | 1.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,588.5 | 1,585.0 | 1.63× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 802.0 | 490.3 | 1.64× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 279,318.5 | 170,681.5 | 1.64× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,099.9 | 1.64× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,185.4 | 11,718.2 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,525.0 | 4,587.5 | 1.64× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 279,911.0 | 170,562.0 | 1.64× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,433.4 | 24,633.3 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 282.5 | 172.0 | 1.64× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,294.1 | 1,393.7 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,875.0 | 1,745.8 | 1.65× faster |
| prod | 1,024 elements | 2,153.0 | 1,306.7 | 1.65× faster |
| arange: integer step float dtype | 10,000 elements | 3,441.5 | 2,088.7 | 1.65× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 373.4 | 226.6 | 1.65× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 263.0 | 159.5 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 95,433.3 | 57,866.6 | 1.65× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 40,033.4 | 24,266.7 | 1.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 692,800.0 | 419,900.0 | 1.65× faster |
| Contour: same column | 10,000 × 2, float64 | 165.0 | 100.0 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,600.0 | 4,600.0 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,425.0 | 4,487.5 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 754.3 | 455.9 | 1.65× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,235,540.0 | 1,349,540.0 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 754.3 | 453.9 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,725.0 | 4,637.5 | 1.67× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,518.4 | 1,511.7 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| sqrt out **Below 2.0×** | 512 elements | 450.0 | 270.0 | 1.67× faster |
| less | 1,024 elements | 581.5 | 348.8 | 1.67× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 93,333.3 | 55,933.4 | 1.67× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 285,993.2 | 171,251.2 | 1.67× faster |
| less equal | 1,024 elements | 581.2 | 348.0 | 1.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 697,460.0 | 417,320.0 | 1.67× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 230,040.0 | 137,360.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,500.0 | 4,475.0 | 1.68× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,791.7 | 2,858.3 | 1.68× faster |
| count nonzero | 3 elements | 212.5 | 126.8 | 1.68× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,600.0 | 5,127.3 | 1.68× faster |
| arange: integer step float dtype | 576 elements | 470.5 | 280.0 | 1.68× faster |
| arange: float stop | 10,000 elements | 3,457.0 | 2,056.2 | 1.68× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,681.8 | 5,163.6 | 1.68× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,590.9 | 5,109.1 | 1.68× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 371.9 | 221.1 | 1.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,787.5 | 2,845.8 | 1.68× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,166.6 | 24,466.7 | 1.68× faster |
| not equal | 1,024 elements | 586.4 | 348.1 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 538.8 | 319.7 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,633.4 | 56,133.4 | 1.69× faster |
| greater equal | 1,024 elements | 583.1 | 345.6 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,550.0 | 4,475.0 | 1.69× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,349.0 | 140,609.5 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 275.8 | 163.2 | 1.69× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,332.3 | 1,380.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 32,066.7 | 18,966.6 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,675.0 | 4,537.5 | 1.69× faster |
| squared length | 128 values, stepped bool | 239.0 | 141.3 | 1.69× faster |
| greater | 1,024 elements | 585.4 | 345.9 | 1.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,432.0 | 2,619.0 | 1.69× faster |
| Arguments: full dtype | 512 × 3, int64 | 880.0 | 520.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 32,266.7 | 19,066.7 | 1.69× faster |
| equal | 1,024 elements | 589.7 | 348.1 | 1.69× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,363.3 | 1,394.5 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 32,266.6 | 19,033.4 | 1.70× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 680.5 | 401.3 | 1.70× faster |
| variable-count repeat | 8 elements, float64, contiguous | 849.9 | 500.1 | 1.70× faster |
| Arguments: ones dtype | 512 × 3, int64 | 850.0 | 500.0 | 1.70× faster |
| Arguments: unravel index order | 8 coordinates, F order | 641.5 | 377.3 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 296.8 | 174.5 | 1.70× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,762.7 | 7,502.3 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 32,000.0 | 18,800.0 | 1.70× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,100.0 | 24,133.4 | 1.70× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 279.8 | 164.2 | 1.70× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,801.0 | 1,056.7 | 1.70× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,908.3 | 2,879.2 | 1.70× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,790.9 | 5,154.6 | 1.71× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,802.1 | 1,055.7 | 1.71× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,267.0 | 742.0 | 1.71× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,895.8 | 2,866.7 | 1.71× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,770.5 | 2,206.0 | 1.71× faster |
| arange: descending float | 10,000 elements | 3,496.8 | 2,043.2 | 1.71× faster |
| arange: fractional step | 10,000 elements | 3,512.5 | 2,050.5 | 1.71× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 270.3 | 157.8 | 1.71× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,282.0 | 748.0 | 1.71× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,191.8 | 693.8 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,279.6 | 1,326.6 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 273.2 | 159.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,800.0 | 18,500.0 | 1.72× faster |
| Contour: same column | 40 × 2, float64 | 154.0 | 89.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,733.3 | 18,433.4 | 1.72× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,423.0 | 1,987.5 | 1.72× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 42,433.4 | 24,633.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 31,933.3 | 18,533.3 | 1.72× faster |
| arange: bool | 1 elements | 182.0 | 105.5 | 1.73× faster |
| empty | 1,024 elements | 137.8 | 79.9 | 1.73× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,704.0 | 13,155.0 | 1.73× faster |
| Contour: same column | 1,000 × 2, float64 | 154.5 | 89.5 | 1.73× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 685.2 | 396.9 | 1.73× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 42,633.3 | 24,666.6 | 1.73× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,979.2 | 2,879.2 | 1.73× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 272.5 | 157.5 | 1.73× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,585.3 | 2,649.5 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,619.1 | 1,513.3 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,554.6 | 4,363.6 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,800.0 | 18,366.7 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,850.5 | 6,266.5 | 1.73× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,867.5 | 6,275.5 | 1.73× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 408.2 | 235.2 | 1.74× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 765.8 | 441.3 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,428.6 | 7,157.1 | 1.74× faster |
| square | 1,024 elements | 446.7 | 257.2 | 1.74× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,072.0 | 4,071.5 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,572.7 | 4,354.5 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,500.0 | 7,185.7 | 1.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,428.6 | 7,142.8 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,750.1 | 1.74× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,975.0 | 2,854.2 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,457.1 | 7,142.9 | 1.74× faster |
| interp.periodic | 1,024 elements | 25,639.0 | 14,680.3 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,514.3 | 7,157.1 | 1.75× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 245.0 | 140.0 | 1.75× faster |
| sin out **Below 2.0×** | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.1 | 400.0 | 1.75× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 256.2 | 146.2 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,542.9 | 7,157.1 | 1.75× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,745.5 | 4,418.2 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 698.0 | 398.0 | 1.75× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,599.5 | 2,622.3 | 1.75× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 257.0 | 146.5 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.2 | 1,187.5 | 1.75× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 188.5 | 1.76× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,218.6 | 693.8 | 1.76× faster |
| copysign | 1,024 elements | 713.7 | 406.2 | 1.76× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,292.2 | 1,303.9 | 1.76× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,736.3 | 4,400.0 | 1.76× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 195.7 | 111.2 | 1.76× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 118,930.0 | 67,562.0 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,800.0 | 7,271.4 | 1.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,989.0 | 43,649.0 | 1.76× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,789.7 | 1,014.4 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,942.9 | 7,328.6 | 1.77× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 338.7 | 191.8 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,067.2 | 1,167.2 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,323.8 | 1,876.2 | 1.77× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 405.7 | 229.0 | 1.77× faster |
| arange: float dtype | 10,000 elements | 3,440.3 | 1,938.2 | 1.77× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 340.5 | 191.8 | 1.78× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 409.5 | 230.2 | 1.78× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,532.7 | 1,985.5 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 682.8 | 383.6 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 282.3 | 158.5 | 1.78× faster |
| arange: bool | 2 elements | 187.5 | 105.2 | 1.78× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,635.0 | 2,040.0 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 659.0 | 369.5 | 1.78× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,133.4 | 24,166.7 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 691.0 | 386.7 | 1.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,025.0 | 5,050.0 | 1.79× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,278.1 | 6,309.9 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 489.0 | 273.5 | 1.79× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,936.0 | 2,201.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,938.3 | 1,083.6 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 507.0 | 283.3 | 1.79× faster |
| integer pow | 3 elements, int64 | 263.1 | 146.9 | 1.79× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,733.3 | 2,642.8 | 1.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,732.5 | 22,146.0 | 1.79× faster |
| pow | 3 elements | 268.7 | 149.6 | 1.80× faster |
| ravel multi index | 1,024 elements | 3,665.7 | 2,040.0 | 1.80× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.8 | 166.7 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 714.8 | 397.7 | 1.80× faster |
| integer power | 3 elements, int64 | 263.9 | 146.7 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 500.1 | 1.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.1 | 500.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 499.9 | 1.80× faster |
| in-place multiply | 1,024 elements | 899.9 | 499.9 | 1.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.1 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 499.9 | 1.80× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 44,233.3 | 24,566.7 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 289.5 | 160.8 | 1.80× faster |
| power | 3 elements | 269.3 | 149.4 | 1.80× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 710.5 | 394.0 | 1.80× faster |
| true divide | 1,024 elements | 480.7 | 266.3 | 1.80× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,190.9 | 3,981.8 | 1.81× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 221,470.8 | 122,617.2 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,863,240.0 | 2,692,100.0 | 1.81× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,809.5 | 2,661.9 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,295.2 | 1,823.8 | 1.81× faster |
| argmin | 1,024 elements | 1,190.5 | 658.0 | 1.81× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 711.5 | 393.2 | 1.81× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,511.0 | 1,939.5 | 1.81× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 508.0 | 280.5 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 286.7 | 158.2 | 1.81× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 250,560.0 | 138,240.0 | 1.81× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 712.5 | 392.7 | 1.81× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 286.8 | 158.0 | 1.81× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 285.0 | 157.0 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 285.5 | 157.3 | 1.82× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,200.0 | 3,963.6 | 1.82× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,200.0 | 5,062.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,368.8 | 1,851.6 | 1.82× faster |
| Arguments: astype dtype | 8 × 3, float64 | 222.0 | 122.0 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 488.0 | 268.0 | 1.82× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 89,900.0 | 49,366.6 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 17,645.0 | 9,689.3 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,404.7 | 1,869.5 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.3 | 161.5 | 1.82× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,857.1 | 2,661.9 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 295.2 | 161.8 | 1.83× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,570.0 | 860.0 | 1.83× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 718.5 | 393.5 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,819.1 | 2,638.1 | 1.83× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 494.2 | 270.5 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 656.6 | 359.4 | 1.83× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,542.2 | 1,390.6 | 1.83× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 718.7 | 393.0 | 1.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,621.0 | 13,462.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,131.2 | 1,165.2 | 1.83× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 121,298.0 | 66,314.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,102.3 | 1,149.2 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,262.5 | 5,062.5 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,955.5 | 1,068.0 | 1.83× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 720.2 | 393.3 | 1.83× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.0 | 160.5 | 1.83× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,412.5 | 5,137.5 | 1.83× faster |
| squared length | 128 values, packed bool | 191.0 | 104.2 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,099.9 | 600.0 | 1.83× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 1,926.0 | 1,050.5 | 1.83× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 513.0 | 279.8 | 1.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,852.7 | 2,645.5 | 1.83× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,272.7 | 3,963.6 | 1.83× faster |
| minimum | 512 × 1, float64 | 434.5 | 236.7 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 262.0 | 142.8 | 1.84× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 287.5 | 156.5 | 1.84× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.8 | 188.0 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 443.0 | 240.7 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,633.3 | 50,266.7 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.3 | 158.0 | 1.84× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 290.0 | 157.2 | 1.84× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,182.0 | 27,741.0 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 259.5 | 140.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,866.7 | 2,633.3 | 1.85× faster |
| arcsinh | 3 elements | 279.8 | 151.2 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 263.3 | 142.2 | 1.85× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 519.2 | 280.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,919.0 | 2,657.1 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,395.2 | 1,833.3 | 1.85× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 247.2 | 133.5 | 1.85× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 561.5 | 303.0 | 1.85× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 399.0 | 215.0 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 400.0 | 215.5 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,985.7 | 2,685.7 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,577.2 | 1,387.7 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 521.0 | 280.5 | 1.86× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.0 | 1,282.0 | 1.86× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 319,963.5 | 172,045.3 | 1.86× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 372.0 | 200.0 | 1.86× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 372.0 | 200.0 | 1.86× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 372.0 | 200.0 | 1.86× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 372.0 | 200.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,376.2 | 1,814.3 | 1.86× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,831.5 | 9,040.5 | 1.86× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,047.6 | 2,709.5 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 263.5 | 141.2 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,447.6 | 1,847.6 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,342.9 | 6,614.3 | 1.87× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,587.5 | 5,137.5 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,211.7 | 122,227.2 | 1.87× faster |
| divide | 1,024 elements | 489.9 | 262.3 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 93,100.0 | 49,800.0 | 1.87× faster |
| sinh | 3 elements | 268.8 | 143.8 | 1.87× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,512.5 | 5,087.5 | 1.87× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 291.7 | 156.0 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,385.7 | 1,809.5 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,404.8 | 1,819.1 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 295.0 | 157.5 | 1.87× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 303.8 | 162.0 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 387.5 | 1.88× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 400.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,730.0 | 8,385.0 | 1.88× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,475.0 | 5,050.0 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 576.5 | 307.2 | 1.88× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 224,780.0 | 119,760.0 | 1.88× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,381.6 | 1,268.7 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 726.6 | 386.7 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 260.7 | 138.8 | 1.88× faster |
| frombuffer | 3 elements | 167.7 | 89.2 | 1.88× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,954.5 | 3,700.0 | 1.88× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 376.0 | 200.0 | 1.88× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,186.5 | 1,693.5 | 1.88× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.2 | 1,269.9 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 532.7 | 283.0 | 1.88× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,845.5 | 3,636.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 92,500.0 | 49,133.3 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 169.0 | 89.7 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,428.6 | 6,600.0 | 1.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.2 | 2,600.0 | 1.88× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 241.3 | 128.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,528.6 | 1,871.4 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,471.4 | 6,614.3 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 533.0 | 282.5 | 1.89× faster |
| frombuffer | 1,024 elements | 167.5 | 88.8 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 92,766.6 | 49,133.4 | 1.89× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,382.4 | 1,260.9 | 1.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,585.7 | 6,657.1 | 1.89× faster |
| ndim | 3 elements | 151.3 | 80.0 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,547.6 | 1,876.2 | 1.89× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,382.8 | 1,260.2 | 1.89× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 839,460.0 | 443,540.0 | 1.89× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,299.9 | 2,800.0 | 1.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 5,650.0 | 1.89× faster |
| Arguments: empty like shape | 8 × 3, float64 | 254.7 | 134.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,268.8 | 1,725.0 | 1.89× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.5 | 1,259.8 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 762.9 | 402.3 | 1.90× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,904.2 | 7,855.0 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 319.7 | 168.5 | 1.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,562.5 | 5,037.5 | 1.90× faster |
| log10 | 3 elements | 271.5 | 143.0 | 1.90× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,958.7 | 2,610.8 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 620.2 | 326.5 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 260.7 | 137.3 | 1.90× faster |
| frombuffer.writable | 3 elements | 171.5 | 90.2 | 1.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,706.0 | 6,685.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 553.0 | 290.7 | 1.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,593.0 | 1,363.2 | 1.90× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,366.6 | 49,066.7 | 1.90× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 265.5 | 139.5 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,311.3 | 1,739.8 | 1.90× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 310.5 | 163.0 | 1.90× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 91,966.7 | 48,233.4 | 1.91× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,600.0 | 1,363.2 | 1.91× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,030.0 | 540.0 | 1.91× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 404.5 | 212.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,166.6 | 48,299.9 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,366.7 | 16,433.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,366.7 | 16,433.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,433.4 | 16,466.6 | 1.91× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.0 | 161.2 | 1.91× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.0 | 161.7 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,400.0 | 16,433.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,466.7 | 16,466.7 | 1.91× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 311.5 | 163.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,100.0 | 48,166.6 | 1.91× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,954.5 | 3,636.4 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,357.1 | 6,457.2 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,409.5 | 1,780.9 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,466.7 | 16,433.3 | 1.91× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,600.0 | 16,499.9 | 1.92× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 313.0 | 163.2 | 1.92× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.2 | 160.7 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,414.3 | 6,471.4 | 1.92× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,262.5 | 1,700.0 | 1.92× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 977,900.0 | 509,366.6 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 384.0 | 200.0 | 1.92× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,571.0 | 2,379.5 | 1.92× faster |
| ndim | 1,024 elements | 152.7 | 79.5 | 1.92× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 264.0 | 137.3 | 1.92× faster |
| log1p | 3 elements | 272.8 | 141.8 | 1.92× faster |
| square | 3 elements | 261.2 | 135.8 | 1.92× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 363.8 | 189.0 | 1.92× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,485.7 | 6,485.7 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,700.0 | 16,466.6 | 1.93× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,518.0 | 1,307.8 | 1.93× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 311.0 | 161.5 | 1.93× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.5 | 161.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 333.7 | 172.9 | 1.93× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.3 | 162.2 | 1.93× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 314.2 | 162.8 | 1.93× faster |
| size | 3 elements | 184.0 | 95.2 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,614.3 | 6,528.6 | 1.93× faster |
| arange: float stop | 576 elements | 496.5 | 256.7 | 1.93× faster |
| size | 1,024 elements | 183.7 | 95.0 | 1.93× faster |
| Array method: copy | 1,024 elements | 333.8 | 172.6 | 1.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.5 | 124.3 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 409.2 | 211.5 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 527.5 | 272.5 | 1.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,465.0 | 7,980.0 | 1.94× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,118.2 | 3,672.7 | 1.94× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,118.2 | 3,672.7 | 1.94× faster |
| empty like | 3 elements | 204.5 | 105.5 | 1.94× faster |
| arctan2 | 3 elements | 271.5 | 140.0 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,518.0 | 1,298.4 | 1.94× faster |
| amin | 1,024 elements | 976.6 | 503.6 | 1.94× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 26,051.5 | 13,425.5 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.5 | 1,303.9 | 1.94× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,866.7 | 1,477.1 | 1.94× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 201,055.5 | 103,590.7 | 1.94× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,879.2 | 1,483.3 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.1 | 1,293.8 | 1.94× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,341.7 | 1,720.8 | 1.94× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 318.5 | 164.0 | 1.94× faster |
| integer operator.power | 3 elements, int64 | 274.4 | 141.3 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,519.1 | 1,296.9 | 1.94× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 199.8 | 102.7 | 1.94× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 359.5 | 184.7 | 1.95× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,528.5 | 1,298.4 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 413.0 | 212.0 | 1.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,585.0 | 8,000.0 | 1.95× faster |
| copysign | 3 elements | 278.3 | 142.8 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,481.0 | 1,785.7 | 1.95× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 839.2 | 430.5 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,500.0 | 1,795.2 | 1.95× faster |
| expm1 | 3 elements | 266.7 | 136.7 | 1.95× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,740.7 | 1,404.0 | 1.95× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,509.5 | 1,795.2 | 1.95× faster |
| arange: integer step | 10,000 elements | 2,017.0 | 1,031.7 | 1.95× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 91,233.3 | 46,666.7 | 1.95× faster |
| full | 1,024 elements | 670.7 | 343.0 | 1.96× faster |
| logical xor | 1,024 elements | 911.0 | 465.7 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,633.3 | 1,857.1 | 1.96× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 317.5 | 162.2 | 1.96× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,270.8 | 1,670.8 | 1.96× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,596.5 | 1,326.3 | 1.96× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.9 | 1,193.0 | 1.96× faster |
| count nonzero | 128 values, packed bool | 190.5 | 97.3 | 1.96× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 448.3 | 228.8 | 1.96× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,254.2 | 1,658.3 | 1.96× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,118.2 | 3,627.3 | 1.96× faster |
| random.randint | 1,024 elements | 8,029.0 | 4,090.8 | 1.96× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,387.5 | 2,233.3 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,337.0 | 52,584.3 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,327.3 | 1,183.6 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,326.2 | 1,182.8 | 1.97× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,336.5 | 1,696.0 | 1.97× faster |
| amax | 1,024 elements | 989.3 | 502.8 | 1.97× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.8 | 1,189.1 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.4 | 1,184.4 | 1.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,182.0 | 6,690.5 | 1.97× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 702.8 | 356.5 | 1.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,165.5 | 6,676.5 | 1.97× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,730.8 | 52,589.3 | 1.97× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,845.2 | 1,949.0 | 1.97× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,312.3 | 1,170.8 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,528.6 | 1,785.7 | 1.98× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 131,424.0 | 66,470.0 | 1.98× faster |
| arctan | 3 elements | 267.5 | 135.3 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,338.3 | 1,182.0 | 1.98× faster |
| arcsin | 3 elements | 269.3 | 136.0 | 1.98× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,266.7 | 1,650.0 | 1.98× faster |
| Array method: flatten | 3 elements | 162.1 | 81.9 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,633.3 | 1,833.3 | 1.98× faster |
| log | 3 elements | 265.7 | 134.0 | 1.98× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,366.7 | 2,200.0 | 1.98× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,088.0 | 3,066.0 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 766.5 | 385.5 | 1.99× faster |
| Arguments: unique equal nan | 512 elements | 7,775.0 | 3,910.0 | 1.99× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 247,920.0 | 124,560.0 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.8 | 153.0 | 1.99× faster |
| fabs | 3 elements | 261.3 | 131.0 | 1.99× faster |
| fmin | 3 elements | 291.8 | 146.2 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 787.0 | 394.5 | 1.99× faster |
| log2 | 3 elements | 266.5 | 133.5 | 2.00× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 131,506.0 | 65,834.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 311.0 | 155.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| exp | 3 elements | 261.5 | 130.5 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 522.5 | 260.7 | 2.00× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,391.7 | 1,691.7 | 2.00× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,420.8 | 2,204.2 | 2.01× faster |
| integer subtract | 1,024 elements, int64 | 459.8 | 228.8 | 2.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 5,300.2 | 2.01× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,383.3 | 1,683.3 | 2.01× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 577.0 | 287.0 | 2.01× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,329.2 | 1,158.5 | 2.01× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,483.3 | 2,229.2 | 2.01× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,416.7 | 2,195.8 | 2.01× faster |
| Array method: copy | 3 elements | 160.8 | 79.9 | 2.01× faster |
| arange: integer step | 576 elements | 437.2 | 217.2 | 2.01× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,633.3 | 2,300.0 | 2.01× faster |
| Contour: fill rows | 40 × 2, float64 | 427.5 | 212.0 | 2.02× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,387.5 | 1,679.2 | 2.02× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,068.0 | 3,007.5 | 2.02× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,010.0 | 500.0 | 2.02× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,760.8 | 11,761.0 | 2.02× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,525.0 | 2,237.5 | 2.02× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,995.5 | 7,905.2 | 2.02× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 462.5 | 228.5 | 2.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 620.5 | 306.5 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 766.7 | 378.6 | 2.03× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 208,218.2 | 102,802.0 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.6 | 283.6 | 2.03× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 203,872.0 | 100,574.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 964.3 | 475.5 | 2.03× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,181.8 | 6,990.9 | 2.03× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 422.0 | 208.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 642.2 | 316.5 | 2.03× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,496.9 | 736.9 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.4 | 1,135.9 | 2.03× faster |
| fmax | 3 elements | 292.2 | 143.7 | 2.03× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,516.7 | 2,220.8 | 2.03× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,154.5 | 6,954.5 | 2.04× faster |
| integer add | 1,024 elements, int64 | 464.1 | 228.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,316.4 | 1,137.1 | 2.04× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,566.7 | 2,237.5 | 2.04× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 246,880.0 | 120,960.0 | 2.04× faster |
| count nonzero | 1,024 elements | 571.0 | 279.5 | 2.04× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,879.0 | 2,387.0 | 2.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,292.5 | 1,610.0 | 2.05× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,410.5 | 2,156.0 | 2.05× faster |
| bitwise and | 1,024 elements | 467.3 | 228.4 | 2.05× faster |
| bitwise xor | 1,024 elements | 466.6 | 227.8 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,642.9 | 2,266.7 | 2.05× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,611.8 | 24,693.5 | 2.05× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 410.0 | 200.0 | 2.05× faster |
| unravel index | 3 elements | 497.0 | 242.2 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,661.9 | 2,271.4 | 2.05× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 157,896.0 | 76,878.0 | 2.05× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 207,492.0 | 101,002.0 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 942.0 | 458.5 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,657.1 | 2,266.7 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,492.3 | 726.2 | 2.06× faster |
| rint | 3 elements | 254.0 | 123.5 | 2.06× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 358.0 | 174.0 | 2.06× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,303.5 | 1,602.8 | 2.06× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 230.0 | 111.5 | 2.06× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,616.7 | 2,237.5 | 2.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 614.0 | 297.5 | 2.06× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,637.5 | 2,245.8 | 2.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,690.5 | 2,271.4 | 2.06× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,551.5 | 14,309.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,500.1 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,500.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 201.5 | 97.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,499.9 | 2.07× faster |
| arange: fractional step | 576 elements | 524.0 | 253.2 | 2.07× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 356.0 | 172.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 930.5 | 449.2 | 2.07× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 142,038.0 | 68,548.0 | 2.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,819.1 | 2,323.8 | 2.07× faster |
| multiply | 1,024 elements | 478.1 | 230.4 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,304.7 | 1,110.2 | 2.08× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,612.5 | 2,220.8 | 2.08× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 274.2 | 2.08× faster |
| Arguments: sort axis | 8 × 3, float64 | 755.0 | 363.5 | 2.08× faster |
| add | 1,024 elements | 478.7 | 230.3 | 2.08× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,764.5 | 14,319.5 | 2.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,017.2 | 970.3 | 2.08× faster |
| Array method: totuples | 3 × 3 float64 | 275.5 | 132.5 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,350.2 | 1,610.0 | 2.08× faster |
| bitwise or | 1,024 elements | 473.8 | 227.7 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,321.9 | 1,115.2 | 2.08× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 508.3 | 244.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,842.9 | 2,323.8 | 2.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,050.0 | 5,300.2 | 2.08× faster |
| Output reuse: concatenate | 8 × 3, float64 | 503.0 | 241.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,318.0 | 1,110.9 | 2.09× faster |
| ones | 1,024 elements | 706.5 | 338.4 | 2.09× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,749.1 | 1,315.8 | 2.09× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 372,067.5 | 177,871.0 | 2.09× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,640.0 | 1,740.0 | 2.09× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,612.5 | 2,204.2 | 2.09× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,804.3 | 24,732.3 | 2.09× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.1 | 5,250.0 | 2.10× faster |
| subtract | 1,024 elements | 483.6 | 230.6 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 955.0 | 455.2 | 2.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,382.5 | 1,611.5 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 241.7 | 115.0 | 2.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 214,130.0 | 101,825.0 | 2.10× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,941.5 | 62,116.0 | 2.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,809.5 | 2,280.9 | 2.11× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,795.9 | 850.5 | 2.11× faster |
| signbit | 3 elements | 260.5 | 123.2 | 2.11× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,763.2 | 1,307.0 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,555.4 | 735.4 | 2.12× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,325.5 | 62,084.7 | 2.12× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 161,032.0 | 76,082.0 | 2.12× faster |
| arange: descending float | 576 elements | 527.8 | 249.3 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,060.5 | 972.7 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,059.4 | 971.9 | 2.12× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,797.9 | 847.4 | 2.12× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,789.7 | 843.3 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.5 | 268.0 | 2.13× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,768,520.0 | 831,920.0 | 2.13× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,621.0 | 4,520.5 | 2.13× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,812.4 | 851.5 | 2.13× faster |
| logical and | 1,024 elements | 998.9 | 469.1 | 2.13× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,793.8 | 842.3 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,553.8 | 729.2 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,914.5 | 898.4 | 2.13× faster |
| trunc | 3 elements | 260.5 | 122.3 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 785.8 | 368.7 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,672.3 | 784.6 | 2.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,339.0 | 47,990.8 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.1 | 2.13× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,452.0 | 63,028.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,370.7 | 1,110.5 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,918.8 | 898.4 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,667.7 | 780.0 | 2.14× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,877.2 | 1,345.6 | 2.14× faster |
| logical or | 1,024 elements | 999.9 | 467.3 | 2.14× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,826.3 | 1,319.3 | 2.14× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,613.5 | 2,153.5 | 2.14× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,003,160.0 | 934,800.0 | 2.14× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,519.2 | 47,825.8 | 2.14× faster |
| hypot | 3 elements | 252.4 | 117.7 | 2.14× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,806.2 | 842.3 | 2.14× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,320.7 | 11,807.6 | 2.14× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,093.5 | 2,840.5 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.5 | 1,111.3 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,942.2 | 903.9 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 337.5 | 157.0 | 2.15× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,663.3 | 1,704.0 | 2.15× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 817.8 | 380.2 | 2.15× faster |
| array | 3 elements | 221.0 | 102.8 | 2.15× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,826.3 | 1,314.0 | 2.15× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,578.5 | 733.8 | 2.15× faster |
| remainder | 3 elements | 269.3 | 125.2 | 2.15× faster |
| degrees | 3 elements | 226.5 | 105.2 | 2.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,271.3 | 101,192.3 | 2.16× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 303,137.3 | 140,515.2 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,107.0 | 1,439.8 | 2.16× faster |
| shape | 3 elements | 167.2 | 77.5 | 2.16× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,052,900.0 | 1,876,780.0 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 262.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 341.4 | 157.8 | 2.16× faster |
| logical not | 1,024 elements | 658.1 | 304.2 | 2.16× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,922.8 | 1,350.9 | 2.16× faster |
| mod | 3 elements | 270.8 | 125.1 | 2.16× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,094.0 | 62,410.0 | 2.16× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.8 | 886.0 | 2.17× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,232.5 | 3,801.0 | 2.17× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,454.0 | 62,008.0 | 2.17× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 140,154.0 | 64,626.0 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 341.4 | 157.4 | 2.17× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,714.5 | 3,096.0 | 2.17× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,584.0 | 62,052.0 | 2.17× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,012.5 | 1,850.0 | 2.17× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,166.7 | 36,500.0 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,575.4 | 726.2 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 262.5 | 2.17× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,008.3 | 1,845.8 | 2.17× faster |
| shape | 1,024 elements | 166.7 | 76.8 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.5 | 1,154.7 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,500.4 | 1,149.6 | 2.17× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 134,546.0 | 61,840.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,156.2 | 1,450.0 | 2.18× faster |
| rad2deg | 3 elements | 229.5 | 105.4 | 2.18× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,917.5 | 880.5 | 2.18× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,029.2 | 1,850.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 933.2 | 428.1 | 2.18× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,800.0 | 2,200.0 | 2.18× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,738.0 | 61,726.0 | 2.18× faster |
| Output reuse: radians | 8 × 3, float64 | 215.3 | 98.5 | 2.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 214.7 | 98.2 | 2.19× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.4 | 218.4 | 2.19× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,062.5 | 1,858.3 | 2.19× faster |
| integer negative | 1,024 elements, int64 | 403.6 | 184.3 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,474.6 | 1,129.7 | 2.19× faster |
| radians | 3 elements | 230.6 | 105.3 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 520.0 | 2.19× faster |
| Contour: add row in-place | 31 × 3, float64 | 562.5 | 256.5 | 2.19× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,066.7 | 1,854.2 | 2.19× faster |
| isnan | 3 elements | 268.8 | 122.5 | 2.19× faster |
| Output reuse: take | 512 × 3, float64 | 3,414.2 | 1,555.7 | 2.19× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 141,444.0 | 64,426.0 | 2.20× faster |
| floor | 1,024 elements | 410.6 | 186.9 | 2.20× faster |
| deg2rad | 3 elements | 230.9 | 105.1 | 2.20× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,463.0 | 15,685.5 | 2.20× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,083,266.6 | 493,033.3 | 2.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,441.5 | 1,110.5 | 2.20× faster |
| isinf | 3 elements | 270.5 | 123.0 | 2.20× faster |
| Contour: add row in-place | 32 × 3, float64 | 557.5 | 253.5 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 262.9 | 119.6 | 2.20× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.5 | 218.5 | 2.20× faster |
| isscalar | 1,024 elements | 491.0 | 223.3 | 2.20× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,443.5 | 1,111.0 | 2.20× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 500.1 | 2.20× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 500.1 | 2.20× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.6 | 218.4 | 2.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,021,120.0 | 3,189,260.0 | 2.20× faster |
| result type | 3 elements | 142.4 | 64.7 | 2.20× faster |
| Output reuse: sign | 512 × 3, float64 | 947.5 | 430.3 | 2.20× faster |
| result type | 1,024 elements | 142.4 | 64.6 | 2.20× faster |
| full like | 1,024 elements | 808.0 | 366.7 | 2.20× faster |
| integer operator.add | 1,024 elements, int64 | 480.3 | 218.0 | 2.20× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,698.5 | 7,119.5 | 2.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,844.5 | 3,103.5 | 2.21× faster |
| Output reuse: copysign | 512 × 3, float64 | 901.5 | 408.7 | 2.21× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,095.8 | 1,854.2 | 2.21× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 342,280.0 | 154,920.0 | 2.21× faster |
| ceil | 1,024 elements | 411.5 | 186.2 | 2.21× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,108.3 | 1,858.3 | 2.21× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,091.7 | 1,850.0 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 243.4 | 2.21× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,354.6 | 6,036.4 | 2.21× faster |
| isscalar | 3 elements | 488.7 | 220.7 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.5 | 1,134.4 | 2.21× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,015.8 | 1,361.4 | 2.22× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 430.0 | 194.0 | 2.22× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,176.0 | 2,786.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.9 | 1,133.2 | 2.22× faster |
| floor divide | 3 elements | 274.4 | 123.7 | 2.22× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 159,422.0 | 71,808.0 | 2.22× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,022.8 | 1,361.4 | 2.22× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,061.0 | 2,278.2 | 2.22× faster |
| fromiter | 3 elements | 379.0 | 170.5 | 2.22× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,068.5 | 62,518.0 | 2.22× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,080,300.0 | 3,182,880.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 662.5 | 297.7 | 2.23× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 432.0 | 194.0 | 2.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| empty like | 1,024 elements | 230.0 | 103.3 | 2.23× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 93,900.0 | 42,133.3 | 2.23× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 85,000.0 | 38,133.4 | 2.23× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,568.0 | 703.2 | 2.23× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,848,660.0 | 828,960.0 | 2.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,145.5 | 5,890.9 | 2.23× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,071.2 | 62,316.7 | 2.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 226,231.3 | 101,304.2 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.6 | 246.1 | 2.23× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,893.0 | 7,115.5 | 2.23× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,114.8 | 135,087.7 | 2.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,036.4 | 5,827.3 | 2.24× faster |
| fmin.different | 3 elements | 268.8 | 120.0 | 2.24× faster |
| operator.xor | 1,024 elements | 489.1 | 218.3 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 246.5 | 2.24× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,800.0 | 35,600.0 | 2.24× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 252.3 | 2.24× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,287.5 | 10,812.5 | 2.25× faster |
| absolute | 1,024 elements | 411.6 | 183.2 | 2.25× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,566.7 | 33,633.3 | 2.25× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,925.0 | 3,082.0 | 2.25× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 899.9 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 899.9 | 400.0 | 2.25× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 270.0 | 120.0 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| nonzero | 3 elements | 378.0 | 168.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 900.1 | 400.0 | 2.25× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 86,500.0 | 38,433.4 | 2.25× faster |
| Output reuse: positive | 512 × 3, float64 | 745.0 | 331.0 | 2.25× faster |
| abs | 1,024 elements | 411.7 | 182.9 | 2.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,350.0 | 10,812.5 | 2.25× faster |
| integer mod | 3 elements, int64 | 263.8 | 117.0 | 2.25× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,059.2 | 913.2 | 2.25× faster |
| concatenate | 3 elements | 417.8 | 185.2 | 2.26× faster |
| integer remainder | 3 elements, int64 | 264.3 | 117.1 | 2.26× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,520.0 | 2,888.0 | 2.26× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,058.3 | 910.5 | 2.26× faster |
| tan | 3 elements | 234.2 | 103.5 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 693.0 | 306.3 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 249.2 | 2.26× faster |
| negative | 1,024 elements | 414.0 | 182.9 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 377.0 | 166.4 | 2.27× faster |
| Arguments: take clip | 512 × 3, float64 | 3,715.0 | 1,640.0 | 2.27× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.0 | 859.8 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 564.8 | 249.2 | 2.27× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 587.8 | 259.2 | 2.27× faster |
| bitwise invert | 1,024 elements | 415.7 | 183.3 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 496.0 | 218.7 | 2.27× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,250.0 | 2,756.0 | 2.27× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,227.3 | 5,827.3 | 2.27× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 78,666.6 | 34,633.3 | 2.27× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,284.0 | 1,886.0 | 2.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,066.7 | 37,000.0 | 2.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 84,166.7 | 37,033.3 | 2.27× faster |
| bitwise not | 1,024 elements | 416.2 | 183.1 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 334.7 | 147.2 | 2.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 400.0 | 2.27× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,029.0 | 3,089.0 | 2.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 69,534.5 | 30,541.0 | 2.28× faster |
| invert | 1,024 elements | 416.6 | 182.9 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 497.8 | 218.5 | 2.28× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 79,533.3 | 34,900.0 | 2.28× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.2 | 850.7 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,300.0 | 10,650.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 379.7 | 166.4 | 2.28× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,330.0 | 2,333.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,199.8 | 1,400.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 142,395.0 | 62,280.2 | 2.29× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,411.0 | 2,366.0 | 2.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,400.0 | 10,662.5 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 985.2 | 430.5 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 469.2 | 205.0 | 2.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,471.3 | 1,077.8 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 197.3 | 86.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.0 | 166.4 | 2.30× faster |
| Contour: add row in-place | 40 × 2, float64 | 577.5 | 251.5 | 2.30× faster |
| integer positive | 3 elements, int64 | 228.7 | 99.6 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,005.5 | 1,308.6 | 2.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,766.7 | 33,833.3 | 2.30× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,640.5 | 1,583.8 | 2.30× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,550.2 | 1,108.2 | 2.30× faster |
| subtract | 3 elements | 253.3 | 110.0 | 2.30× faster |
| Output reuse: assign float to bool | 576 elements | 318.5 | 138.3 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,009.4 | 1,305.5 | 2.31× faster |
| arccos | 3 elements | 238.5 | 103.4 | 2.31× faster |
| Output reuse: positive | 8 × 3, float64 | 206.5 | 89.5 | 2.31× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 272,522.0 | 118,066.0 | 2.31× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,489.0 | 1,078.3 | 2.31× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,623.0 | 1,569.0 | 2.31× faster |
| Contour: add row in-place | 48 × 2, float64 | 597.0 | 258.5 | 2.31× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 290.0 | 2.31× faster |
| integer maximum | 3 elements, int64 | 248.7 | 107.6 | 2.31× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 411,008.8 | 177,749.0 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.5 | 236.3 | 2.31× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 272,550.0 | 117,828.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,003.9 | 1,298.4 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.0 | 237.5 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 98,240.0 | 42,420.0 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,003.9 | 1,296.1 | 2.32× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 272,328.0 | 117,482.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 895.0 | 386.0 | 2.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 271,940.0 | 117,280.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,339.8 | 1,440.2 | 2.32× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 448.7 | 193.5 | 2.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 271,980.0 | 117,220.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,008.6 | 1,296.1 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.8 | 236.3 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 233.6 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 1,295.7 | 2.32× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,466.0 | 41,896.0 | 2.33× faster |
| concatenate | 1,024 elements | 880.0 | 378.3 | 2.33× faster |
| cos | 3 elements | 232.8 | 100.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 247.7 | 106.5 | 2.33× faster |
| Contour: add row in-place | 47 × 2, float64 | 598.0 | 257.0 | 2.33× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,900.0 | 10,266.7 | 2.33× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 466.0 | 200.0 | 2.33× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 466.0 | 200.0 | 2.33× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 102,816.0 | 44,126.0 | 2.33× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,838.7 | 1,647.3 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.1 | 230.5 | 2.33× faster |
| true divide | 3 elements | 247.3 | 106.1 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.1 | 300.1 | 2.33× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,403.0 | 2,316.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.1 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 683.6 | 293.0 | 2.33× faster |
| positive | 3 elements | 232.7 | 99.7 | 2.33× faster |
| in-place add | 1,024 elements | 700.1 | 299.9 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 685.9 | 293.8 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,397.7 | 1,454.7 | 2.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 77,633.3 | 33,233.3 | 2.34× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.6 | 235.2 | 2.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 240.6 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 678.5 | 289.8 | 2.34× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 272,302.0 | 116,280.0 | 2.34× faster |
| multiply | 3 elements | 249.5 | 106.5 | 2.34× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 445.5 | 190.0 | 2.34× faster |
| sin | 3 elements | 238.4 | 101.7 | 2.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 239,153.5 | 101,934.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,299.9 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 234.4 | 2.35× faster |
| Array method: prod | 3 elements | 439.5 | 187.3 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 200.7 | 85.5 | 2.35× faster |
| Output reuse: isfinite | 8 × 3, float64 | 205.5 | 87.5 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 650.0 | 276.6 | 2.35× faster |
| Contour: add row in-place | 36 × 2, float64 | 568.0 | 241.5 | 2.35× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,941.0 | 1,250.2 | 2.35× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 466.0 | 198.0 | 2.35× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,291.0 | 1,823.0 | 2.35× faster |
| add | 3 elements | 250.9 | 106.6 | 2.35× faster |
| divide | 3 elements | 247.7 | 105.1 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,385.2 | 1,436.7 | 2.36× faster |
| Output reuse: assign int to bool | 576 elements | 318.8 | 135.3 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 140.0 | 2.36× faster |
| Arguments: full array fill | 8 × 3, float64 | 453.8 | 192.5 | 2.36× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 732.5 | 310.7 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 656.3 | 277.7 | 2.36× faster |
| Output reuse: assign bool to bool | 576 elements | 323.3 | 136.7 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 720.7 | 304.7 | 2.37× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 287,604.0 | 121,588.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 983.2 | 415.6 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 227.3 | 2.37× faster |
| Output reuse: ceil | 8 × 3, float64 | 202.0 | 85.3 | 2.37× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,100.0 | 10,166.7 | 2.37× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,197.3 | 5,565.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 238.3 | 2.37× faster |
| positive | 1,024 elements | 631.3 | 266.1 | 2.37× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.3 | 129.0 | 2.37× faster |
| Output reuse: floor | 8 × 3, float64 | 203.0 | 85.5 | 2.37× faster |
| bool | scalar 3 | 182.2 | 76.7 | 2.37× faster |
| bool | scalar 1,024 | 182.2 | 76.7 | 2.37× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,227.5 | 5,569.5 | 2.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,242.8 | 523.3 | 2.38× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,330,783.3 | 11,922,083.3 | 2.38× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,080.0 | 874.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 702.7 | 295.3 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,811.3 | 1,601.6 | 2.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 847.5 | 356.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 688.3 | 289.1 | 2.38× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 290,818.0 | 122,108.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,445.3 | 1,446.1 | 2.38× faster |
| logical and | 3 elements | 254.2 | 106.7 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 1,299.9 | 2.38× faster |
| Output reuse: minimum | 512 × 3, float64 | 846.8 | 355.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,809.0 | 1,596.9 | 2.39× faster |
| Arguments: bincount minlength | 8 elements | 328.0 | 137.5 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 207.0 | 86.8 | 2.39× faster |
| logical xor | 3 elements | 248.7 | 104.1 | 2.39× faster |
| Output reuse: isnan | 8 × 3, float64 | 205.5 | 86.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 508.0 | 212.5 | 2.39× faster |
| integer subtract | 3 elements, int64 | 247.3 | 103.4 | 2.39× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 325,106.8 | 135,973.3 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 231.2 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 544.1 | 227.3 | 2.39× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 380.0 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 325,488.7 | 135,847.8 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 550.4 | 229.7 | 2.40× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,086.3 | 870.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 732.8 | 305.5 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 228.9 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| logical or | 3 elements | 253.7 | 105.8 | 2.40× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,777.5 | 1,574.3 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,250.0 | 2.40× faster |
| where(condition): 2d | 512 × 2 | 4,225.0 | 1,760.0 | 2.40× faster |
| reshape | 1,024 elements | 449.0 | 187.0 | 2.40× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 193,974.0 | 80,626.0 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 680.9 | 282.8 | 2.41× faster |
| Output reuse: sign | 8 × 3, float64 | 211.0 | 87.5 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,052.3 | 42,286.7 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 396.8 | 164.3 | 2.42× faster |
| sqrt | 3 elements | 225.0 | 93.1 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,232.0 | 2,165.7 | 2.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 209.0 | 86.5 | 2.42× faster |
| right shift | 3 elements | 249.9 | 103.4 | 2.42× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,587.0 | 1,070.0 | 2.42× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,158.2 | 42,217.7 | 2.42× faster |
| left shift | 3 elements | 251.2 | 103.6 | 2.42× faster |
| maximum | 3 elements | 258.8 | 106.7 | 2.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 672.3 | 277.3 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 541.0 | 223.0 | 2.43× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 288,180.0 | 118,800.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 515.5 | 212.5 | 2.43× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 108,794.0 | 44,824.0 | 2.43× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,103.5 | 42,040.5 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,699.9 | 699.9 | 2.43× faster |
| in-place mod | 1,024 elements | 1,700.1 | 699.9 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 729.3 | 300.0 | 2.43× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 651.8 | 267.8 | 2.43× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.2 | 1,041.8 | 2.44× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 451.7 | 185.3 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 718.8 | 294.5 | 2.44× faster |
| bitwise xor | 3 elements | 252.6 | 103.4 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 694.5 | 284.4 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 547.7 | 224.2 | 2.44× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,546.7 | 1,042.5 | 2.44× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,916.7 | 784.2 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 226.6 | 2.44× faster |
| bitwise and | 3 elements | 253.2 | 103.5 | 2.45× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 109,116.0 | 44,590.0 | 2.45× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.5 | 783.8 | 2.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,085.5 | 14,318.0 | 2.45× faster |
| minimum | 3 elements | 260.7 | 106.4 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 539.1 | 219.9 | 2.45× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 94,008.0 | 38,338.0 | 2.45× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,257.0 | 2,143.5 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 228.9 | 2.45× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 440.3 | 179.2 | 2.46× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,571.8 | 52,327.8 | 2.46× faster |
| reshape | 3 elements | 444.8 | 181.0 | 2.46× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,149.0 | 135,541.0 | 2.46× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,930.0 | 785.0 | 2.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 571.2 | 232.2 | 2.46× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 90,260.0 | 36,666.0 | 2.46× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,587.0 | 644.5 | 2.46× faster |
| bitwise or | 3 elements | 255.3 | 103.7 | 2.46× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 448.3 | 182.0 | 2.46× faster |
| Output reuse: invert | 8 × 3, int64 | 200.7 | 81.5 | 2.46× faster |
| arange | 1,024 elements | 456.5 | 185.2 | 2.46× faster |
| unique | 1,024 elements | 12,326.0 | 4,994.1 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 545.7 | 221.1 | 2.47× faster |
| Arguments: bincount weights | 8 elements | 347.5 | 140.8 | 2.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,393.5 | 14,333.5 | 2.47× faster |
| Output reuse: add | 512 × 3, float64 | 573.5 | 232.3 | 2.47× faster |
| vecdot | 1,024 elements | 897.8 | 363.5 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 229.3 | 2.47× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,662.0 | 2,694.0 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 722.7 | 292.2 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,332.3 | 942.5 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 704.3 | 284.4 | 2.48× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 179,496.0 | 72,386.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 1,250.0 | 2.48× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,219.8 | 135,491.2 | 2.48× faster |
| ones like | 1,024 elements | 929.3 | 374.3 | 2.48× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,320.0 | 2,142.5 | 2.48× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 90,306.0 | 36,362.0 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 730.5 | 293.7 | 2.49× faster |
| integer negative | 3 elements, int64 | 226.8 | 91.1 | 2.49× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,608.5 | 646.0 | 2.49× faster |
| operator.floordiv | 3 elements | 277.8 | 111.5 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,212.0 | 4,098.5 | 2.49× faster |
| Array method: sum | 1,024 elements | 577.2 | 231.6 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 725.8 | 291.0 | 2.49× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 117,618.0 | 47,134.0 | 2.50× faster |
| integer add | 3 elements, int64 | 258.8 | 103.7 | 2.50× faster |
| divmod | 3 elements | 590.5 | 236.5 | 2.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,927.0 | 771.5 | 2.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,813.5 | 9,132.5 | 2.50× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,533.0 | 19,817.0 | 2.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| in-place multiply | 3 elements | 500.1 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.1 | 200.0 | 2.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 575.5 | 230.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 547.7 | 218.7 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 2,948.5 | 1,177.6 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 682.8 | 272.7 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,797.7 | 1,515.6 | 2.51× faster |
| integer operator.negative | 1,024 elements, int64 | 450.1 | 179.6 | 2.51× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,110.0 | 1,640.0 | 2.51× faster |
| Output reuse: negative | 8 × 3, float64 | 204.3 | 81.5 | 2.51× faster |
| integer multiply | 3 elements, int64 | 259.6 | 103.6 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 717.2 | 285.9 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,294.3 | 40,768.7 | 2.51× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 502.0 | 200.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 653.1 | 260.2 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 724.2 | 288.3 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,029.2 | 40,597.8 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,357.0 | 1,335.5 | 2.51× faster |
| transpose | 1 × 3 | 283.5 | 112.7 | 2.51× faster |
| transpose | 16 × 64 | 283.0 | 112.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 733.2 | 291.4 | 2.52× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,295.0 | 40,636.8 | 2.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,127.3 | 4,809.1 | 2.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,136.4 | 4,809.1 | 2.52× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,223.2 | 40,505.5 | 2.52× faster |
| floor | 3 elements | 232.5 | 92.1 | 2.52× faster |
| Output reuse: fabs | 8 × 3, float64 | 228.5 | 90.5 | 2.52× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,266.7 | 29,400.0 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 712.5 | 282.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 206.0 | 81.5 | 2.53× faster |
| ceil | 3 elements | 232.8 | 92.1 | 2.53× faster |
| invert | 3 elements | 230.1 | 91.0 | 2.53× faster |
| sign | 3 elements | 234.5 | 92.7 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.0 | 767.7 | 2.53× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,765.0 | 1,881.5 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,142.5 | 40,707.8 | 2.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.5 | 764.2 | 2.53× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,211.2 | 40,729.0 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 694.9 | 274.2 | 2.53× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,327.3 | 4,863.6 | 2.53× faster |
| integer absolute | 3 elements, int64 | 229.1 | 90.3 | 2.54× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,318.2 | 4,854.6 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 217.2 | 2.54× faster |
| logical not | 3 elements | 233.8 | 92.1 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 688.3 | 271.1 | 2.54× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 363,639.5 | 143,217.0 | 2.54× faster |
| bitwise not | 3 elements | 230.9 | 90.9 | 2.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,169.0 | 2,034.8 | 2.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,200.0 | 29,200.0 | 2.54× faster |
| bitwise invert | 3 elements | 230.7 | 90.8 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 704.3 | 277.0 | 2.54× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,599.9 | 29,333.3 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 692.6 | 272.3 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,366.7 | 29,233.4 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 721.5 | 283.6 | 2.54× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 178.9 | 70.3 | 2.54× faster |
| integer abs | 3 elements, int64 | 231.3 | 90.9 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 548.8 | 215.6 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,150.0 | 31,860.0 | 2.55× faster |
| integer divmod | 3 elements, int64 | 549.6 | 215.7 | 2.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,566.7 | 29,266.7 | 2.55× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,941.0 | 761.5 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 545.7 | 214.1 | 2.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,633.3 | 29,266.7 | 2.55× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,431.0 | 2,518.5 | 2.55× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,761.0 | 1,863.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,299.9 | 899.9 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,299.9 | 899.9 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 458.5 | 179.3 | 2.56× faster |
| Arguments: argsort axis | 8 × 3, float64 | 887.8 | 346.5 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.7 | 1,152.3 | 2.56× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,745.0 | 3,410.0 | 2.56× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,472.5 | 2,519.5 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 719.1 | 279.7 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,967.6 | 1,153.9 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 685.2 | 266.4 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 591.4 | 229.7 | 2.57× faster |
| operator.divmod | 3 elements | 589.2 | 228.6 | 2.58× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,374.5 | 2,472.2 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 735.5 | 285.2 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,949.5 | 755.5 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 600.8 | 232.8 | 2.58× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,896.7 | 734.8 | 2.58× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 216,000.0 | 83,640.0 | 2.58× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,661.4 | 1,029.8 | 2.58× faster |
| Contour: readonly view | 1,000 × 2, float64 | 194.0 | 75.0 | 2.59× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,147.0 | 2,374.5 | 2.59× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 316,110.0 | 122,094.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 712.1 | 275.0 | 2.59× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,089.0 | 67,587.3 | 2.59× faster |
| atleast 1d | 3 elements | 225.5 | 87.0 | 2.59× faster |
| atleast 1d | 1,024 elements | 225.5 | 87.0 | 2.59× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.7 | 748.7 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.5 | 232.8 | 2.59× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 446.0 | 172.0 | 2.59× faster |
| Contour: readonly view | 100 × 2, float64 | 194.5 | 75.0 | 2.59× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,607.7 | 67,698.7 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,019.9 | 778.5 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,002.7 | 771.9 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 354.3 | 136.5 | 2.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,490.9 | 4,809.1 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,372.3 | 1,298.0 | 2.60× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,518.2 | 4,818.2 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.1 | 232.0 | 2.60× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 182.8 | 70.3 | 2.60× faster |
| absolute | 3 elements | 235.3 | 90.5 | 2.60× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,913.0 | 191,080.8 | 2.60× faster |
| 3D vector absolute value | pre-existing rows | 234.9 | 90.3 | 2.60× faster |
| integer operator.remainder | 3 elements, int64 | 280.5 | 107.7 | 2.60× faster |
| negative | 3 elements | 235.7 | 90.5 | 2.61× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,700.0 | 4,872.7 | 2.61× faster |
| Contour: readonly view | 12 × 2, float64 | 195.5 | 75.0 | 2.61× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,663.6 | 4,854.5 | 2.61× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 187.5 | 71.9 | 2.61× faster |
| abs | 3 elements | 235.9 | 90.4 | 2.61× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 319,456.8 | 122,429.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 900.1 | 2.61× faster |
| arange: float dtype | 576 elements | 469.5 | 179.7 | 2.61× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 449,964.0 | 172,238.0 | 2.61× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,153.2 | 16,895.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.4 | 232.4 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,478.5 | 1,329.7 | 2.62× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,400.0 | 16,948.7 | 2.62× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,367.7 | 8,538.3 | 2.62× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 316,658.0 | 120,872.0 | 2.62× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 320,697.7 | 122,326.7 | 2.62× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,693.0 | 1,026.3 | 2.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,435.0 | 1,690.0 | 2.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,277.5 | 2,011.0 | 2.62× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,362.5 | 900.0 | 2.63× faster |
| 2D vector absolute value | pre-existing rows | 234.5 | 89.3 | 2.63× faster |
| Contour: readonly view | 36 × 2, float64 | 197.0 | 75.0 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 736.7 | 280.5 | 2.63× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,946.2 | 740.3 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,978.1 | 1,132.4 | 2.63× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,433.8 | 4,343.5 | 2.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,767.5 | 7,125.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 703.9 | 267.2 | 2.63× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,845.4 | 5,254.5 | 2.63× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,835.5 | 7,143.0 | 2.64× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,790.9 | 5,227.3 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 703.9 | 266.8 | 2.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,982.0 | 1,130.0 | 2.64× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,493.3 | 8,515.5 | 2.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,078.5 | 1,542.5 | 2.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,661.5 | 628.2 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 698.4 | 264.1 | 2.64× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.5 | 732.3 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.4 | 1,123.0 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,242.0 | 10,279.7 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 785.2 | 296.1 | 2.65× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 190.6 | 71.9 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 779.3 | 293.0 | 2.66× faster |
| array equal | 1,024 elements | 1,321.7 | 496.7 | 2.66× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,952.0 | 733.5 | 2.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,349.3 | 507.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,931.3 | 725.4 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 800.0 | 299.9 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 299.9 | 2.67× faster |
| in-place left shift | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 518.0 | 194.0 | 2.67× faster |
| copy | 1,024 elements | 503.5 | 188.5 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,457.8 | 1,293.4 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.4 | 1,128.5 | 2.67× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 97,900.0 | 36,580.0 | 2.68× faster |
| integer equal | 3 elements, int64 | 248.6 | 92.7 | 2.68× faster |
| 3D vector component-wise division | pre-existing rows | 256.5 | 95.6 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,934.0 | 720.3 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,928.5 | 718.0 | 2.69× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,922.0 | 1,832.0 | 2.69× faster |
| integer less | 3 elements, int64 | 251.3 | 93.5 | 2.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.1 | 70.3 | 2.69× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,404.8 | 1,638.1 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,981.6 | 736.7 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,000.8 | 743.8 | 2.69× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 760.0 | 282.5 | 2.69× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 760.0 | 282.5 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 780.9 | 290.2 | 2.69× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,570.0 | 2,070.0 | 2.69× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,390.5 | 1,628.6 | 2.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,390.5 | 1,628.6 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 695.3 | 257.8 | 2.70× faster |
| integer not equal | 3 elements, int64 | 252.9 | 93.7 | 2.70× faster |
| Output reuse: right shift | 512 × 3, int64 | 613.3 | 227.3 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,141.4 | 1,163.7 | 2.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,409.5 | 1,633.3 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,017.2 | 746.9 | 2.70× faster |
| bincount | 3 elements | 281.7 | 104.2 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,941.8 | 718.4 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 594.5 | 219.9 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 741.4 | 274.2 | 2.70× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 17,561.3 | 6,495.0 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 589.5 | 218.0 | 2.70× faster |
| Arguments: searchsorted right | 8 elements | 616.8 | 228.0 | 2.71× faster |
| integer less equal | 3 elements, int64 | 252.3 | 93.2 | 2.71× faster |
| 3D vector subtraction | pre-existing rows | 260.6 | 96.3 | 2.71× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 461,780.2 | 170,545.3 | 2.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 241,840.0 | 89,280.0 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 585.5 | 215.6 | 2.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 615.3 | 226.5 | 2.72× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 771.5 | 284.0 | 2.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.2 | 96.5 | 2.72× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 563.8 | 207.5 | 2.72× faster |
| intp | scalar 3 | 199.8 | 73.5 | 2.72× faster |
| integer greater | 3 elements, int64 | 254.9 | 93.8 | 2.72× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 781.5 | 287.5 | 2.72× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,002.5 | 1,472.0 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 656.6 | 241.4 | 2.72× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,009.0 | 1,473.0 | 2.72× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 185,266.7 | 68,066.7 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 591.4 | 217.2 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,144.5 | 1,154.7 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 776.6 | 285.2 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,943.4 | 713.3 | 2.72× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 193.8 | 71.1 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 735.2 | 269.5 | 2.73× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,967.5 | 1,820.5 | 2.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 617.0 | 226.0 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.4 | 201.6 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 203.1 | 2.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.0 | 95.6 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 94.1 | 2.73× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,621.2 | 121,754.8 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 658.6 | 241.0 | 2.73× faster |
| not equal | 3 elements | 257.2 | 94.1 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 779.7 | 285.2 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 656.6 | 239.8 | 2.74× faster |
| greater | 3 elements | 257.9 | 94.1 | 2.74× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,854.5 | 4,327.3 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.5 | 202.0 | 2.74× faster |
| less equal | 3 elements | 257.4 | 93.9 | 2.74× faster |
| intp | scalar 1,024 | 201.5 | 73.5 | 2.74× faster |
| less | 3 elements | 256.5 | 93.6 | 2.74× faster |
| 3D vector addition | pre-existing rows | 262.5 | 95.7 | 2.74× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,622.8 | 956.1 | 2.74× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,633.3 | 959.7 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 456.6 | 166.4 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 201.6 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 201.6 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 457.0 | 166.4 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,499.9 | 2,000.0 | 2.75× faster |
| frombuffer.offset | 3 elements | 346.5 | 126.0 | 2.75× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 858.7 | 312.3 | 2.75× faster |
| in-place mod | 3 elements | 550.1 | 200.0 | 2.75× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,271.5 | 462.0 | 2.75× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,365.2 | 496.0 | 2.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,170,880.0 | 425,320.0 | 2.75× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,018.2 | 4,363.6 | 2.75× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 11,918.2 | 4,327.3 | 2.75× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,045.5 | 4,372.7 | 2.75× faster |
| 2D vector addition | pre-existing rows | 261.6 | 94.9 | 2.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 2,560.0 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 296.5 | 107.5 | 2.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 624.2 | 226.3 | 2.76× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 768.5 | 278.5 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.0 | 200.0 | 2.76× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 11,945.5 | 4,327.3 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 350.7 | 127.0 | 2.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.2 | 238.3 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 604.3 | 218.7 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 710.2 | 257.0 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.7 | 203.1 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.7 | 239.8 | 2.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.7 | 239.1 | 2.77× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,182,520.0 | 426,880.0 | 2.77× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,667.5 | 4,572.5 | 2.77× faster |
| where | 3 elements | 494.4 | 178.4 | 2.77× faster |
| 2D vector component-wise division | pre-existing rows | 262.2 | 94.6 | 2.77× faster |
| Array method: astype | 1,024 elements | 631.5 | 227.7 | 2.77× faster |
| 2D vector subtraction | pre-existing rows | 264.3 | 95.3 | 2.77× faster |
| equal | 3 elements | 260.2 | 93.7 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,499.9 | 899.9 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 899.9 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.1 | 899.9 | 2.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 429.8 | 154.7 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.5 | 199.2 | 2.78× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 98,933.4 | 35,600.0 | 2.78× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,127.3 | 4,363.6 | 2.78× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,072.7 | 745.5 | 2.78× faster |
| int64 | scalar 1,024 | 203.8 | 73.2 | 2.78× faster |
| greater equal | 3 elements | 258.6 | 93.0 | 2.78× faster |
| int64 | scalar 3 | 203.3 | 73.0 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 198.0 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 634.0 | 227.3 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 464.1 | 166.4 | 2.79× faster |
| interp.unordered | 1,024 elements | 41,950.8 | 15,023.3 | 2.79× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,254.6 | 4,745.4 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 194.9 | 2.79× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,708.0 | 4,545.2 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,172.7 | 4,709.1 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 196.9 | 2.80× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 658.3 | 235.3 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 640.6 | 228.9 | 2.80× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 172,966.6 | 61,800.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.6 | 232.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 786.7 | 280.9 | 2.80× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,804.5 | 3,856.7 | 2.80× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,952.5 | 1,410.2 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 817.6 | 291.4 | 2.81× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,838.0 | 655.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.5 | 232.8 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 541.8 | 193.0 | 2.81× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,227.3 | 4,709.1 | 2.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,284.0 | 457.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,235.2 | 795.3 | 2.81× faster |
| diagonal | 1 × 3 | 457.5 | 162.8 | 2.81× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 212,260.0 | 75,480.0 | 2.81× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 755.5 | 268.5 | 2.81× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,671.9 | 949.1 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 635.9 | 225.8 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.7 | 196.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.1 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.1 | 1,099.9 | 2.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 271,740.0 | 96,360.0 | 2.82× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,070.3 | 379.5 | 2.82× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 123,777,750.0 | 43,872,450.0 | 2.82× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,837.0 | 651.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,473.2 | 521.5 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 196.9 | 2.83× faster |
| integer operator.subtract | 3 elements, int64 | 260.2 | 92.1 | 2.83× faster |
| operator.right shift | 3 elements | 263.3 | 93.1 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.9 | 232.0 | 2.83× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,464.0 | 103,810.0 | 2.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,931.0 | 103,929.3 | 2.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,340.0 | 96,280.0 | 2.83× faster |
| Contour: column slice add | 40 × 2, float64 | 570.0 | 201.5 | 2.83× faster |
| arange | 3 elements | 269.9 | 95.4 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 630.5 | 222.7 | 2.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,606.2 | 920.3 | 2.83× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,763.6 | 1,681.8 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 832.0 | 293.8 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 645.3 | 227.7 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 552.3 | 194.9 | 2.83× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 295,883.2 | 104,305.0 | 2.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,609.0 | 919.5 | 2.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 239,680.0 | 84,440.0 | 2.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.7 | 93.2 | 2.84× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 100,800.0 | 35,466.6 | 2.84× faster |
| fliplr | 1,024 elements | 266.5 | 93.8 | 2.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,659.6 | 935.1 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.5 | 226.6 | 2.84× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,480.0 | 74,660.0 | 2.85× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 96,160.0 | 33,780.0 | 2.85× faster |
| logical and: int64 / float scalar first | 576 elements | 1,058.3 | 371.8 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 193.7 | 2.85× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,831.7 | 1,697.2 | 2.85× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 296,806.8 | 104,116.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 832.0 | 291.4 | 2.86× faster |
| operator.left shift | 3 elements | 263.8 | 92.4 | 2.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,656.1 | 929.8 | 2.86× faster |
| integer operator.add | 3 elements, int64 | 264.7 | 92.6 | 2.86× faster |
| squeeze | 1 × 3 | 258.7 | 90.5 | 2.86× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,160.0 | 83,640.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.5 | 470.7 | 2.86× faster |
| fliplr | 3 elements | 267.5 | 93.5 | 2.86× faster |
| diagonal | 32 × 32 | 464.2 | 162.2 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,329.2 | 464.5 | 2.86× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,450,766.7 | 506,900.0 | 2.86× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,900.0 | 74,380.0 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 552.3 | 193.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.2 | 93.2 | 2.87× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,834.0 | 639.0 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,547.7 | 887.5 | 2.87× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,923.7 | 1,714.2 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,424.2 | 843.7 | 2.87× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,500.0 | 84,040.0 | 2.87× faster |
| dot | 1,024 elements | 815.5 | 283.7 | 2.87× faster |
| Array method: readonly_view | 3 elements | 195.5 | 68.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.9 | 885.2 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 191.4 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 191.4 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 552.0 | 191.8 | 2.88× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,482.5 | 17,191.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,194.9 | 760.9 | 2.88× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,693.0 | 933.3 | 2.89× faster |
| array equiv | 1,024 elements | 1,480.5 | 512.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 553.5 | 191.4 | 2.89× faster |
| sort | 3 elements, non-monotonic | 581.0 | 200.8 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 189.1 | 2.89× faster |
| atleast 2d | 3 elements | 385.7 | 133.2 | 2.89× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 646.9 | 223.4 | 2.90× faster |
| sign | 1,024 elements | 943.9 | 325.9 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 683.2 | 235.5 | 2.90× faster |
| atleast 2d | 1,024 elements | 388.0 | 133.8 | 2.90× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 991.3 | 341.2 | 2.90× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,848.5 | 636.0 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 658.6 | 226.6 | 2.91× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 419,580.0 | 144,320.0 | 2.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,034,880.0 | 355,800.0 | 2.91× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,903.5 | 998.2 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 634.0 | 218.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,450.8 | 842.6 | 2.91× faster |
| Array method: readonly_view | 1,024 elements | 195.0 | 67.0 | 2.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 92,866.7 | 31,900.0 | 2.91× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,927.3 | 1,690.9 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,630.0 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.7 | 882.8 | 2.91× faster |
| Contour: assign row | 40 × 2, float64 | 189.5 | 65.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 191.4 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 963.3 | 329.7 | 2.92× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 120,721.3 | 41,309.0 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,989.7 | 1,706.7 | 2.92× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,695.0 | 579.2 | 2.93× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,938.8 | 1,687.0 | 2.93× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,677.5 | 573.0 | 2.93× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,922.8 | 998.2 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 188.3 | 2.93× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 412,333.4 | 140,733.3 | 2.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,971.5 | 4,085.7 | 2.93× faster |
| Output reuse: argmin | 8 × 3, float64 | 608.8 | 207.8 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 641.4 | 218.7 | 2.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 11,985.7 | 4,085.7 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,045.3 | 696.9 | 2.93× faster |
| Arguments: repeat counts | 8 × 3, float64 | 563.7 | 192.0 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,000.0 | 4,085.7 | 2.94× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,000.0 | 4,085.7 | 2.94× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,686.0 | 574.0 | 2.94× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 783,100.0 | 266,533.3 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 968.8 | 329.7 | 2.94× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,404.0 | 1,838.5 | 2.94× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 785,366.6 | 267,133.3 | 2.94× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,274.7 | 41,246.5 | 2.94× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 289,540.0 | 98,420.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,218.0 | 753.9 | 2.94× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,679.0 | 570.2 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,483.6 | 843.0 | 2.95× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,043.0 | 354.0 | 2.95× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,840.8 | 1,641.5 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,976.9 | 1,009.2 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,978.5 | 1,009.2 | 2.95× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 772,733.3 | 261,833.3 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,830.0 | 620.0 | 2.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 830.5 | 281.3 | 2.95× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,878.0 | 636.0 | 2.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 826.2 | 279.7 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 275.7 | 93.2 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,758.2 | 594.5 | 2.96× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,875.0 | 634.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.9 | 751.2 | 2.96× faster |
| squared distance | 1,024 elements | 1,359.0 | 459.2 | 2.96× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,091.5 | 1,382.3 | 2.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 105,500.0 | 35,633.3 | 2.96× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,700.8 | 574.3 | 2.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,847.2 | 1,636.3 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,223.4 | 750.4 | 2.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 615.7 | 207.8 | 2.96× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 834.0 | 281.2 | 2.97× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,970.8 | 1,001.5 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.1 | 747.7 | 2.97× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,356.0 | 1,467.5 | 2.97× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 386.0 | 130.0 | 2.97× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,578.0 | 2,552.0 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,223.0 | 748.4 | 2.97× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 413,000.0 | 139,000.0 | 2.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,871.4 | 2,647.6 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 219.1 | 2.97× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 386.8 | 130.0 | 2.98× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,600.0 | 31,100.0 | 2.98× faster |
| Contour: bound column add | 40 × 2, float64 | 339.5 | 114.0 | 2.98× faster |
| around.decimals | 3 elements | 1,575.2 | 528.8 | 2.98× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,140.0 | 1,053.8 | 2.98× faster |
| round.decimals | 3 elements | 1,584.5 | 530.8 | 2.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,876.2 | 2,638.1 | 2.99× faster |
| mod | 1,024 elements | 7,518.7 | 2,518.0 | 2.99× faster |
| remainder | 1,024 elements | 7,523.5 | 2,515.8 | 2.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,976.9 | 995.4 | 2.99× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,037.8 | 1,684.2 | 2.99× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,627.7 | 4,555.5 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 647.7 | 216.4 | 2.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,928.6 | 2,647.6 | 2.99× faster |
| random.rand | 3 elements | 406.0 | 135.5 | 3.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,038.5 | 1,013.8 | 3.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,149.2 | 1,050.8 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 900.1 | 3.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,928.6 | 2,642.9 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,175.0 | 725.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 899.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.1 | 899.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.1 | 699.9 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,569.9 | 856.3 | 3.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,149.2 | 1,049.2 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,641.4 | 4,542.6 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 204.7 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.8 | 202.3 | 3.00× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 787,399.9 | 261,966.6 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,562.9 | 4,511.3 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 689.8 | 229.3 | 3.01× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,683.2 | 1,556.3 | 3.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,152.3 | 1,046.2 | 3.01× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,024.6 | 1,003.1 | 3.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 157,820.3 | 52,333.3 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,166.6 | 10,333.3 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,000.0 | 2,652.4 | 3.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,746.5 | 122,179.5 | 3.02× faster |
| diag | 32 elements | 948.7 | 314.2 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.9 | 202.3 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 201.6 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,981.0 | 2,642.9 | 3.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,114.3 | 2,685.7 | 3.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,133.3 | 10,300.0 | 3.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,161.9 | 2,700.0 | 3.02× faster |
| inner | 1,024 elements | 945.8 | 312.8 | 3.02× faster |
| logical and: int64 / float scalar | 576 elements | 1,062.2 | 351.3 | 3.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,381.5 | 11,695.5 | 3.03× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,399.5 | 11,698.0 | 3.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,030.8 | 1,001.5 | 3.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,038.5 | 1,003.1 | 3.03× faster |
| floor divide | 1,024 elements | 7,513.4 | 2,479.4 | 3.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,914.0 | 2,280.5 | 3.03× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,066.7 | 30,033.4 | 3.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,033.3 | 10,233.3 | 3.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,590.0 | 5,140.0 | 3.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,132.7 | 1,690.7 | 3.04× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 92,700.0 | 30,533.3 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,060.0 | 1,007.7 | 3.04× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 99,833.3 | 32,866.7 | 3.04× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 686.3 | 225.8 | 3.04× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,067.8 | 351.3 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.1 | 202.0 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,575.0 | 6,437.5 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,055.4 | 1,004.6 | 3.04× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,404.7 | 4,736.3 | 3.04× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 797,966.7 | 262,366.7 | 3.04× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 597.8 | 196.5 | 3.04× faster |
| trace | 1 × 3 | 705.7 | 232.0 | 3.04× faster |
| trace | 32 × 32 | 704.2 | 231.5 | 3.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,066.7 | 10,200.0 | 3.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,315.0 | 760.0 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,882.0 | 617.7 | 3.05× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 424,400.0 | 139,266.6 | 3.05× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,457.1 | 4,085.7 | 3.05× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,287.5 | 750.0 | 3.05× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 966.0 | 316.5 | 3.05× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,428.6 | 4,071.4 | 3.05× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,911.0 | 626.0 | 3.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,066.7 | 29,800.0 | 3.06× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,837.5 | 8,125.0 | 3.06× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,650.0 | 6,425.0 | 3.06× faster |
| operator.xor | 3 elements | 285.8 | 93.4 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,200.0 | 29,766.6 | 3.06× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,064.6 | 1,000.0 | 3.06× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,966.6 | 30,333.3 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,831.6 | 4,511.7 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.6 | 200.8 | 3.07× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,700.0 | 6,425.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.1 | 750.1 | 3.07× faster |
| Arguments: eye dtype | 512 × 3, int64 | 920.0 | 300.0 | 3.07× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,650.0 | 8,037.5 | 3.07× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 430,000.0 | 140,166.7 | 3.07× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,927.0 | 628.0 | 3.07× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 804,560.0 | 262,140.0 | 3.07× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,628.6 | 4,114.3 | 3.07× faster |
| vecdot | 3 elements | 452.0 | 147.2 | 3.07× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,837.5 | 6,462.5 | 3.07× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,500.0 | 4,071.4 | 3.07× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,912.5 | 8,112.5 | 3.07× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 754.3 | 245.5 | 3.07× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,450.0 | 3,400.0 | 3.07× faster |
| Output reuse: clip | 512 × 3, float64 | 2,233.7 | 726.5 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,800.0 | 29,833.3 | 3.08× faster |
| integer operator.positive | 3 elements, int64 | 267.3 | 86.9 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,835.9 | 4,494.5 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,675.0 | 8,012.5 | 3.08× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,100.0 | 1,006.0 | 3.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,072.3 | 996.9 | 3.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 98,200.0 | 31,860.0 | 3.08× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 758.2 | 246.0 | 3.08× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 971.0 | 315.0 | 3.08× faster |
| 2D vector cross product | pre-existing rows | 297.3 | 96.4 | 3.08× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,566.6 | 10,233.3 | 3.08× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,428.6 | 4,028.6 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,762.5 | 4,460.2 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 682.4 | 221.1 | 3.09× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 56,716.7 | 18,366.7 | 3.09× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,442.9 | 4,028.6 | 3.09× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 978.0 | 316.5 | 3.09× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,233.3 | 29,833.4 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 606.2 | 196.1 | 3.09× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,905.0 | 616.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 688.3 | 222.5 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,697.5 | 13,472.0 | 3.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,555.0 | 13,419.5 | 3.10× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,614.3 | 4,071.4 | 3.10× faster |
| Output reuse: any | 512 × 3, float64 | 4,309.8 | 1,389.7 | 3.10× faster |
| 3D vector unary plus | pre-existing rows | 269.2 | 86.8 | 3.10× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,505.0 | 1,130.0 | 3.10× faster |
| integer operator.negative | 3 elements, int64 | 269.5 | 86.9 | 3.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,833.0 | 1,557.0 | 3.10× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 83,933.4 | 27,033.3 | 3.10× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,466.7 | 10,133.3 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 194.9 | 3.11× faster |
| integer operator.absolute | 3 elements, int64 | 269.6 | 86.7 | 3.11× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 317,113.0 | 101,972.7 | 3.11× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 193,172.8 | 62,105.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 900.1 | 3.11× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 56,833.3 | 18,250.0 | 3.11× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 966.0 | 309.5 | 3.12× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,099.5 | 2,274.0 | 3.12× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 962.0 | 308.0 | 3.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 589.8 | 188.7 | 3.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,666.7 | 10,133.3 | 3.13× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,673.5 | 1,814.5 | 3.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,642.9 | 4,042.9 | 3.13× faster |
| integer operator.less | 3 elements, int64 | 270.6 | 86.5 | 3.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,017.2 | 325.0 | 3.13× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 984.5 | 314.5 | 3.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 92,266.7 | 29,466.7 | 3.13× faster |
| integer operator.invert | 3 elements, int64 | 270.8 | 86.5 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 602.0 | 192.2 | 3.13× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,933.0 | 617.0 | 3.13× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 234,440.0 | 74,820.0 | 3.13× faster |
| copy | 3 elements | 313.5 | 100.0 | 3.14× faster |
| searchsorted | 3 elements | 601.2 | 191.8 | 3.14× faster |
| flip | 3 elements | 346.8 | 110.5 | 3.14× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 54,816.7 | 17,466.7 | 3.14× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,537.5 | 6,225.0 | 3.14× faster |
| integer operator.equal | 3 elements, int64 | 264.8 | 84.4 | 3.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,275.7 | 18,236.3 | 3.14× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,115,720.0 | 355,020.0 | 3.14× faster |
| 2D vector unary plus | pre-existing rows | 267.6 | 85.1 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,610.0 | 830.0 | 3.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,033.4 | 29,266.7 | 3.14× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,666.7 | 10,066.7 | 3.15× faster |
| Contour: multiply row | 32 × 3, float64 | 617.0 | 196.0 | 3.15× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,933.0 | 614.0 | 3.15× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,120.0 | 10,200.0 | 3.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,800.0 | 6,287.5 | 3.15× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,592,600.0 | 505,666.6 | 3.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,257.7 | 399.2 | 3.15× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,612.5 | 6,225.0 | 3.15× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,727.0 | 865.2 | 3.15× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,067.0 | 1,607.3 | 3.15× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,518.0 | 9,679.5 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,323.4 | 4,542.6 | 3.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,300.1 | 3,899.9 | 3.15× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,737.5 | 5,938.5 | 3.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,466.7 | 9,966.6 | 3.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,554.0 | 9,670.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 605.1 | 191.4 | 3.16× faster |
| Contour: multiply row | 31 × 3, float64 | 616.5 | 195.0 | 3.16× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,092.0 | 978.0 | 3.16× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,687.5 | 6,225.0 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,318.4 | 4,524.2 | 3.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,783.5 | 5,933.5 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.3 | 217.2 | 3.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 3,800.0 | 3.17× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,326.3 | 63,487.8 | 3.17× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,309,760.0 | 1,043,380.0 | 3.17× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 57,000.0 | 17,966.6 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,669.5 | 841.4 | 3.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 605.0 | 3.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,633.4 | 9,966.6 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,159.0 | 680.1 | 3.17× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,908.8 | 1,546.3 | 3.17× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,647.5 | 2,093.5 | 3.18× faster |
| 2D vector negation | pre-existing rows | 272.3 | 85.7 | 3.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 205.9 | 3.18× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.1 | 3,400.0 | 3.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,157.3 | 4,456.3 | 3.18× faster |
| flip | 1,024 elements | 349.5 | 110.0 | 3.18× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,610,700.0 | 506,733.4 | 3.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 92,300.0 | 29,033.4 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 608.6 | 191.4 | 3.18× faster |
| integer operator.greater | 3 elements, int64 | 272.6 | 85.7 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,466.7 | 9,866.7 | 3.19× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 57,533.4 | 18,033.4 | 3.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,268.4 | 4,470.3 | 3.19× faster |
| squared length | 1,024 elements | 851.2 | 266.6 | 3.19× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,348.7 | 63,049.8 | 3.19× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,315,560.0 | 1,038,200.0 | 3.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,098.0 | 970.0 | 3.19× faster |
| 3D vector negation | pre-existing rows | 274.3 | 85.9 | 3.19× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 57,500.0 | 18,000.1 | 3.19× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,415.8 | 101,851.5 | 3.20× faster |
| integer operator.less equal | 3 elements, int64 | 269.2 | 84.2 | 3.20× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,953.0 | 611.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 249.9 | 3.20× faster |
| Array protocol: iter | 1,024 int64 elements | 18,220.0 | 5,690.3 | 3.20× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,918.0 | 599.0 | 3.20× faster |
| column stack | 1,024 elements | 2,219.0 | 692.5 | 3.20× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,576.0 | 1,428.0 | 3.20× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,911.7 | 1,532.0 | 3.21× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,307,560.0 | 1,031,080.0 | 3.21× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,747.6 | 2,414.3 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 189.8 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,566.6 | 9,833.3 | 3.21× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,790.5 | 2,423.8 | 3.21× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,582,400.0 | 492,300.0 | 3.21× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 100,680.0 | 31,320.0 | 3.21× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,592.0 | 1,428.0 | 3.22× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 107,933.3 | 33,533.3 | 3.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,900.0 | 17,666.6 | 3.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,560.0 | 5,760.3 | 3.22× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 294,189.2 | 91,283.0 | 3.22× faster |
| Contour: multiply row | 36 × 2, float64 | 619.0 | 192.0 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,413.0 | 748.3 | 3.22× faster |
| integer operator.not equal | 3 elements, int64 | 272.1 | 84.4 | 3.23× faster |
| Contour: multiply row | 47 × 2, float64 | 653.5 | 202.5 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.1 | 4,600.0 | 3.23× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,149.1 | 975.4 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,099.9 | 649.9 | 3.23× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,140.8 | 353.0 | 3.23× faster |
| Contour: multiply row | 40 × 2, float64 | 633.5 | 196.0 | 3.23× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 43,612.5 | 13,487.5 | 3.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,823.8 | 2,419.0 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 203.1 | 3.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,225.5 | 1,614.7 | 3.24× faster |
| Contour: multiply row | 48 × 2, float64 | 650.5 | 201.0 | 3.24× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,966.7 | 17,600.0 | 3.24× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,966.7 | 17,600.0 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 3,800.0 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.1 | 3,800.0 | 3.24× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 56,766.7 | 17,516.7 | 3.24× faster |
| integer operator.greater equal | 3 elements, int64 | 274.4 | 84.7 | 3.24× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,939.0 | 598.0 | 3.24× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,140.0 | 351.5 | 3.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 297,608.0 | 91,706.8 | 3.25× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 865,833.4 | 266,800.0 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,233.3 | 17,633.4 | 3.25× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 107,166.7 | 32,999.9 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,600.1 | 17,733.3 | 3.25× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 56,883.3 | 17,500.0 | 3.25× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 312,478.8 | 96,127.2 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.7 | 200.8 | 3.25× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,004.8 | 2,461.9 | 3.25× faster |
| normalize | 1,024 elements | 1,899.2 | 583.9 | 3.25× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,606,300.0 | 493,733.3 | 3.25× faster |
| Arguments: reshape copy | 8 × 3, float64 | 681.0 | 209.3 | 3.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,666.7 | 1,433.3 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.1 | 201.2 | 3.26× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 328,812.7 | 100,892.0 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 202.7 | 3.26× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,828.6 | 2,400.0 | 3.26× faster |
| logical and: int64 / int scalar | 576 elements | 1,124.8 | 344.8 | 3.26× faster |
| unique: return counts | 512 elements | 7,245.0 | 2,220.0 | 3.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 680.0 | 3.26× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,866.7 | 2,409.5 | 3.26× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 296,890.5 | 90,856.0 | 3.27× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,356,000.0 | 1,026,920.0 | 3.27× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,204.2 | 1,591.5 | 3.27× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,152.6 | 963.2 | 3.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,010.3 | 308.0 | 3.28× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,457.0 | 748.5 | 3.28× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,054.4 | 929.8 | 3.28× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,300.1 | 700.1 | 3.29× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 93,920.0 | 28,580.0 | 3.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,516.5 | 461.0 | 3.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 199.2 | 3.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,881.0 | 2,395.2 | 3.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 405.3 | 123.0 | 3.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,033.3 | 2,438.1 | 3.29× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,246.0 | 4,930.0 | 3.30× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 862,400.0 | 261,533.4 | 3.30× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,258.0 | 4,930.0 | 3.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,776.2 | 1,447.6 | 3.30× faster |
| Arguments: take wrap | 8 × 3, float64 | 711.5 | 215.5 | 3.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,157.0 | 6,704.5 | 3.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,273.3 | 4,620.5 | 3.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 335.7 | 101.5 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,177.8 | 959.3 | 3.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,163.6 | 3,972.7 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,073.5 | 927.2 | 3.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,808.8 | 847.4 | 3.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,076.5 | 927.3 | 3.32× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,045.6 | 917.5 | 3.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,178.0 | 956.8 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| matmul | 1,024 elements | 906.3 | 272.7 | 3.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,536.0 | 96,684.3 | 3.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 335.2 | 100.7 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,314.5 | 1,596.9 | 3.33× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,230.0 | 670.0 | 3.33× faster |
| logical and: int64 / int scalar first | 576 elements | 1,126.8 | 338.5 | 3.33× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,866.7 | 1,461.9 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,318.4 | 1,597.3 | 3.33× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,691.7 | 1,108.3 | 3.33× faster |
| Output reuse: add | 8 × 3, float64 | 334.7 | 100.5 | 3.33× faster |
| in-place bitwise and | 3 elements | 500.1 | 150.1 | 3.33× faster |
| Output reuse: divide | 8 × 3, float64 | 330.0 | 99.0 | 3.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 270.0 | 3.33× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,267.0 | 680.0 | 3.33× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,049.1 | 914.0 | 3.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,821.0 | 845.6 | 3.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 317,556.0 | 95,131.2 | 3.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 320,573.8 | 96,035.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,249.7 | 1,272.6 | 3.34× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,723.8 | 1,414.3 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,150.8 | 643.7 | 3.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 341.0 | 102.0 | 3.34× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,679.5 | 502.3 | 3.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 340.2 | 101.7 | 3.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 689.8 | 206.2 | 3.34× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 61,366.7 | 18,333.4 | 3.35× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,685.5 | 503.5 | 3.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,819.3 | 842.1 | 3.35× faster |
| Array method: sum | 3 elements | 374.1 | 111.7 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 194.9 | 3.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 685.9 | 204.7 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,525.0 | 5,825.0 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,575.0 | 5,837.5 | 3.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 345.5 | 103.0 | 3.35× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,690.0 | 1,100.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,146.9 | 639.5 | 3.36× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,931.5 | 95,853.8 | 3.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 341.3 | 101.5 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,164.5 | 643.8 | 3.36× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 305,083.2 | 90,699.2 | 3.36× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,675.0 | 7,037.5 | 3.36× faster |
| interp | 3 elements | 629.7 | 187.0 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,156.3 | 640.2 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 193.0 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,762.5 | 5,862.5 | 3.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,637.5 | 5,825.0 | 3.37× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,085.2 | 618.5 | 3.37× faster |
| Array method: min | 3 elements | 376.5 | 111.5 | 3.38× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,405.0 | 3,970.0 | 3.38× faster |
| Array method: max | 3 elements | 378.1 | 112.0 | 3.38× faster |
| interp.unordered | 3 elements | 630.7 | 186.7 | 3.38× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,105.3 | 919.3 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,618.4 | 4,030.9 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,151.6 | 636.7 | 3.38× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,663.5 | 6,706.0 | 3.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,852.6 | 843.9 | 3.38× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,778.0 | 1,116.8 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,625.0 | 5,800.0 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,500.0 | 5,762.5 | 3.38× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,229.3 | 658.8 | 3.38× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,980.7 | 880.7 | 3.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,810.5 | 96,544.0 | 3.39× faster |
| operator.matmul | 1,024 elements | 930.7 | 274.8 | 3.39× faster |
| Output reuse: all | 512 × 3, float64 | 4,596.3 | 1,356.5 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 646.1 | 190.6 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,575.0 | 5,775.0 | 3.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 339.0 | 100.0 | 3.39× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 705.3 | 208.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,762.5 | 5,825.0 | 3.39× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,992.5 | 587.2 | 3.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,627.7 | 4,016.0 | 3.39× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 652.7 | 192.2 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 647.7 | 190.6 | 3.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,480.0 | 30,160.0 | 3.40× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,740.0 | 1,100.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 191.4 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,750.0 | 3,750.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 699.2 | 205.5 | 3.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 549.8 | 161.5 | 3.40× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,784.5 | 5,809.5 | 3.41× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,473.3 | 4,837.0 | 3.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 452.3 | 132.8 | 3.41× faster |
| nanmax | 1,024 elements, finite/NaN | 1,752.5 | 514.5 | 3.41× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,794.5 | 5,807.5 | 3.41× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 96,400.0 | 28,280.0 | 3.41× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,802.0 | 528.5 | 3.41× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.3 | 77.5 | 3.41× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,028.1 | 887.7 | 3.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,213.3 | 96,460.7 | 3.41× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 98,400.0 | 28,760.0 | 3.42× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,067,200.0 | 603,400.0 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,681.6 | 3,993.4 | 3.43× faster |
| nanmin | 1,024 elements, finite/NaN | 1,765.0 | 515.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,399.9 | 700.1 | 3.43× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.1 | 3.43× faster |
| diag | 3 elements | 728.5 | 212.5 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,399.9 | 700.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,975.0 | 6,987.5 | 3.43× faster |
| clip | 1,024 elements | 1,938.6 | 564.9 | 3.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 719.9 | 209.8 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 3,699.9 | 3.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 450.8 | 131.3 | 3.43× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 30,227.3 | 8,800.0 | 3.43× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,142.2 | 623.2 | 3.44× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 23,975.0 | 6,975.0 | 3.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 131.2 | 3.44× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,997.3 | 59,000.5 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,130.0 | 58,746.2 | 3.44× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,028.1 | 878.9 | 3.45× faster |
| Output reuse: remainder | 8 × 3, float64 | 554.7 | 161.0 | 3.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,473.0 | 3,619.7 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,314.0 | 960.3 | 3.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 131.3 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,664.1 | 3,957.0 | 3.45× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,000.0 | 6,950.0 | 3.45× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,935.5 | 1,429.0 | 3.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,400.0 | 3.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,975.0 | 1,150.0 | 3.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,199.0 | 925.2 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,695.2 | 1,357.1 | 3.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,612.5 | 6,825.0 | 3.46× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,812.0 | 96,356.8 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 725.4 | 209.4 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,310.7 | 955.5 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,300.1 | 3.46× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,300.0 | 10,180.0 | 3.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,098.0 | 893.3 | 3.47× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,096.5 | 892.7 | 3.47× faster |
| Output reuse: take | 8 × 3, float64 | 995.7 | 287.0 | 3.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 450.0 | 129.7 | 3.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,582.7 | 455.0 | 3.48× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 30,390.9 | 8,727.3 | 3.48× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 822.0 | 236.0 | 3.48× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,540.0 | 1,590.0 | 3.48× faster |
| rollaxis | 1 × 3 | 510.2 | 146.2 | 3.49× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 361,073.5 | 103,474.8 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 57,033.3 | 16,333.3 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,496.0 | 3,576.8 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 453.1 | 129.7 | 3.49× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,798.0 | 1,086.2 | 3.50× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 92,240.0 | 26,380.0 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,000.0 | 16,300.0 | 3.50× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,825.0 | 6,812.5 | 3.50× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,590.0 | 740.0 | 3.50× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,033.3 | 866.7 | 3.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,499.9 | 3.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,890.6 | 3,968.4 | 3.50× faster |
| in-place subtract | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,000.0 | 16,266.7 | 3.50× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,817.5 | 1,943.0 | 3.51× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,927.0 | 8,242.0 | 3.51× faster |
| rollaxis | 16 × 64 | 515.5 | 146.8 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 57,066.6 | 16,233.3 | 3.52× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,240.0 | 1,490.0 | 3.52× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 826.5 | 235.0 | 3.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,776.2 | 1,357.1 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,966.6 | 16,166.7 | 3.52× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,765.5 | 1,068.5 | 3.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,919.0 | 1,395.2 | 3.53× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,512.5 | 6,950.0 | 3.53× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 809.5 | 229.5 | 3.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,594.3 | 1,019.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,966.7 | 16,133.4 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,100.0 | 16,166.7 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,299.9 | 1,499.9 | 3.53× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 813.0 | 230.0 | 3.53× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,338.6 | 661.4 | 3.54× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,323.5 | 939.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.3 | 144.0 | 3.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,944.5 | 3,932.8 | 3.55× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,196.8 | 901.3 | 3.55× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 796.5 | 224.5 | 3.55× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 813.0 | 229.0 | 3.55× faster |
| eye | 32 × 32 | 994.2 | 280.0 | 3.55× faster |
| Arguments: full like array fill | 8 × 3, float64 | 582.5 | 164.0 | 3.55× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,175.0 | 6,800.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,600.0 | 16,200.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.7 | 147.0 | 3.56× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,458.3 | 690.0 | 3.56× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,231.6 | 626.3 | 3.56× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,280,060.0 | 919,980.0 | 3.57× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,164.0 | 886.7 | 3.57× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,955.0 | 828.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.7 | 143.6 | 3.57× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,828.6 | 1,352.4 | 3.57× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,170.8 | 887.8 | 3.57× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,400.0 | 6,825.0 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,603.5 | 1,007.0 | 3.58× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,425.0 | 6,825.0 | 3.58× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,319.3 | 647.4 | 3.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,264.5 | 1,746.0 | 3.59× faster |
| linalg.norm | 1,024 elements | 1,227.1 | 341.6 | 3.59× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,362.3 | 31,256.8 | 3.59× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,320.5 | 923.2 | 3.60× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,884.2 | 2,748.3 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,161.7 | 878.9 | 3.60× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,791.8 | 1,053.0 | 3.60× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,247.5 | 1,732.5 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 532.4 | 147.6 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 528.0 | 146.3 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,877.0 | 2,735.3 | 3.61× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,644.3 | 31,192.5 | 3.61× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.7 | 145.4 | 3.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,309.0 | 3,952.7 | 3.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,285.2 | 3,940.6 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,259.8 | 622.7 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.5 | 144.6 | 3.63× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,045.5 | 1,938.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,454.7 | 674.6 | 3.64× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,077.2 | 296.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.0 | 151.3 | 3.64× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,020.0 | 280.0 | 3.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,006.0 | 4,940.8 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 368,708.5 | 101,127.0 | 3.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,700.0 | 3.65× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,315,720.0 | 634,700.0 | 3.65× faster |
| distance | 1,024 elements | 1,827.0 | 499.6 | 3.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,440.0 | 940.0 | 3.66× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,310.2 | 631.0 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,792.3 | 1,308.7 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 371,485.0 | 101,347.5 | 3.67× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,562.5 | 32,597.0 | 3.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,111.0 | 1,938.5 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,160.2 | 860.9 | 3.67× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,858.5 | 4,040.0 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 545.0 | 148.0 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.0 | 147.8 | 3.69× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 191,620.0 | 51,880.0 | 3.69× faster |
| Arguments: interp boundaries | 8 elements | 980.7 | 265.5 | 3.69× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,098.2 | 566.7 | 3.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,943.1 | 793.8 | 3.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,444.5 | 1,738.0 | 3.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,649.2 | 1,253.7 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 558.9 | 150.6 | 3.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,477.5 | 1,743.5 | 3.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,961.5 | 796.9 | 3.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,025.8 | 544.9 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.5 | 148.9 | 3.72× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,370.0 | 4,930.0 | 3.73× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,489.5 | 32,334.5 | 3.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,943.1 | 789.2 | 3.73× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,856.5 | 2,374.0 | 3.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,500.1 | 3.73× faster |
| flatnonzero | 3 elements | 712.5 | 190.7 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,430.0 | 918.0 | 3.74× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,308.7 | 885.5 | 3.74× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,177.0 | 848.5 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 548.5 | 146.5 | 3.74× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,073.7 | 820.3 | 3.75× faster |
| array equal | 3 elements | 928.5 | 247.8 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,909.1 | 509.1 | 3.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,422.0 | 911.8 | 3.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,130.4 | 301.0 | 3.76× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,215,480.0 | 856,140.0 | 3.76× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,604.5 | 1,758.0 | 3.76× faster |
| Array protocol: iter | 3 int64 elements | 381.1 | 101.4 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,829.3 | 752.3 | 3.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,578.9 | 3,876.2 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,176.5 | 844.2 | 3.76× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 999,798.5 | 265,654.0 | 3.76× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,499.5 | 50,070.5 | 3.76× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,516.5 | 50,071.0 | 3.76× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,200.7 | 850.0 | 3.77× faster |
| isneginf | 1,024 elements | 1,270.3 | 337.3 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 553.8 | 147.0 | 3.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,082.2 | 818.0 | 3.77× faster |
| argsort | 3 elements, non-monotonic | 750.3 | 199.0 | 3.77× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,090.9 | 554.5 | 3.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,418.5 | 906.2 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,838.7 | 752.3 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,834.0 | 750.8 | 3.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,950.8 | 781.5 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 697.7 | 184.8 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 658.2 | 174.2 | 3.78× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 191,200.0 | 50,600.0 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,831.2 | 749.2 | 3.78× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,179.0 | 49,974.3 | 3.79× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,758.0 | 49,853.0 | 3.79× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,678.5 | 971.0 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,832.4 | 747.7 | 3.79× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,140.5 | 1,884.0 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,839.1 | 748.8 | 3.79× faster |
| Array method: any | 3 elements | 724.3 | 191.0 | 3.79× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,170.0 | 2,680.0 | 3.79× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,079.5 | 811.5 | 3.79× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,333,540.0 | 877,820.0 | 3.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,482.0 | 916.4 | 3.80× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,161.5 | 831.5 | 3.80× faster |
| Output reuse: sum | 512 × 3, float64 | 4,102.7 | 1,079.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 575.0 | 151.2 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 5,002.7 | 1,315.2 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.7 | 108.8 | 3.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,494.0 | 52,400.7 | 3.81× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,180.5 | 835.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,452.5 | 906.0 | 3.81× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,175.0 | 2,670.0 | 3.81× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 540.5 | 141.8 | 3.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,015.0 | 52,438.8 | 3.81× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,328.1 | 608.8 | 3.82× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,135.0 | 1,863.5 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.1 | 109.6 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 575.7 | 150.1 | 3.83× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,684.0 | 960.5 | 3.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,081.2 | 803.3 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 701.6 | 182.8 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.0 | 109.4 | 3.84× faster |
| ix | 1,024 elements | 1,432.1 | 372.5 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,089.8 | 803.8 | 3.84× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,177.3 | 825.8 | 3.85× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,332,980.0 | 866,120.0 | 3.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,390.0 | 52,066.5 | 3.85× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,804.5 | 988.2 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 419.2 | 108.9 | 3.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,696.8 | 52,106.8 | 3.85× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,803.0 | 986.8 | 3.85× faster |
| Arguments: interp period | 512 elements | 10,830.0 | 2,810.0 | 3.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,084.0 | 799.0 | 3.86× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,154.4 | 557.9 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.0 | 107.2 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,180.5 | 823.2 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,034.4 | 526.6 | 3.86× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,300.0 | 49,440.0 | 3.87× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,725.0 | 962.0 | 3.87× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,098.0 | 541.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,794.5 | 30,911.7 | 3.88× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,799.0 | 979.5 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.8 | 107.7 | 3.88× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,056.8 | 75,538.8 | 3.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,175.0 | 818.3 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 600.8 | 154.7 | 3.88× faster |
| ptp | 3 elements | 1,381.7 | 355.8 | 3.88× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,972.5 | 507.5 | 3.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,085.0 | 4,137.0 | 3.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,999.5 | 1,285.0 | 3.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,085.2 | 535.9 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 608.2 | 156.3 | 3.89× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,516.7 | 389.6 | 3.89× faster |
| 3D vector addition | existing row, tuple as left operand | 441.6 | 113.4 | 3.89× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,862.0 | 478.0 | 3.90× faster |
| broadcast arrays | 3 elements | 824.5 | 211.5 | 3.90× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,015.8 | 517.0 | 3.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,788.5 | 971.0 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,018.0 | 517.2 | 3.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.4 | 1,511.7 | 3.90× faster |
| broadcast arrays | 1,024 elements | 823.2 | 210.8 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 604.3 | 154.7 | 3.91× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,781.5 | 967.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,100.1 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.2 | 107.5 | 3.91× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 293,095.7 | 74,902.3 | 3.91× faster |
| Output reuse: amin | 512 × 3, float64 | 9,285.3 | 2,371.7 | 3.91× faster |
| inner | 3 elements | 514.0 | 131.2 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 436.0 | 111.3 | 3.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,398,740.0 | 356,600.0 | 3.92× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,861.0 | 474.0 | 3.93× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,856.0 | 472.0 | 3.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.1 | 112.6 | 3.94× faster |
| Output reuse: amax | 512 × 3, float64 | 9,266.0 | 2,353.5 | 3.94× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,735.5 | 30,405.0 | 3.94× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,749.0 | 30,401.7 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,699.9 | 1,700.0 | 3.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,952.2 | 1,256.0 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.0 | 113.3 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 422.6 | 107.1 | 3.95× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,867.5 | 1,232.2 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,087.5 | 528.1 | 3.95× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,887.0 | 477.0 | 3.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,084.5 | 274.0 | 3.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,087.5 | 779.7 | 3.96× faster |
| coplanar: integer points | 10,000 elements | 66,576.7 | 16,809.7 | 3.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,116.2 | 30,561.3 | 3.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,370.5 | 598.0 | 3.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.5 | 396.0 | 3.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.6 | 112.8 | 3.97× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,066.5 | 520.5 | 3.97× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,107.5 | 782.2 | 3.97× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,882.0 | 473.0 | 3.98× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,887.0 | 474.0 | 3.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,183.3 | 799.3 | 3.98× faster |
| Output reuse: less | 8 × 3, float64 | 343.2 | 86.0 | 3.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 5,035.5 | 1,261.2 | 3.99× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,004.5 | 502.0 | 3.99× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,181.5 | 796.2 | 4.00× faster |
| ix | 3 elements | 1,427.9 | 357.2 | 4.00× faster |
| in-place floor divide | 3 elements | 600.0 | 150.1 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.9 | 111.5 | 4.00× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,929.0 | 1,232.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 615.6 | 153.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| diff | 1,024 elements | 1,545.0 | 386.2 | 4.00× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,687.5 | 420.8 | 4.01× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,788.7 | 30,117.5 | 4.01× faster |
| Array protocol: repr | 1,024 int64 elements | 15,698.0 | 3,912.5 | 4.01× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,902.0 | 474.0 | 4.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,590.6 | 893.7 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 560.0 | 4.02× faster |
| Output reuse: less equal | 8 × 3, float64 | 345.8 | 86.0 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.0 | 111.1 | 4.02× faster |
| Output reuse: greater equal | 8 × 3, float64 | 346.0 | 86.0 | 4.02× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,993.8 | 30,071.0 | 4.02× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,897.0 | 471.0 | 4.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,098.0 | 44,204.0 | 4.03× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 610.9 | 151.6 | 4.03× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,570.2 | 389.5 | 4.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,086.0 | 765.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 447.4 | 110.8 | 4.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 2,699.9 | 4.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 347.2 | 86.0 | 4.04× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 302,793.0 | 74,902.0 | 4.04× faster |
| vstack | 1,024 elements | 1,872.0 | 463.0 | 4.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,983.7 | 1,232.5 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,121.2 | 44,049.0 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 606.6 | 150.0 | 4.04× faster |
| Output reuse: greater | 8 × 3, float64 | 347.0 | 85.8 | 4.05× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,190.2 | 788.3 | 4.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,636,160.0 | 404,120.0 | 4.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 613.7 | 151.6 | 4.05× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,102.8 | 1,259.8 | 4.05× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,471.8 | 44,054.3 | 4.05× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,178.0 | 784.2 | 4.05× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,100.2 | 43,943.5 | 4.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 396.2 | 97.8 | 4.05× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,187,760.0 | 292,960.0 | 4.05× faster |
| Output reuse: equal | 8 × 3, float64 | 347.8 | 85.8 | 4.06× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 2,005,433.4 | 494,400.0 | 4.06× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 602.3 | 148.4 | 4.06× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,115.0 | 767.3 | 4.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 293,987.8 | 72,399.2 | 4.06× faster |
| Output reuse: mean | 512 × 3, float64 | 5,165.3 | 1,271.5 | 4.06× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,412.5 | 5,762.5 | 4.06× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,185.5 | 783.8 | 4.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 491.8 | 4.07× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 188,400.0 | 46,320.0 | 4.07× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,102.3 | 762.5 | 4.07× faster |
| repeat | 3 elements | 590.7 | 145.0 | 4.07× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,100.8 | 761.0 | 4.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 611.3 | 150.0 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 668.7 | 164.1 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 602.0 | 147.7 | 4.08× faster |
| Arguments: eye dtype | 8 × 3, int64 | 712.7 | 174.7 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 570.0 | 4.08× faster |
| eye | 2 × 2 | 692.5 | 169.7 | 4.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,132.0 | 45,866.5 | 4.08× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,695.5 | 1,641.0 | 4.08× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,102.7 | 760.3 | 4.08× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,140.0 | 769.2 | 4.08× faster |
| Arguments: ones like shape | 8 × 3, float64 | 806.2 | 197.5 | 4.08× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,274.3 | 556.7 | 4.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 465.0 | 4.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,687.2 | 45,930.0 | 4.09× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,678.5 | 410.7 | 4.09× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,704.2 | 416.7 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 1,100.1 | 4.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,811.8 | 45,903.0 | 4.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 397.0 | 97.0 | 4.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,299.2 | 45,682.2 | 4.10× faster |
| argmax | 3 elements | 670.8 | 163.5 | 4.10× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,681.5 | 409.7 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,613.2 | 880.3 | 4.10× faster |
| nonzero | 1,024 elements | 2,945.5 | 717.5 | 4.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,232.3 | 786.5 | 4.11× faster |
| Arguments: full dtype | 8 × 3, int64 | 616.5 | 150.0 | 4.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,077.7 | 505.5 | 4.11× faster |
| argmin | 3 elements | 672.5 | 163.5 | 4.11× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,864.5 | 43,465.0 | 4.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 401.2 | 97.5 | 4.12× faster |
| Arguments: diag offset | 512 × 3, float64 | 700.0 | 170.0 | 4.12× faster |
| array equiv | 3 elements | 1,070.0 | 259.5 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 676.6 | 164.1 | 4.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 298,218.0 | 72,291.8 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,285.0 | 14,600.2 | 4.13× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,036,660.0 | 734,840.0 | 4.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.7 | 486.3 | 4.14× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,899.9 | 700.1 | 4.14× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,492.7 | 43,313.5 | 4.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,152.3 | 760.0 | 4.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 406.7 | 98.0 | 4.15× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,319.5 | 43,150.7 | 4.16× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,672.8 | 882.5 | 4.16× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 292,095.0 | 70,169.5 | 4.16× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 408,720.0 | 98,180.0 | 4.16× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 726.5 | 174.5 | 4.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,804.0 | 673.5 | 4.16× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,600.0 | 46,000.0 | 4.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,249.9 | 2,700.1 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,027.0 | 485.9 | 4.17× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,468.3 | 42,992.2 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,082.8 | 498.8 | 4.18× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 189,080.0 | 45,220.0 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 840.2 | 200.8 | 4.18× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,080.3 | 497.0 | 4.19× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,060.0 | 730.8 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 781.0 | 186.5 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 861.7 | 205.5 | 4.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 205.0 | 4.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.5 | 189.5 | 4.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 500.1 | 4.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,099.9 | 500.1 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,093.0 | 498.4 | 4.20× faster |
| Arguments: diag offset | 8 × 3, float64 | 683.5 | 162.8 | 4.20× faster |
| cumsum | 1,024 elements | 4,257.0 | 1,013.3 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 1,982.8 | 471.9 | 4.20× faster |
| take | 3 elements | 603.0 | 143.5 | 4.20× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,589.7 | 854.3 | 4.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,026.2 | 720.0 | 4.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 2,699.9 | 4.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,463.2 | 348.0 | 4.20× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,700.0 | 404.2 | 4.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 296,087.7 | 70,376.8 | 4.21× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,997.0 | 473.7 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,608.7 | 856.0 | 4.22× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,619.2 | 858.2 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 407.0 | 96.5 | 4.22× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,687.5 | 400.0 | 4.22× faster |
| Output reuse: round | 8 × 3, float64 | 598.2 | 141.8 | 4.22× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,967.7 | 703.1 | 4.22× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 441.2 | 104.5 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 844.5 | 200.0 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 866.4 | 205.1 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,621.0 | 856.7 | 4.23× faster |
| Array method: all | 1,024 elements | 1,142.5 | 270.1 | 4.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,999.9 | 2,600.0 | 4.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 869.5 | 205.5 | 4.23× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 296,883.7 | 70,051.7 | 4.24× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 439.8 | 103.7 | 4.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,737.0 | 4,184.0 | 4.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.0 | 870.0 | 4.24× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,523.5 | 830.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 849.2 | 200.0 | 4.25× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,890.0 | 445.0 | 4.25× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 849.9 | 200.0 | 4.25× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 849.9 | 200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.2 | 1,200.0 | 4.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 824.8 | 194.0 | 4.25× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,903,300.0 | 447,620.0 | 4.25× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,026.2 | 710.8 | 4.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,150.1 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,285.9 | 770.3 | 4.27× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,555,260.0 | 832,560.0 | 4.27× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,700.0 | 44,780.0 | 4.28× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,518.5 | 1,755.0 | 4.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,078.5 | 718.5 | 4.28× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,056.5 | 478.7 | 4.30× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,020.0 | 470.0 | 4.30× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,205.8 | 512.3 | 4.31× faster |
| unique: return index | 512 elements | 13,180.0 | 3,060.0 | 4.31× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,244.5 | 521.0 | 4.31× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,922.0 | 446.0 | 4.31× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,148.5 | 266.0 | 4.32× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 250.0 | 4.32× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 191,480.0 | 44,300.0 | 4.32× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,903.0 | 440.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.1 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 299.9 | 4.34× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,985.5 | 458.0 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.1 | 299.9 | 4.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,055.4 | 704.6 | 4.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,330.5 | 306.8 | 4.34× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,471.7 | 569.5 | 4.34× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 644,300.0 | 148,320.0 | 4.34× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 305,633.3 | 70,300.0 | 4.35× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,215.5 | 509.2 | 4.35× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,036.0 | 4,370.5 | 4.36× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,863,860.0 | 886,140.0 | 4.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,925.0 | 441.0 | 4.37× faster |
| hstack | 1,024 elements | 1,509.0 | 345.6 | 4.37× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,679.5 | 25,568.7 | 4.37× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,949.0 | 446.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,499.9 | 800.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 1,200.0 | 4.37× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,939.0 | 442.0 | 4.39× faster |
| Arguments: ones dtype | 8 × 3, int64 | 590.5 | 134.5 | 4.39× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,921.0 | 437.0 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 683.6 | 155.5 | 4.40× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,371.7 | 538.7 | 4.40× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,919.0 | 435.7 | 4.40× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,038.7 | 917.0 | 4.40× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,934.0 | 439.0 | 4.41× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,952.0 | 443.0 | 4.41× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,383.8 | 1,219.7 | 4.41× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,947.0 | 441.0 | 4.41× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,957.0 | 443.0 | 4.42× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,081.8 | 25,348.3 | 4.42× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,933.0 | 437.0 | 4.42× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,077,160.0 | 695,360.0 | 4.43× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,952.0 | 441.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 510.0 | 4.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 975.0 | 220.0 | 4.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 332,294.0 | 74,791.7 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 449.9 | 4.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,823.5 | 859.2 | 4.45× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,850.0 | 640.0 | 4.45× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,063.3 | 463.0 | 4.46× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,675.7 | 45,928.7 | 4.46× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,857.0 | 45,958.7 | 4.46× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,959.0 | 439.0 | 4.46× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,146,720.0 | 256,940.0 | 4.46× faster |
| column stack | 3 elements | 1,243.0 | 278.5 | 4.46× faster |
| Output reuse: std | 512 × 3, float64 | 13,815.8 | 3,095.2 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 1,500.1 | 4.47× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,983.0 | 5,817.3 | 4.47× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,975.0 | 442.0 | 4.47× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,589.5 | 1,026.3 | 4.47× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,584,380.0 | 801,320.0 | 4.47× faster |
| flatnonzero | 1,024 elements | 3,315.5 | 741.0 | 4.47× faster |
| meshgrid | two 32-element vectors | 7,000.5 | 1,563.2 | 4.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,265.0 | 5,635.0 | 4.48× faster |
| Output reuse: var | 512 × 3, float64 | 13,070.0 | 2,914.0 | 4.49× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,093,200.0 | 689,540.0 | 4.49× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,831.5 | 853.8 | 4.49× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,178.2 | 5,825.7 | 4.49× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,355.0 | 5,640.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.1 | 300.1 | 4.50× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,770.0 | 838.0 | 4.50× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,962.0 | 436.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| identity | 32 × 32 | 1,351.2 | 300.3 | 4.50× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 593,280.0 | 131,780.0 | 4.50× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 385,480.0 | 85,440.0 | 4.51× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,982.2 | 438.5 | 4.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,040.0 | 230.0 | 4.52× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,805.5 | 840.7 | 4.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 520.0 | 4.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,255.8 | 44,183.8 | 4.53× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,163.3 | 475.4 | 4.55× faster |
| Arguments: std correction | 512 × 3, float64 | 13,845.0 | 3,040.0 | 4.55× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,313.0 | 44,093.0 | 4.57× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,810.5 | 832.0 | 4.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,695.0 | 370.0 | 4.58× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 37,618.2 | 8,209.1 | 4.58× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,575.0 | 5,137.5 | 4.59× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,819.3 | 832.0 | 4.59× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,221,540.0 | 266,100.0 | 4.59× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,870.0 | 3,020.0 | 4.59× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,425.0 | 5,100.0 | 4.59× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,010.0 | 3,050.0 | 4.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 5,630.0 | 4.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,365,780.0 | 732,000.0 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,385.5 | 43,785.5 | 4.60× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,374.3 | 43,779.8 | 4.60× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,750.0 | 5,162.5 | 4.60× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,910.0 | 414.5 | 4.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 460.0 | 4.61× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,045.0 | 5,650.0 | 4.61× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,625.0 | 5,125.0 | 4.61× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,362.5 | 5,062.5 | 4.61× faster |
| Arguments: var correction | 512 × 3, float64 | 13,305.0 | 2,880.0 | 4.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 2,900.0 | 4.62× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,925.0 | 416.5 | 4.62× faster |
| mean: empty rows | 576 elements | 4,042.5 | 873.8 | 4.63× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,563,960.0 | 770,240.0 | 4.63× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,425.0 | 5,062.5 | 4.63× faster |
| diff | 3 elements | 1,233.5 | 266.5 | 4.63× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,395.0 | 24,039.5 | 4.63× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,908.8 | 1,057.9 | 4.64× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,889.5 | 1,052.6 | 4.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,976.2 | 640.6 | 4.65× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,735,880.0 | 588,540.0 | 4.65× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,290.0 | 2,850.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,399.9 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,134.8 | 23,801.2 | 4.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 470.0 | 4.67× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,308.5 | 920.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 275.0 | 4.69× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,339.0 | 925.0 | 4.69× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,215.3 | 23,686.7 | 4.70× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,129.0 | 665.8 | 4.70× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,171.0 | 2,163.0 | 4.70× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 982,976.0 | 208,951.5 | 4.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,545.0 | 5,640.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,277.5 | 696.0 | 4.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,207.0 | 255.5 | 4.72× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,655.0 | 5,640.0 | 4.73× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,581.5 | 23,577.7 | 4.73× faster |
| isposinf | 1,024 elements | 1,603.5 | 338.8 | 4.73× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,461.3 | 39,602.2 | 4.73× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,659.5 | 350.5 | 4.73× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,272.8 | 23,700.0 | 4.74× faster |
| full | 3 elements | 500.0 | 105.5 | 4.74× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,773.5 | 39,612.7 | 4.74× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,799.3 | 23,583.8 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,927.2 | 39,596.0 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,183.5 | 39,625.7 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,899.9 | 400.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 400.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.1 | 400.0 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,445.7 | 514.0 | 4.76× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,972.8 | 414.5 | 4.76× faster |
| integer operator.matmul | 3 elements, int64 | 462.6 | 97.1 | 4.76× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,554.8 | 41,891.0 | 4.76× faster |
| Arguments: full like dtype | 8 × 3, int64 | 782.5 | 164.2 | 4.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,445.3 | 303.3 | 4.77× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,368.0 | 916.0 | 4.77× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,743.0 | 42,095.8 | 4.77× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,460.0 | 515.7 | 4.77× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,980.0 | 415.0 | 4.77× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,747.0 | 42,061.2 | 4.77× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,610.7 | 42,004.5 | 4.78× faster |
| zeros like: dtype=int | 512 elements | 860.0 | 180.0 | 4.78× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,603.5 | 963.2 | 4.78× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,596.5 | 961.4 | 4.78× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,614.0 | 964.9 | 4.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,810.5 | 41,748.8 | 4.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,950.0 | 5,630.0 | 4.79× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,632.0 | 41,913.0 | 4.79× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,231.5 | 23,435.0 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,615.8 | 41,875.0 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,417.2 | 41,815.0 | 4.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,635.1 | 964.9 | 4.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,105.0 | 5,640.0 | 4.81× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 711,160.0 | 147,940.0 | 4.81× faster |
| around | 3 elements | 655.3 | 136.3 | 4.81× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,674.2 | 347.5 | 4.82× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,615.8 | 335.1 | 4.82× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,110.5 | 1,057.9 | 4.83× faster |
| indices | 32 × 32 | 2,319.2 | 480.0 | 4.83× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,900.1 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,483.0 | 927.0 | 4.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 440.0 | 4.84× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 607,920.0 | 125,480.0 | 4.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,237.0 | 461.5 | 4.85× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,325,400.0 | 889,020.0 | 4.87× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,498.5 | 923.5 | 4.87× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,778.9 | 978.9 | 4.88× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,778.9 | 978.9 | 4.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 260.0 | 4.88× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,738.8 | 38,222.3 | 4.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,566.7 | 1,547.6 | 4.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,334.0 | 38,315.5 | 4.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,566.7 | 1,547.6 | 4.89× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,147.4 | 1,052.6 | 4.89× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 301,113.8 | 61,515.3 | 4.89× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 1,440.0 | 4.90× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,021.5 | 21,042.0 | 4.90× faster |
| integer divide | 3 elements, int64 | 519.8 | 106.1 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,450.0 | 500.1 | 4.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,566.7 | 1,542.9 | 4.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,603.5 | 938.6 | 4.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,614.3 | 1,552.4 | 4.90× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,749.3 | 38,055.5 | 4.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,503.0 | 36,366.0 | 4.91× faster |
| full like | 3 elements | 633.2 | 129.0 | 4.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,780.7 | 973.7 | 4.91× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,608.8 | 938.6 | 4.91× faster |
| integer true divide | 3 elements, int64 | 522.0 | 106.3 | 4.91× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 550.0 | 112.0 | 4.91× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,630.8 | 36,359.5 | 4.91× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,795.2 | 36,382.7 | 4.91× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,701.2 | 2,174.5 | 4.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 330.0 | 4.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,733.5 | 38,112.0 | 4.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,557.2 | 38,070.3 | 4.93× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,786.0 | 970.2 | 4.93× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,770.2 | 966.7 | 4.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,840.5 | 38,021.2 | 4.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,600.0 | 37,955.5 | 4.94× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,658.5 | 36,331.2 | 4.95× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,836.5 | 37,951.5 | 4.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,224.0 | 247.0 | 4.96× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,991.2 | 1,007.0 | 4.96× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,945.6 | 994.7 | 4.97× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,993.0 | 1,003.5 | 4.98× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,859.6 | 973.7 | 4.99× faster |
| in-place bitwise or | 3 elements | 500.1 | 100.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,499.9 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 440.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.1 | 2,400.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 300.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,499.9 | 499.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,603.0 | 918.0 | 5.01× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,001.8 | 996.5 | 5.02× faster |
| zeros like | 1,024 elements | 839.2 | 167.1 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 4,418.5 | 880.0 | 5.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.5 | 243.0 | 5.02× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,742.3 | 20,654.7 | 5.02× faster |
| sum | 1,024 elements | 1,103.6 | 219.7 | 5.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 390.0 | 5.03× faster |
| Arguments: index range | 512 × 3, float64 | 17,020.0 | 3,380.0 | 5.04× faster |
| moveaxis | 16 × 64 | 1,665.2 | 330.5 | 5.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,753.9 | 544.5 | 5.06× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,269,980.0 | 645,220.0 | 5.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,695.3 | 531.3 | 5.07× faster |
| moveaxis | 1 × 3 | 1,687.7 | 332.5 | 5.08× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,005.5 | 35,019.7 | 5.08× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,455.7 | 35,089.0 | 5.09× faster |
| Array method: mean | 1,024 elements | 1,555.0 | 305.8 | 5.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,246,620.0 | 834,540.0 | 5.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,305.2 | 34,970.7 | 5.10× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,290.7 | 34,947.2 | 5.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,707.8 | 530.5 | 5.10× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,525.5 | 34,934.5 | 5.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,790.5 | 1,523.8 | 5.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,818.7 | 34,969.5 | 5.11× faster |
| zeros like: dtype=float | 512 elements | 870.0 | 170.0 | 5.12× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,900.0 | 1,542.9 | 5.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,023.8 | 1,566.7 | 5.12× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,136,620.0 | 221,560.0 | 5.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,804.8 | 1,519.0 | 5.14× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,286.7 | 34,887.2 | 5.14× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,735.0 | 1,310.0 | 5.14× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,847.6 | 1,523.8 | 5.15× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 910.0 | 5.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,787.5 | 3,837.5 | 5.16× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,132,700.0 | 219,320.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.1 | 300.1 | 5.16× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,586.0 | 307.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.1 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.1 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.1 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 600.0 | 5.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.1 | 2,399.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 299.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,935.0 | 2,500.0 | 5.17× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,662.5 | 3,800.0 | 5.17× faster |
| vstack | 3 elements | 1,316.5 | 254.2 | 5.18× faster |
| zeros like: dtype=bool | 8 elements | 725.0 | 140.0 | 5.18× faster |
| matmul | 3 elements | 469.5 | 90.6 | 5.18× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,762.5 | 3,812.5 | 5.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 2,400.0 | 5.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,028.6 | 1,547.6 | 5.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,600.0 | 3,775.0 | 5.19× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,104.5 | 790.5 | 5.19× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,917.3 | 2,101.8 | 5.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 360.0 | 5.19× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 315,333.3 | 60,700.0 | 5.19× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,500.0 | 3,750.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.1 | 249.9 | 5.20× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,576.7 | 3,370.5 | 5.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.1 | 2,300.1 | 5.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 360.0 | 5.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,756.3 | 527.3 | 5.23× faster |
| fromiter | 1,024 elements | 13,676.8 | 2,616.0 | 5.23× faster |
| operator.matmul | 3 elements | 483.7 | 92.5 | 5.23× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,625.0 | 3,750.0 | 5.23× faster |
| identity | 2 × 2 | 998.2 | 190.5 | 5.24× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,100.7 | 210.0 | 5.24× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,344,240.0 | 446,600.0 | 5.25× faster |
| array | 1,024 elements | 21,014.0 | 4,001.6 | 5.25× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,587.0 | 1,251.8 | 5.26× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,193.0 | 50,955.3 | 5.26× faster |
| outer | 1,024 elements | 6,879.3 | 1,306.2 | 5.27× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,668,020.0 | 886,280.0 | 5.27× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,909.5 | 1,495.2 | 5.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,512.5 | 663.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,299.9 | 1,000.0 | 5.30× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,900.0 | 1,490.5 | 5.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,487.5 | 3,675.0 | 5.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,220.0 | 230.0 | 5.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,514.8 | 285.0 | 5.31× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,474.0 | 277.0 | 5.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,599.9 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,612.5 | 3,675.0 | 5.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,490.3 | 653.8 | 5.34× faster |
| stack | 1,024 elements | 1,949.7 | 365.0 | 5.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,486.0 | 651.3 | 5.35× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,640.0 | 34,580.0 | 5.37× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,820.0 | 34,280.0 | 5.39× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,490.0 | 276.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,399.9 | 1,000.0 | 5.40× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,642.3 | 858.5 | 5.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,663.0 | 307.2 | 5.41× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,245.0 | 2,630.0 | 5.42× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,608.0 | 6,753.2 | 5.42× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,592,800.0 | 293,800.0 | 5.42× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,907.0 | 351.0 | 5.43× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,293.0 | 789.0 | 5.44× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 336,000.0 | 61,733.3 | 5.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,713.3 | 498.0 | 5.45× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,324.5 | 793.5 | 5.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.2 | 498.0 | 5.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,966.7 | 10,433.4 | 5.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 57,166.7 | 10,466.7 | 5.46× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,678.0 | 307.0 | 5.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,933.4 | 10,400.0 | 5.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,966.6 | 10,400.0 | 5.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,681.0 | 306.7 | 5.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 644.2 | 117.5 | 5.48× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,646.0 | 300.0 | 5.49× faster |
| in-place left shift | 3 elements | 550.1 | 100.1 | 5.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,806.8 | 101,391.8 | 5.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.2 | 493.8 | 5.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,933.3 | 10,333.3 | 5.51× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,350.0 | 2,060.0 | 5.51× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,375.0 | 2,060.0 | 5.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,162.5 | 5,100.0 | 5.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,900.0 | 10,300.0 | 5.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,966.7 | 10,300.0 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 720.0 | 130.0 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 720.0 | 130.0 | 5.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,949.2 | 532.3 | 5.54× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,273.7 | 950.9 | 5.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 10,233.3 | 5.55× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,312.5 | 5,100.0 | 5.55× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,486,300.0 | 807,920.0 | 5.55× faster |
| ones like | 3 elements | 751.5 | 135.3 | 5.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,786.5 | 859.3 | 5.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,512.8 | 629.0 | 5.58× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 371,866.7 | 66,566.7 | 5.59× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,237.5 | 758.3 | 5.59× faster |
| integer operator.true divide | 3 elements, int64 | 530.4 | 94.8 | 5.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,944.6 | 526.2 | 5.60× faster |
| unique: return index | 8 elements | 2,800.0 | 500.0 | 5.60× faster |
| clip | 3 elements | 1,191.3 | 212.6 | 5.60× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,442.8 | 2,572.5 | 5.61× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,805.3 | 854.4 | 5.62× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 30,008.0 | 5,333.7 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,924.2 | 697.3 | 5.63× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 30,170.0 | 5,360.5 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 790.0 | 140.0 | 5.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,524.2 | 624.0 | 5.65× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 30,049.2 | 5,319.5 | 5.65× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,287.7 | 935.1 | 5.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,112.5 | 3,375.0 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,699.9 | 300.1 | 5.66× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,688.0 | 298.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 300.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,699.9 | 299.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,137.5 | 3,375.0 | 5.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,443.0 | 254.3 | 5.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,100.0 | 3,362.5 | 5.68× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,505.0 | 617.0 | 5.68× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,643.0 | 289.0 | 5.69× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 756.2 | 133.0 | 5.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,137.5 | 3,362.5 | 5.69× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,822.8 | 847.4 | 5.69× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,838.6 | 847.4 | 5.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,452.2 | 253.7 | 5.72× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,842.1 | 845.6 | 5.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,744.5 | 653.7 | 5.73× faster |
| argwhere | 1,024 elements | 3,940.6 | 687.2 | 5.73× faster |
| broadcast shapes | 1,024 elements | 802.5 | 139.8 | 5.74× faster |
| Output reuse: clip | 8 × 3, float64 | 1,249.2 | 217.5 | 5.74× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,513.0 | 263.0 | 5.75× faster |
| round | 3 elements | 610.5 | 106.1 | 5.75× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,138,260.0 | 197,440.0 | 5.77× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 163,931.2 | 28,431.8 | 5.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 449.9 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 899.9 | 5.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,253.9 | 216.8 | 5.78× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,691.0 | 292.0 | 5.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,783.5 | 653.0 | 5.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,807.0 | 656.3 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,265.2 | 218.0 | 5.80× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,725.0 | 2,190.0 | 5.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,900.0 | 1,700.1 | 5.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,900.0 | 1,699.9 | 5.82× faster |
| broadcast shapes | 3 elements | 806.8 | 138.5 | 5.82× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,780.0 | 2,190.0 | 5.84× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,558.7 | 2,661.8 | 5.85× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,515.0 | 259.0 | 5.85× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,657.0 | 282.0 | 5.88× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 442,760.0 | 75,200.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,299.9 | 899.9 | 5.89× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 300.0 | 5.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,665.6 | 280.1 | 5.95× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,672.0 | 281.0 | 5.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,699.6 | 285.2 | 5.96× faster |
| in-place add | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place subtract | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.1 | 5.99× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 899.9 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,499.9 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| Arguments: unique options | 512 elements | 20,370.0 | 3,385.0 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,400.0 | 9,366.6 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,433.3 | 9,366.6 | 6.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,723.0 | 285.9 | 6.03× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,359,360.0 | 888,260.0 | 6.03× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,773.8 | 625.2 | 6.04× faster |
| ones | 3 elements | 537.1 | 88.9 | 6.04× faster |
| deg2rad | 1,024 elements | 1,199.2 | 198.5 | 6.04× faster |
| Array method: all | 3 elements | 649.5 | 107.5 | 6.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,100.0 | 2,000.0 | 6.05× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,856.0 | 637.2 | 6.05× faster |
| radians | 1,024 elements | 1,198.5 | 197.9 | 6.06× faster |
| outer | 3 elements | 1,170.5 | 193.3 | 6.06× faster |
| rad2deg | 1,024 elements | 1,201.2 | 198.3 | 6.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 1,699.9 | 6.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 1,699.9 | 6.06× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,752.7 | 619.3 | 6.06× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,710.0 | 282.0 | 6.06× faster |
| degrees | 1,024 elements | 1,198.6 | 197.6 | 6.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,149.9 | 2,000.0 | 6.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,300.0 | 9,266.7 | 6.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 9,266.7 | 6.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,524.0 | 6,174.0 | 6.08× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,522.0 | 11,928.0 | 6.08× faster |
| all | 1,024 elements | 1,582.7 | 259.9 | 6.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 290.0 | 6.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,390.5 | 719.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,499.9 | 900.0 | 6.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,743,720.0 | 448,220.0 | 6.12× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 384,366.7 | 62,766.7 | 6.12× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,736.0 | 283.0 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,268.0 | 206.2 | 6.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 290.0 | 6.17× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 295,226.0 | 47,752.3 | 6.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,103.7 | 178.3 | 6.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,395.2 | 709.5 | 6.19× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 500.1 | 6.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,300.0 | 1,499.9 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 499.9 | 6.20× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 638,591.7 | 102,955.8 | 6.20× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 860.0 | 6.22× faster |
| hstack | 3 elements | 950.8 | 152.4 | 6.24× faster |
| dot | 3 elements | 384.9 | 61.7 | 6.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,430.0 | 870.0 | 6.24× faster |
| cross | 1,024 × 3 | 15,965.0 | 2,556.9 | 6.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 2,000.0 | 6.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 2,000.0 | 6.25× faster |
| 3D vector dot product | pre-existing rows | 385.6 | 61.6 | 6.26× faster |
| random.uniform | 3 elements | 1,098.2 | 174.7 | 6.28× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,249.8 | 16,245.5 | 6.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,274.2 | 202.3 | 6.30× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 770,189.3 | 122,294.0 | 6.30× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,010.0 | 160.0 | 6.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,260.5 | 199.6 | 6.32× faster |
| 2D vector dot product | pre-existing rows | 385.1 | 60.9 | 6.32× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,170.0 | 3,350.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,899.9 | 300.1 | 6.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,020.0 | 4,900.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.1 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,643.3 | 16,201.8 | 6.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,008.7 | 474.2 | 6.34× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 783,147.0 | 123,082.5 | 6.36× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,275.8 | 200.5 | 6.36× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 304,939.2 | 47,810.7 | 6.38× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 649,031.0 | 101,753.5 | 6.38× faster |
| expand dims | 1,024 elements | 1,027.2 | 161.0 | 6.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,465.0 | 4,920.0 | 6.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.1 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,199.9 | 499.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,199.9 | 499.9 | 6.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,203.2 | 656.5 | 6.40× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,152.8 | 25,162.0 | 6.40× faster |
| integer true divide | 1,024 elements, int64 | 1,688.5 | 263.0 | 6.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,259.8 | 196.1 | 6.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,650.0 | 1,499.9 | 6.43× faster |
| Array method: any | 1,024 elements | 1,216.3 | 189.0 | 6.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,675.0 | 260.0 | 6.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,331.3 | 361.7 | 6.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,219.7 | 653.5 | 6.46× faster |
| integer divide | 1,024 elements, int64 | 1,699.4 | 262.9 | 6.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 1,499.9 | 6.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,023.0 | 6,338.7 | 6.47× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,885.5 | 753.5 | 6.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.1 | 300.0 | 6.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,232.5 | 6,188.5 | 6.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,586.0 | 11,932.0 | 6.50× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 13,856.0 | 2,128.5 | 6.51× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,565.0 | 240.0 | 6.52× faster |
| meshgrid | two 3-element vectors | 6,409.8 | 979.8 | 6.54× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 330,166.7 | 50,333.3 | 6.56× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,934.0 | 751.5 | 6.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,150.0 | 325.8 | 6.60× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,325,240.0 | 502,180.0 | 6.62× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,093.0 | 920.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,299.9 | 800.0 | 6.62× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,349,600.0 | 505,140.0 | 6.63× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,693.5 | 15,450.2 | 6.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 4,180.0 | 6.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,650.1 | 2,199.9 | 6.66× faster |
| cumsum | 3 elements | 875.0 | 131.2 | 6.67× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,814.2 | 15,412.5 | 6.67× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 233,487.0 | 34,993.5 | 6.67× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,261.5 | 638.2 | 6.68× faster |
| tile | 1,024 elements | 2,189.2 | 327.5 | 6.68× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,692.2 | 253.1 | 6.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,434.0 | 662.5 | 6.69× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 470,922.0 | 70,354.0 | 6.69× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,246.5 | 634.0 | 6.70× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,379.3 | 205.5 | 6.71× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,597.7 | 15,262.0 | 6.72× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,771.5 | 15,265.0 | 6.73× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,747.5 | 15,238.0 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,399.8 | 800.0 | 6.75× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,900.0 | 725.0 | 6.76× faster |
| Arguments: flip axis | 8 × 3, float64 | 993.7 | 147.0 | 6.76× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,044.5 | 15,217.5 | 6.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 2,200.0 | 6.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 2,200.0 | 6.77× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 14,352.0 | 2,116.8 | 6.78× faster |
| determinant | 3 × 3 | 1,402.8 | 206.8 | 6.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,542.2 | 227.3 | 6.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,580.0 | 4,210.0 | 6.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,394.5 | 205.1 | 6.80× faster |
| diagflat | 32 elements | 2,565.3 | 376.5 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.3 | 169.5 | 6.82× faster |
| isneginf | 3 elements | 870.2 | 127.2 | 6.84× faster |
| prod | 3 elements | 912.5 | 133.3 | 6.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,397.7 | 203.9 | 6.85× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 327,466.7 | 47,733.3 | 6.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,060.3 | 154.5 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,264.5 | 329.7 | 6.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,156.2 | 168.2 | 6.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 315.0 | 6.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,271.9 | 329.3 | 6.90× faster |
| linalg.det | 3 × 3 | 1,423.0 | 206.0 | 6.91× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 275.0 | 6.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,148,660.0 | 310,100.0 | 6.93× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,667.5 | 240.0 | 6.95× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,145,760.0 | 164,820.0 | 6.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,599.9 | 2,100.1 | 6.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 2,200.0 | 6.95× faster |
| fabs | 1,024 elements | 1,539.3 | 221.2 | 6.96× faster |
| broadcast to | 3 elements | 1,492.5 | 214.2 | 6.97× faster |
| 3D vector squared length | pre-existing rows | 417.2 | 59.8 | 6.98× faster |
| Array method: mean | 3 elements | 1,340.0 | 192.0 | 6.98× faster |
| broadcast to | 1,024 elements | 1,496.3 | 214.3 | 6.98× faster |
| Output reuse: amin | 8 × 3, float64 | 1,254.7 | 179.5 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 300.1 | 7.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.1 | 500.1 | 7.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.1 | 500.1 | 7.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 410.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| squared length | 3 elements | 418.9 | 59.7 | 7.01× faster |
| expand dims | 3 elements | 1,040.0 | 148.2 | 7.02× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,140,260.0 | 162,540.0 | 7.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,603.5 | 228.2 | 7.03× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,873.0 | 266.5 | 7.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,256.5 | 178.7 | 7.03× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,877.3 | 267.0 | 7.03× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,457.0 | 633.2 | 7.04× faster |
| Output reuse: radians | 512 × 3, float64 | 1,605.5 | 228.0 | 7.04× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,350.5 | 6,153.2 | 7.05× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 530.0 | 7.08× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,860.0 | 32,860.0 | 7.09× faster |
| 2D vector squared length | pre-existing rows | 419.8 | 59.2 | 7.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 2,100.1 | 7.09× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,520.0 | 32,880.0 | 7.10× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 232,780.0 | 32,740.0 | 7.11× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,600.0 | 32,820.0 | 7.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,999.9 | 2,100.1 | 7.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 300.1 | 7.16× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 477,421.7 | 66,445.0 | 7.19× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,400.0 | 334.0 | 7.19× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,945,300.0 | 548,440.0 | 7.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,599.9 | 499.9 | 7.20× faster |
| isclose | 1,024 elements | 10,538.3 | 1,463.0 | 7.20× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 570.0 | 7.21× faster |
| mean | 1,024 elements | 1,820.5 | 251.5 | 7.24× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,453.7 | 200.8 | 7.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,355.0 | 877.3 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,180,360.0 | 714,440.0 | 7.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,250.1 | 2,100.1 | 7.26× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,574.7 | 216.5 | 7.27× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 307,769.7 | 42,226.7 | 7.29× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,135,180.0 | 155,400.0 | 7.30× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,214,980.0 | 713,380.0 | 7.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 300.1 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,199.9 | 299.9 | 7.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 299.9 | 7.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,325.0 | 1,675.0 | 7.36× faster |
| zeros like | 3 elements | 658.9 | 89.3 | 7.38× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 522,315.0 | 70,685.2 | 7.39× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 302,517.5 | 40,938.3 | 7.39× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,966,080.0 | 535,180.0 | 7.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,829.3 | 380.5 | 7.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,950.1 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,680.0 | 7.45× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,751.8 | 235.0 | 7.45× faster |
| indices | 2 × 2 | 1,504.8 | 201.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,330.0 | 310.0 | 7.52× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 306,625.7 | 40,794.0 | 7.52× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,408,060.0 | 586,120.0 | 7.52× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,411.0 | 851.3 | 7.53× faster |
| allclose | 1,024 elements | 11,788.5 | 1,561.0 | 7.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,200.0 | 1,610.0 | 7.58× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,506.5 | 197.5 | 7.63× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 543,086.0 | 71,102.0 | 7.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,950.0 | 7.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,599.9 | 1,900.1 | 7.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 1,950.0 | 7.69× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,850.0 | 500.0 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,153.2 | 149.7 | 7.70× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 815,856.0 | 105,884.0 | 7.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 200.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.1 | 400.0 | 7.75× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 799,589.2 | 102,067.3 | 7.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,650.0 | 3,395.0 | 7.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,942.5 | 883.0 | 7.86× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,100,700.0 | 139,960.0 | 7.86× faster |
| Arguments: interp period | 8 elements | 5,702.3 | 724.2 | 7.87× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,122,880.0 | 141,500.0 | 7.94× faster |
| cumprod | 3 elements | 801.0 | 100.8 | 7.94× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,630.0 | 3,350.0 | 7.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,060.0 | 3,400.0 | 7.96× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 533,640.0 | 66,940.0 | 7.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,199.9 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 634,176.0 | 79,262.0 | 8.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,599.9 | 699.9 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 399.9 | 8.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 410.0 | 8.02× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,868,440.0 | 357,040.0 | 8.03× faster |
| stack | 3 elements | 1,315.2 | 163.4 | 8.05× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,969.3 | 24,932.8 | 8.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,080.0 | 3,350.0 | 8.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,396.5 | 24,875.7 | 8.10× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,754,140.0 | 587,040.0 | 8.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,033.7 | 24,783.0 | 8.11× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 685,180.0 | 84,020.0 | 8.15× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 202,965.5 | 24,883.8 | 8.16× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,454.0 | 24,846.5 | 8.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 310.0 | 8.19× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,277.5 | 155.7 | 8.20× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,731.0 | 211.0 | 8.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,299.9 | 400.0 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.1 | 400.0 | 8.25× faster |
| Arguments: split axis | 512 × 3, float64 | 3,795.0 | 460.0 | 8.25× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,674.0 | 202.0 | 8.29× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 589,939.2 | 70,981.8 | 8.31× faster |
| amin | 3 elements | 865.8 | 104.1 | 8.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.1 | 300.1 | 8.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.1 | 299.9 | 8.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,185.5 | 261.5 | 8.36× faster |
| diagflat | 3 elements | 2,280.5 | 272.0 | 8.38× faster |
| amax | 3 elements | 862.1 | 102.8 | 8.39× faster |
| isposinf | 3 elements | 1,082.2 | 129.0 | 8.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,669.2 | 198.8 | 8.40× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,109,940.0 | 131,960.0 | 8.41× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 260.0 | 8.46× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,298.3 | 153.3 | 8.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,395.0 | 400.0 | 8.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,699.9 | 200.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 299.9 | 8.50× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,745.0 | 440.0 | 8.51× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,735.0 | 320.0 | 8.55× faster |
| linspace: dtype=int64 | 8 samples | 3,250.0 | 380.0 | 8.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 872.0 | 101.5 | 8.59× faster |
| array split | 1,024 elements | 3,875.5 | 450.5 | 8.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,075.0 | 2,910.0 | 8.62× faster |
| sum | 3 elements | 887.4 | 102.9 | 8.62× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,830.0 | 790.0 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,599.9 | 299.9 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 299.9 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 299.9 | 8.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,550.0 | 1,100.1 | 8.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 436,558.8 | 50,273.2 | 8.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,900.0 | 2,860.0 | 8.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.1 | 1,100.0 | 8.73× faster |
| interp.periodic | 3 elements | 5,601.7 | 640.5 | 8.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.9 | 400.0 | 8.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,805.0 | 2,930.0 | 8.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 3,360.0 | 8.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 299.9 | 8.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,199.9 | 699.9 | 8.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,505.8 | 24,873.0 | 8.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,331.5 | 24,822.8 | 8.88× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,340.5 | 1,612.0 | 8.90× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,367.8 | 24,756.5 | 8.90× faster |
| squared distance | 3 elements | 695.8 | 78.1 | 8.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,600.0 | 2,870.0 | 8.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 852.0 | 95.5 | 8.92× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,312,900.0 | 147,040.0 | 8.93× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,824.0 | 24,727.7 | 8.93× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,299,780.0 | 145,500.0 | 8.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,867.5 | 655.5 | 8.95× faster |
| 3D vector squared distance | pre-existing rows | 700.1 | 78.2 | 8.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 1,100.1 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,799.9 | 200.0 | 9.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 200.0 | 9.00× faster |
| roll | 1,024 elements | 3,855.7 | 428.0 | 9.01× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,352.8 | 24,869.2 | 9.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,315.0 | 3,360.0 | 9.02× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,281.5 | 24,854.0 | 9.02× faster |
| split | 1,024 elements | 4,257.0 | 471.3 | 9.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.8 | 89.7 | 9.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,504.3 | 25,005.3 | 9.06× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 600.0 | 9.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 1,099.9 | 9.09× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 11,985.7 | 1,314.3 | 9.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,985.7 | 1,314.3 | 9.12× faster |
| any | 3 elements | 1,175.5 | 128.8 | 9.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 350.1 | 9.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 350.1 | 9.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.1 | 699.9 | 9.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,083.0 | 117.5 | 9.22× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,856.0 | 633.2 | 9.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,699.9 | 400.0 | 9.25× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,314,020.0 | 357,940.0 | 9.26× faster |
| nanmax | 3 elements, finite/NaN | 1,614.0 | 174.0 | 9.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,089.2 | 117.3 | 9.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,142,860.0 | 122,840.0 | 9.30× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 320.0 | 9.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,060.0 | 220.8 | 9.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 299.9 | 9.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 299.9 | 9.34× faster |
| nanmin | 3 elements, finite/NaN | 1,633.5 | 174.7 | 9.35× faster |
| 2D vector squared distance | pre-existing rows | 699.0 | 74.5 | 9.38× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,918.0 | 630.8 | 9.38× faster |
| sum | 16,384 values, packed bool | 5,883.2 | 627.0 | 9.38× faster |
| Arguments: split axis | 8 × 3, float64 | 3,739.5 | 397.8 | 9.40× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,223.8 | 24,798.0 | 9.40× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,905.5 | 202.5 | 9.41× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,188.0 | 24,763.0 | 9.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,185.0 | 24,833.3 | 9.43× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,297.0 | 24,672.8 | 9.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,566.7 | 800.0 | 9.46× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,192.0 | 125.8 | 9.48× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 300.1 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,799.9 | 400.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,400.1 | 1,300.1 | 9.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,566.7 | 790.5 | 9.57× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,325.0 | 659.8 | 9.59× faster |
| array split | 3 elements | 3,302.3 | 343.5 | 9.61× faster |
| 3D vector distance | pre-existing rows | 1,110.5 | 115.5 | 9.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,500.0 | 1,299.9 | 9.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,899.9 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,899.9 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,899.9 | 299.9 | 9.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,899.9 | 299.9 | 9.67× faster |
| distance | 3 elements | 1,118.6 | 115.5 | 9.69× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,009,880.0 | 719,600.0 | 9.74× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,711.0 | 174.7 | 9.79× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 497,520.0 | 50,720.0 | 9.81× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 495,060.0 | 50,280.0 | 9.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 1,300.0 | 9.85× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,140.0 | 3,350.0 | 9.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 873.5 | 88.2 | 9.90× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,668.5 | 40,054.7 | 9.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 260.0 | 9.92× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 31,067.5 | 3,130.8 | 9.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,507.7 | 40,056.0 | 9.92× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 398,380.7 | 40,124.5 | 9.93× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,315.3 | 633.7 | 9.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,600.0 | 3,370.0 | 9.97× faster |
| nansum | 1,024 elements, finite/NaN | 4,417.2 | 441.8 | 10.00× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,582.0 | 24,930.0 | 10.01× faster |
| 2D vector distance | pre-existing rows | 1,106.9 | 109.9 | 10.08× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,350.0 | 24,744.5 | 10.08× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 31,622.7 | 3,136.5 | 10.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,354.0 | 332.5 | 10.09× faster |
| argwhere | 3 elements | 1,341.5 | 133.0 | 10.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 1,250.0 | 10.16× faster |
| split | 3 elements | 3,695.7 | 362.8 | 10.19× faster |
| var | 1,024 elements | 5,569.5 | 546.5 | 10.19× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,274.3 | 222.5 | 10.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 449.9 | 10.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 350.1 | 10.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 349.9 | 10.29× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,403.0 | 622.0 | 10.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.1 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,440.5 | 620.5 | 10.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 249.9 | 10.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 300.1 | 10.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 300.1 | 10.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.2 | 500.0 | 10.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,100.0 | 2,933.4 | 10.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,606.0 | 622.0 | 10.62× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,138.3 | 5,188.2 | 10.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 270.0 | 10.63× faster |
| linspace | 1,024 elements | 3,167.4 | 297.5 | 10.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,608.0 | 620.0 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,199.9 | 299.9 | 10.67× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,991.5 | 186.5 | 10.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 500.1 | 10.70× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 440,319.5 | 40,789.2 | 10.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,595.0 | 240.0 | 10.81× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,072.3 | 191.5 | 10.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 300.1 | 10.83× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 54,240.8 | 4,995.2 | 10.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,784,000.0 | 715,900.0 | 10.87× faster |
| std | 1,024 elements | 5,976.0 | 548.5 | 10.90× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 260.0 | 10.92× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 31,000.0 | 2,833.3 | 10.94× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 528,440.0 | 47,940.0 | 11.02× faster |
| all | 3 elements | 1,077.5 | 97.6 | 11.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 249.9 | 11.20× faster |
| linalg.norm | 3 elements | 791.5 | 70.3 | 11.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.1 | 11.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,009.5 | 88.5 | 11.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,470.0 | 1,180.0 | 11.42× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,000.0 | 7,966.7 | 11.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 350.1 | 11.43× faster |
| 3D vector length (norm) | pre-existing rows | 806.9 | 70.5 | 11.44× faster |
| 2D vector length (norm) | pre-existing rows | 799.1 | 69.1 | 11.56× faster |
| tile | 3 elements | 1,669.0 | 144.0 | 11.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,799.9 | 499.9 | 11.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 499.9 | 11.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,787.0 | 240.0 | 11.61× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 817,794.7 | 70,403.7 | 11.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 400.0 | 11.62× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,708.3 | 8,553.0 | 11.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 499.9 | 11.70× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,300.0 | 7,766.7 | 11.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,823.5 | 325.2 | 11.76× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 260.0 | 11.77× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,788.7 | 235.8 | 11.83× faster |
| Arguments: size axis | 512 × 3, float64 | 1,420.0 | 120.0 | 11.83× faster |
| Arguments: unique equal nan | 8 elements | 4,675.5 | 394.5 | 11.85× faster |
| mean | 3 elements | 1,582.8 | 132.5 | 11.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 500.1 | 12.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,250.0 | 270.0 | 12.04× faster |
| sum | 128 values, packed bool | 1,252.0 | 103.8 | 12.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 486,213.5 | 40,174.8 | 12.10× faster |
| Output reuse: mean | 8 × 3, float64 | 2,137.2 | 175.3 | 12.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,099.9 | 500.0 | 12.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,099.9 | 499.9 | 12.20× faster |
| linspace: dtype=float64 | 512 samples | 3,305.0 | 270.0 | 12.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,325.0 | 680.0 | 12.24× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,323.8 | 106.0 | 12.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 500.0 | 12.50× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,438.3 | 2,021.8 | 12.58× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,931.5 | 390.5 | 12.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,970.0 | 630.0 | 12.65× faster |
| any | 1,024 elements | 1,632.2 | 128.0 | 12.75× faster |
| unique: return counts | 8 elements | 4,810.0 | 370.0 | 13.00× faster |
| Arguments: size axis | 8 × 3, float64 | 1,385.5 | 106.0 | 13.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 499.9 | 13.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,350.8 | 178.9 | 13.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,440.0 | 19,260.0 | 13.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 254,280.0 | 19,260.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.1 | 499.9 | 13.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.1 | 499.9 | 13.20× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 253,720.0 | 19,200.0 | 13.21× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 255,780.0 | 19,240.0 | 13.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 500.1 | 13.30× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,871.0 | 366.3 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 499.9 | 13.30× faster |
| Output reuse: var | 8 × 3, float64 | 5,169.2 | 384.0 | 13.46× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 175.0 | 13.66× faster |
| linspace: retstep=True | 8 samples | 2,600.0 | 190.0 | 13.68× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,827.7 | 205.5 | 13.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,899.9 | 499.9 | 13.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,899.9 | 499.9 | 13.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.1 | 300.1 | 13.83× faster |
| normalize | 3 elements | 1,199.9 | 86.2 | 13.93× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,322.7 | 2,175.7 | 13.94× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,789.5 | 200.0 | 13.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 200.0 | 14.00× faster |
| repeat | 1,024 elements | 8,085.5 | 575.7 | 14.04× faster |
| roll | 3 elements | 3,546.5 | 250.7 | 14.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,112.5 | 1,350.0 | 14.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,137.5 | 1,350.0 | 14.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 354,136.5 | 24,854.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,699.9 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,699.9 | 400.0 | 14.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,346.0 | 375.0 | 14.26× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 355,201.3 | 24,758.8 | 14.35× faster |
| 3D vector normalization | pre-existing rows | 1,236.7 | 86.1 | 14.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,749.9 | 400.0 | 14.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 400.0 | 14.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 359,984.5 | 24,726.0 | 14.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,965.0 | 12,770.0 | 14.64× faster |
| Output reuse: std | 8 × 3, float64 | 5,380.3 | 362.0 | 14.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,699.9 | 449.9 | 14.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.2 | 449.9 | 14.89× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 190.0 | 14.90× faster |
| Arguments: unique options | 8 elements | 8,109.0 | 543.5 | 14.92× faster |
| 2D vector normalization | pre-existing rows | 1,246.6 | 83.5 | 14.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,593.8 | 173.5 | 14.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,729,560.0 | 248,020.0 | 15.04× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 103,175.5 | 6,842.3 | 15.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: var correction | 8 × 3, float64 | 5,292.7 | 348.3 | 15.20× faster |
| Array protocol: contains | 3 int64 elements | 882.2 | 57.9 | 15.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,099.9 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| random.randint | 3 elements | 2,320.7 | 149.8 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 400.0 | 15.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,249.5 | 328.5 | 15.98× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 396,478.0 | 24,782.8 | 16.00× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 400,436.7 | 24,822.5 | 16.13× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 26,773.8 | 1,658.2 | 16.15× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,240.0 | 200.0 | 16.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,702.5 | 352.0 | 16.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| Arguments: std correction | 8 × 3, float64 | 5,657.7 | 347.0 | 16.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,599.8 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,599.8 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,599.9 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.1 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| unique: axis=0, return counts | 512 × 2 | 134,390.0 | 8,000.0 | 16.80× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,929.8 | 646.8 | 16.90× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,021.5 | 707.5 | 16.99× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 26,814.7 | 1,574.8 | 17.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,333.4 | 3,300.0 | 17.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,626.5 | 328.5 | 17.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,300.0 | 3,266.6 | 17.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 400.0 | 17.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 400.0 | 17.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.2 | 400.0 | 17.25× faster |
| nansum | 3 elements, finite/NaN | 2,287.0 | 132.5 | 17.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 400.0 | 17.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.1 | 400.0 | 17.50× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,904.5 | 606.0 | 17.99× faster |
| coplanar: integer points | 576 elements | 18,554.2 | 1,030.2 | 18.01× faster |
| unique: axis=0, return index | 512 × 2 | 143,165.0 | 7,910.0 | 18.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,510.0 | 8,260.0 | 18.34× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,847.0 | 204.0 | 18.86× faster |
| linspace | 3 elements | 2,457.4 | 123.7 | 19.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.1 | 350.1 | 20.00× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,583.5 | 1,993.0 | 20.36× faster |
| random.seed | seed value | 1,440.8 | 70.3 | 20.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,960.0 | 580.0 | 20.62× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,024.8 | 1,989.0 | 20.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,405.0 | 330.0 | 22.44× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,150.0 | 140.0 | 22.50× faster |
| var | 3 elements | 4,674.7 | 196.8 | 23.76× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 41,017.0 | 1,687.3 | 24.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,458.5 | 98.5 | 24.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,254.3 | 1,592.3 | 25.28× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,768.2 | 1,682.0 | 25.43× faster |
| std | 3 elements | 5,026.0 | 195.7 | 25.68× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,220.0 | 1,240.0 | 25.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,088.8 | 1,623.3 | 26.54× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,266.3 | 1,624.0 | 26.64× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,001.7 | 371.0 | 26.96× faster |
| allclose | 3 elements | 9,062.5 | 335.2 | 27.03× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 36,020.0 | 1,320.0 | 27.29× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,094.3 | 323.5 | 28.11× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,065.5 | 321.7 | 28.18× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 36,614.0 | 1,253.2 | 29.22× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 38,526.3 | 1,309.0 | 29.43× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,660.0 | 3,340.0 | 30.74× faster |
| isclose | 3 elements | 7,929.7 | 248.2 | 31.94× faster |
| unique: axis=0, return index | 8 × 2 | 13,980.0 | 435.0 | 32.14× faster |
| unique: axis=0, return counts | 8 × 2 | 15,960.0 | 490.0 | 32.57× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,873.8 | 269.3 | 32.96× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,093.0 | 511.0 | 33.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,500.0 | 580.0 | 33.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,534.3 | 888.3 | 35.50× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,940.7 | 217.5 | 36.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,490.3 | 859.0 | 36.66× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,952.7 | 216.5 | 36.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,876.0 | 864.5 | 38.03× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 28,844.5 | 666.0 | 43.31× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 63,485.5 | 1,221.7 | 51.96× faster |
| unique | 3 elements | 8,900.0 | 152.6 | 58.31× faster |
| cross | 3 elements | 9,701.0 | 90.0 | 107.80× faster |
| 3D vector cross product | pre-existing rows | 9,804.0 | 89.9 | 109.05× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,932.5 | 176.7 | 129.75× faster |
| Array protocol: repr | 3 int64 elements | 11,125.5 | 82.8 | 134.38× faster |
| coplanar | 4 points | 12,390.5 | 87.3 | 142.01× faster |
| coplanar | 1,024 points | 747,065.0 | 1,164.7 | 641.40× faster |
| get vector math | Python setting | — | 52.0 | — |
| set vector math | Python setting | — | 46.5 | — |
| vector math | Python setting | — | 790.2 | — |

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
